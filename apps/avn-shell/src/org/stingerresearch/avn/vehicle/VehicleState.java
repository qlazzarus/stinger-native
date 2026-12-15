package org.stingerresearch.avn.vehicle;

/** 차량 상태 불변 값 객체. Mock·실제 연동이 동일 타입을 공유한다. */
public final class VehicleState {

    public final int speedKph;
    public final VehicleDataService.GearPosition gear;
    public final int fuelPercent;
    public final int climateTempCelsius;
    public final int outsideTempCelsius;
    public final boolean driverDoorOpen;
    public final VehicleDataService.MediaInfo media;

    public VehicleState(
            int speedKph,
            VehicleDataService.GearPosition gear,
            int fuelPercent,
            int climateTempCelsius,
            int outsideTempCelsius,
            boolean driverDoorOpen,
            VehicleDataService.MediaInfo media) {
        this.speedKph = speedKph;
        this.gear = gear;
        this.fuelPercent = fuelPercent;
        this.climateTempCelsius = climateTempCelsius;
        this.outsideTempCelsius = outsideTempCelsius;
        this.driverDoorOpen = driverDoorOpen;
        this.media = media;
    }

    /** 화면 표시용 요약. Mock 값임을 명시하기 위해 접두를 두지 않고 호출측이 판단한다. */
    public String summary() {
        return speedKph + " km/h  " + gear.label()
                + "  연료 " + fuelPercent + "%"
                + "  실내 " + climateTempCelsius + "°C"
                + "  외기 " + outsideTempCelsius + "°C"
                + (driverDoorOpen ? "  [도어 열림]" : "");
    }
}
