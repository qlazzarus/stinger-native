# EXP-20261206-02 최소 앱 빌드 및 가상 환경 검증

## 목적 및 작업

API 17 최소 앱을 빌드하고 범용 에뮬레이터에서 설치·실행을 확인한다. Mac에서 Java 8 바이트코드를 컴파일하고 BC250의 별도 `/tmp/stinger-app-20261206/`에 공식 API 17 SDK 플랫폼과 build-tools 30.0.3을 설치해 D8, aapt, zipalign, apksigner로 빌드했다. 산출물은 `analysis/EXP-20261206-02/hello.apk`에 보존했다. 해당 디렉터리는 Git 제외 자료다.

## 결과

- Java 컴파일 성공. 최초 D8 실행에서는 Android 라이브러리 타입에 관한 경고가 발생했다. API 17 `android.jar`를 `--lib`로 제공해 재빌드한 `hello-clean.apk`에서는 해당 경고가 발생하지 않았다. 실행 호환성은 미검증이다.
- APK `org.stingerresearch.hello`, minSdk 17, targetSdk 17, launcher Activity 확인. DEX 매직은 `dex\n035\0`이며 apksigner는 V1 서명 검증 성공을 보고했다. SHA-256 `8c478db2a22f203b2332031f2ec2f518202d650251142bd6d4b9d127e8d8bcc6`.
- 재빌드 APK `analysis/EXP-20261206-02/hello-clean.apk`의 V1 서명과 DEX 035도 검증했다. SHA-256 `a275a90d2617c27c1b96554221e88dde20a8d16eef28fc994c68bfa5d00cff36`.
- 서명은 BC250 임시 디렉터리에서 생성한 실험용 키다. 실제 기기의 서명 정책은 미확인이다.
- 기존 ARM API 17 이미지에 대해 에뮬레이터 37.4.2는 ARM QEMU2 미지원 오류, 구형 에뮬레이터 classic 엔진은 core dump로 종료됐다. 원인은 미확인이다.
- 공식 API 17 x86 이미지는 `/tmp` 공간 부족으로 압축 해제에 실패했다. 불완전 파일과 이번에 생성한 2GB ARM 사용자 데이터 복사본을 삭제해 임시 공간을 복구했다. SDK, APK 및 실험용 키는 BC250 임시 디렉터리에 남아 있으며 재부팅 시 사라질 수 있다.
- 앱 설치, 화면 표시, 종료는 관측되지 않았다. 국내 AVN 호환성도 미확인이다.

## 명령과 후속

`ssh`, `find`, `sdkmanager`, `javac --release 8`, `d8`, `aapt`, `zipalign`, `keytool`, `apksigner`, `timeout`, `sha256sum`을 사용했다. SDK 설치기 실행 과정에서 Android CLI가 이용약관을 표시했다. SDK와 이미지는 공식 배포처에서 확보했다.

실차 및 순정 SD 접근은 수행하지 않았다. 다음 검증은 격리 환경에 충분한 공간을 확보해 API 17 에뮬레이터를 부팅하고 재빌드 APK의 설치·화면·종료를 관찰하는 것이다.
