package org.stingerresearch.avn.vehicle;

import android.os.Handler;
import android.os.Looper;

/**
 * 결정론적 Mock 구현 (§16.5 설계 결정 2).
 *
 * <p><b>seed 고정</b>이므로 동일 tick 순서에서 항상 같은 값을 낸다 → 픽셀 검증 반복이 가능하다.
 *
 * <p><b>제약</b>: 실제 차량 데이터·CAN·MICOM을 사용하지 않는다. 이 값을 근거로
 * "OEM 기능이 동작한다"고 주장하지 않는다.
 */
public final class MockVehicleDataService implements VehicleDataService {

    /** 기본 seed — 변경하면 시계열이 달라진다. */
    public static final long DEFAULT_SEED = 20261211L;

    private static final long TICK_MS = 1000L;

    private final long seed;

    private final Handler handler = new Handler(Looper.getMainLooper());

    private VehicleDataListener listener;
    private long tick;

    /** LCG 상태 (java.util.Random 미사용 — API 17에서도 동일 동작 보장). */
    private long lcgState;

    private Runnable ticker;

    public MockVehicleDataService() {
        this(DEFAULT_SEED);
    }

    public MockVehicleDataService(long seed) {
        this.seed = seed;
        this.lcgState = seed;
    }

    /** 결정론적 난수 — seed와 tick에만 의존한다. */
    private int nextInt(int bound) {
        lcgState = (lcgState * 6364136223846793005L + 1442695040888963407L);
        int v = (int) ((lcgState >>> 33) & 0x7FFFFFFF);
        return bound <= 0 ? 0 : v % bound;
    }

    private VehicleState snapshot() {
        long t = tick;

        // 속도: 0~120, 20 tick 주기로 완만히 오르내린다.
        int phase = (int) (t % 40);
        int speed = phase <= 20 ? phase * 6 : (40 - phase) * 6;

        // 기어: 10 tick 마다 순환.
        GearPosition[] gears = GearPosition.values();
        GearPosition gear = gears[(int) ((t / 10) % gears.length)];

        int fuel = 20 + nextInt(80);
        int climate = 16 + nextInt(13);
        int outside = -10 + nextInt(46);
        boolean door = (t / 15) % 2 == 1;

        MediaInfo media = new MediaInfo("Mock Track " + (1 + (int) (t % 5)), "Mock Artist");

        return new VehicleState(speed, gear, fuel, climate, outside, door, media);
    }

    @Override
    public int getSpeedKph() {
        return snapshot().speedKph;
    }

    @Override
    public GearPosition getGearPosition() {
        return snapshot().gear;
    }

    @Override
    public int getFuelLevelPercent() {
        return snapshot().fuelPercent;
    }

    @Override
    public int getClimateTempCelsius() {
        return snapshot().climateTempCelsius;
    }

    @Override
    public int getOutsideTempCelsius() {
        return snapshot().outsideTempCelsius;
    }

    @Override
    public boolean isDriverDoorOpen() {
        return snapshot().driverDoorOpen;
    }

    @Override
    public MediaInfo getMediaInfo() {
        return snapshot().media;
    }

    @Override
    public void subscribe(VehicleDataListener l) {
        this.listener = l;
        if (l == null) {
            unsubscribe(null);
            return;
        }
        if (ticker == null) {
            ticker = new Runnable() {
                @Override
                public void run() {
                    tick++;
                    if (listener != null) {
                        listener.onVehicleStateChanged(snapshot());
                    }
                    if (ticker != null) {
                        handler.postDelayed(ticker, TICK_MS);
                    }
                }
            };
        }
        handler.removeCallbacks(ticker);
        handler.postDelayed(ticker, TICK_MS);
    }

    @Override
    public void unsubscribe(VehicleDataListener l) {
        this.listener = null;
        if (ticker != null) {
            handler.removeCallbacks(ticker);
        }
    }

    /** 현재 seed — 로그·검증 기록용. */
    public long getSeed() {
        return seed;
    }
}
