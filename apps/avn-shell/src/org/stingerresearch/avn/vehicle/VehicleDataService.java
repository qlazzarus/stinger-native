package org.stingerresearch.avn.vehicle;

/**
 * 차량 데이터 추상화 — 실제 연동(R-4)과 Mock을 교체 가능하게 하는 단일 경계.
 *
 * <p>설계 원칙(§16.5):
 * <ul>
 *   <li>이 인터페이스를 <b>먼저 고정</b>하고 Mock을 먼저 구현한다.</li>
 *   <li>실제 연동은 {@code VehicleDataService} <b>구현체 교체 1곳</b>으로 가능해야 한다.</li>
 *   <li>실제 OEM Framework·CAN·MICOM을 <b>일절 호출하지 않는다</b>.</li>
 * </ul>
 *
 * <p><b>주의</b>: Mock 값으로 "OEM 기능이 동작한다"고 주장하지 않는다.
 */
public interface VehicleDataService {

    /** 속도계 (km/h). Mock 범위 0~120. */
    int getSpeedKph();

    /** 기어 위치. {@link GearPosition} 중 하나. */
    GearPosition getGearPosition();

    /** 연료 잔량 (%). Mock 범위 0~100. */
    int getFuelLevelPercent();

    /** 실내 설정 온도 (℃). Mock 범위 16~28. */
    int getClimateTempCelsius();

    /** 외기 온도 (℃). Mock 범위 -10~35. */
    int getOutsideTempCelsius();

    /** 운전석 도어 열림 여부. */
    boolean isDriverDoorOpen();

    /** 현재 미디어 정보. null이면 재생 없음. */
    MediaInfo getMediaInfo();

    /**
     * 1 Hz 주기 통지 등록.
     *
     * @param listener 통지 대상. null이면 해제.
     */
    void subscribe(VehicleDataListener listener);

    /** 주기 통지 해제. */
    void unsubscribe(VehicleDataListener listener);

    /** {@link #subscribe}로 등록되는 수신자. */
    interface VehicleDataListener {
        /** 값이 갱신될 때마다 호출된다. 호출 스레드는 구현체에 따른다. */
        void onVehicleStateChanged(VehicleState state);
    }

    /** 기어 위치 — 국내 AVN 표기(P/R/N/D)를 그대로 쓴다. */
    enum GearPosition {
        PARK("P"), REVERSE("R"), NEUTRAL("N"), DRIVE("D");

        private final String label;

        GearPosition(String label) {
            this.label = label;
        }

        /** 화면 표시용 1글자 라벨. */
        public String label() {
            return label;
        }
    }

    /** 미디어 정보 — Mock에서는 고정 문자열이다. */
    final class MediaInfo {
        public final String title;
        public final String artist;

        public MediaInfo(String title, String artist) {
            this.title = title;
            this.artist = artist;
        }
    }
}
