package org.stingerresearch.avn.ui;

import android.content.Context;
import android.graphics.Typeface;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;

/**
 * 한글 렌더링 배선 — H-1 + H-2 (§16.7).
 *
 * <p><b>V-0 범위</b>: 폰트 파일은 <b>미포함</b>이다(라이선스 확인 전).
 * 따라서 {@link #TYPE_ASSET_PATH}가 없으면 <b>조용히 시스템 기본 폰트로 폴백</b>한다.
 * 폰트 파일을 {@code assets/}에 추가하는 것만으로 <b>코드 수정 없이</b> 한글 렌더가 활성화된다.
 *
 * <p><b>설계 근거</b>: Generic API17 기본 체인은
 * {@code sans-serif → Roboto-Regular.ttf → fallback DroidSansFallback.ttf}이며
 * {@code DroidSansFallback}은 한글 음절 블록을 사실상 포함하지 않는다
 * ({@code GENERIC_FALLBACK_HANGUL_COVERAGE=INCOMPLETE}).
 * 또한 {@code GENERIC_KOREAN_RENDERING_CAUSE=STRONGLY_SUPPORTED_HYPOTHESIS}이므로
 * 폰트 적용 후에도 <b>픽셀 검증 없이 성공을 주장하지 않는다</b>.
 *
 * <p><b>금지</b>: 시스템 폰트 추가(H-3)는 {@code /system} 수정이므로 사용하지 않는다.
 * OEM 폰트 복제도 하지 않는다(승인 §6).
 */
public final class FontLoader {

    private static final String TAG = "AvnFont";

    /** 앱 내부 폰트 경로. V-0에서는 파일이 없다. */
    public static final String TYPE_ASSET_PATH = "fonts/avn-kr.ttf";

    /** 폰트를 실제로 로드했는지 — 화면 검증 시 참고용. */
    private static boolean loadedFromAsset;

    private static Typeface cached;

    private FontLoader() {
    }

    /**
     * 한글 표시용 Typeface를 반환한다.
     *
     * <p>에셋 폰트가 있으면 그것을, 없으면 {@code null}(= 시스템 기본 상속).
     */
    public static Typeface korean() {
        if (cached != null) {
            return cached;
        }
        try {
            Typeface tf = Typeface.createFromAsset(
                    appContext().getAssets(), TYPE_ASSET_PATH);
            cached = tf;
            loadedFromAsset = true;
            Log.i(TAG, "asset font loaded: " + TYPE_ASSET_PATH);
            return tf;
        } catch (RuntimeException e) {
            // 파일 부재/손상 — V-0 정상 경로. 시스템 기본으로 폴백한다.
            loadedFromAsset = false;
            Log.i(TAG, "asset font absent, falling back to system typeface: "
                    + e.getClass().getSimpleName());
            return null;
        }
    }

    /** 에셋 폰트가 실제로 로드됐는지. 폴백 상태면 false. */
    public static boolean isLoadedFromAsset() {
        return loadedFromAsset;
    }

    /**
     * H-2: 뷰 트리 전체의 {@link TextView}에 Typeface를 직접 지정한다.
     *
     * <p>시스템 기본 상속에 의존하지 않기 위한 것으로, {@code null}이면 아무것도 하지 않는다.
     */
    public static void applyTo(View root) {
        Typeface tf = korean();
        if (tf == null || root == null) {
            return;
        }
        applyRecursive(root, tf);
    }

    private static void applyRecursive(View view, Typeface tf) {
        if (view instanceof TextView) {
            TextView tv = (TextView) view;
            Typeface old = tv.getTypeface();
            int style = old == null ? Typeface.NORMAL : old.getStyle();
            tv.setTypeface(tf, style);
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            int count = group.getChildCount();
            for (int i = 0; i < count; i++) {
                applyRecursive(group.getChildAt(i), tf);
            }
        }
    }

    /**
     * Application context 보관 — Activity 참조 누수를 피한다.
     * {@code AvnLauncherActivity}가 onCreate에서 1회 설정한다.
     */
    private static Context appContext;

    static void init(Context context) {
        if (appContext == null && context != null) {
            appContext = context.getApplicationContext();
        }
    }

    private static Context appContext() {
        if (appContext == null) {
            throw new IllegalStateException("FontLoader.init() not called");
        }
        return appContext;
    }
}
