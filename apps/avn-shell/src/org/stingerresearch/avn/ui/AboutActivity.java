package org.stingerresearch.avn.ui;

import android.app.Activity;
import android.os.Bundle;

import org.stingerresearch.avn.R;

/**
 * 정보 화면 — 단일 패키지 내부 Activity(§16.6).
 *
 * <p>앱 그리드에서 최소 가상 런처가 다른 Activity로 전환되는 것을 확인하기 위한 대상이다.
 */
public class AboutActivity extends Activity {

    @Override
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        FontLoader.init(this);
        setContentView(R.layout.activity_about);
        FontLoader.applyTo(findViewById(R.id.about_body).getRootView());
    }
}
