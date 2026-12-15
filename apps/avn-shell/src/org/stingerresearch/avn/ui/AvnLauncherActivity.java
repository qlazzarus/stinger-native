package org.stingerresearch.avn.ui;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.format.Time;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;

import org.stingerresearch.avn.R;
import org.stingerresearch.avn.vehicle.MockVehicleDataService;
import org.stingerresearch.avn.vehicle.VehicleDataService;
import org.stingerresearch.avn.vehicle.VehicleServiceProvider;
import org.stingerresearch.avn.vehicle.VehicleState;

/**
 * 자체 가상 런처 — 단일 APK·단일 패키지(§16.6 채택안 A).
 *
 * <p>구조: 상단 바(28 dp) + [사이드 내비(176 dp) | 콘텐츠] + 하단 바(56 dp).
 * 콘텐츠 영역에 3개 화면(대시보드/앱/설정)을 {@link #showScreen(int)}로 교체한다.
 *
 * <p><b>중요</b>: 이 런처는 <b>Generic 환경 안에서 자체 앱이 도는 것</b>을 뜻한다.
 * 순정 OEM 런처에 자체 앱이 표시된다는 뜻이 아니며, 그 문제는 R-4의 미해결 질문이다.
 */
public class AvnLauncherActivity extends Activity
        implements VehicleDataService.VehicleDataListener {

    private static final int SCREEN_HOME = 0;
    private static final int SCREEN_APPS = 1;
    private static final int SCREEN_SETTINGS = 2;

    private final Handler uiHandler = new Handler(Looper.getMainLooper());

    private VehicleDataService vehicle;

    private FrameLayout content;
    private TextView topTitle;
    private TextView topClock;
    private View navHome;
    private View navApps;
    private View navSettings;

    private int currentScreen = -1;

    /** 시계 갱신용 — Mock 차량 데이터와 독립적으로 30초 주기. */
    private final Runnable clockTicker = new Runnable() {
        @Override
        public void run() {
            updateClock();
            uiHandler.postDelayed(this, 30 * 1000L);
        }
    };

    @Override
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        FontLoader.init(this);
        setContentView(R.layout.activity_launcher);

        content = (FrameLayout) findViewById(R.id.content);
        topTitle = (TextView) findViewById(R.id.top_title);
        topClock = (TextView) findViewById(R.id.top_clock);
        navHome = findViewById(R.id.nav_home);
        navApps = findViewById(R.id.nav_apps);
        navSettings = findViewById(R.id.nav_settings);

        navHome.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showScreen(SCREEN_HOME);
            }
        });
        navApps.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showScreen(SCREEN_APPS);
            }
        });
        navSettings.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showScreen(SCREEN_SETTINGS);
            }
        });

        findViewById(R.id.action_back).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                finish();
            }
        });
        findViewById(R.id.action_home).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showScreen(SCREEN_HOME);
            }
        });
        findViewById(R.id.action_forward).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showScreen(SCREEN_APPS);
            }
        });

        vehicle = VehicleServiceProvider.create();

        showScreen(SCREEN_HOME);
        updateClock();
        uiHandler.post(clockTicker);
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (vehicle != null) {
            vehicle.subscribe(this);
        }
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (vehicle != null) {
            vehicle.unsubscribe(this);
        }
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        uiHandler.removeCallbacks(clockTicker);
        if (vehicle != null) {
            vehicle.unsubscribe(this);
        }
    }

    private void updateClock() {
        Time now = new Time();
        now.setToNow();
        if (topClock != null) {
            topClock.setText(String.format("%02d:%02d", now.hour, now.minute));
        }
    }

    private void showScreen(int screen) {
        if (screen == currentScreen) {
            return;
        }
        currentScreen = screen;
        content.removeAllViews();

        LayoutInflater inflater = LayoutInflater.from(this);
        View root;
        switch (screen) {
            case SCREEN_APPS:
                root = inflater.inflate(R.layout.view_apps, content, false);
                bindApps(root);
                topTitle.setText(R.string.apps_title);
                break;
            case SCREEN_SETTINGS:
                root = inflater.inflate(R.layout.view_settings, content, false);
                bindSettings(root);
                topTitle.setText(R.string.settings_title);
                break;
            case SCREEN_HOME:
            default:
                root = inflater.inflate(R.layout.view_dashboard, content, false);
                topTitle.setText(R.string.dash_title);
                break;
        }

        content.addView(root);
        FontLoader.applyTo(root);
        highlightNav(screen);

        if (screen == SCREEN_HOME) {
            renderVehicleState(currentState());
        }
    }

    private void bindApps(View root) {
        root.findViewById(R.id.app_tile_about).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                startActivity(new Intent(AvnLauncherActivity.this, AboutActivity.class));
            }
        });
    }

    private void bindSettings(View root) {
        TextView scenario = (TextView) root.findViewById(R.id.settings_scenario_value);
        TextView seed = (TextView) root.findViewById(R.id.settings_seed_value);

        scenario.setText(VehicleServiceProvider.isMock() ? "MOCK_DEFAULT" : "REAL");

        if (vehicle instanceof MockVehicleDataService) {
            seed.setText(String.valueOf(((MockVehicleDataService) vehicle).getSeed()));
        } else {
            seed.setText("--");
        }
    }

    private void highlightNav(int screen) {
        int selected = getResources().getColor(R.color.bg_nav_selected);
        int normal = getResources().getColor(android.R.color.transparent);

        navHome.setBackgroundColor(screen == SCREEN_HOME ? selected : normal);
        navApps.setBackgroundColor(screen == SCREEN_APPS ? selected : normal);
        navSettings.setBackgroundColor(screen == SCREEN_SETTINGS ? selected : normal);

        navHome.setSelected(screen == SCREEN_HOME);
        navApps.setSelected(screen == SCREEN_APPS);
        navSettings.setSelected(screen == SCREEN_SETTINGS);
    }

    /** 현재 Mock 상태 스냅샷 — 화면이 없을 때도 안전하게 동작한다. */
    private VehicleState currentState() {
        return new VehicleState(
                vehicle.getSpeedKph(),
                vehicle.getGearPosition(),
                vehicle.getFuelLevelPercent(),
                vehicle.getClimateTempCelsius(),
                vehicle.getOutsideTempCelsius(),
                vehicle.isDriverDoorOpen(),
                vehicle.getMediaInfo());
    }

    @Override
    public void onVehicleStateChanged(VehicleState state) {
        if (currentScreen != SCREEN_HOME) {
            return;
        }
        renderVehicleState(state);
    }

    /** 대시보드 카드 갱신. 카드가 없으면(다른 화면) 조용히 무시한다. */
    private void renderVehicleState(VehicleState state) {
        if (state == null || content == null) {
            return;
        }
        TextView speed = (TextView) content.findViewById(R.id.card_speed);
        TextView gear = (TextView) content.findViewById(R.id.card_gear);
        TextView fuel = (TextView) content.findViewById(R.id.card_fuel);
        TextView climate = (TextView) content.findViewById(R.id.card_climate);
        TextView outside = (TextView) content.findViewById(R.id.card_outside);
        TextView media = (TextView) content.findViewById(R.id.card_media);

        if (speed != null) {
            speed.setText(String.valueOf(state.speedKph));
        }
        if (gear != null) {
            gear.setText(state.gear.label());
        }
        if (fuel != null) {
            fuel.setText(state.fuelPercent + getString(R.string.unit_percent));
        }
        if (climate != null) {
            climate.setText(state.climateTempCelsius + getString(R.string.unit_celsius));
        }
        if (outside != null) {
            outside.setText(state.outsideTempCelsius + getString(R.string.unit_celsius));
        }
        if (media != null && state.media != null) {
            media.setText(state.media.title + " — " + state.media.artist);
        }
    }
}
