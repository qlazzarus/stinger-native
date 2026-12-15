package org.stingerresearch.avn.vehicle;

/**
 * 차량 데이터 서비스 <b>단일 교체 지점</b> (§16.5 설계 결정 1).
 *
 * <p>실제 연동(R-4, 미착수)을 붙일 때 이 클래스의 {@link #create()} <b>한 곳만</b> 바꾼다.
 * 화면 코드는 {@link VehicleDataService} 인터페이스에만 의존한다.
 */
public final class VehicleServiceProvider {

    private static final VehicleDataService INSTANCE = new MockVehicleDataService();

    private VehicleServiceProvider() {
    }

    /** 현재 서비스 구현체. V-0에서는 항상 Mock이다. */
    public static VehicleDataService create() {
        return INSTANCE;
    }

    /** 이 구현체가 Mock인지 여부 — 화면에 "MOCK" 표기를 강제하기 위한 확인용. */
    public static boolean isMock() {
        return INSTANCE instanceof MockVehicleDataService;
    }
}
