# EXP-20261206-04 APK 설치 정책과 개발자 접근 구조

## 목적과 자료

국내 순정 AVN의 정상 앱 설치 가능성을 평가하기 위해 기존 API 17 SDK 스텁과 C457 비교 커널 소스, 국내 로그 보고 및 K3 GT 연구 검토 기록을 대조했다. SDK 스텁은 2026-12-06 기존 앱 빌드에서 확보한 `/tmp/stinger-android-17.jar`이며 구현체가 아니다. 비교 커널은 C457 commit `85915ecabdc7dc619f4d3033fd24f8de6990e12f`다. 신규 다운로드와 실차 접근은 수행하지 않았다.

## 확인된 소스·API 근거

| 관측 | 근거 | 범위 |
|---|---|---|
| API 17 SDK는 `INSTALL_PACKAGES`, `DELETE_PACKAGES`, `WRITE_SECURE_SETTINGS` 상수를 선언한다. | `javap android.Manifest$permission` | 상수 존재만 확인. 보호 수준·부여 여부·국내 구현은 미확인. |
| `Settings.Secure`는 `ADB_ENABLED`, `INSTALL_NON_MARKET_APPS`를 선언한다. | `javap android.provider.Settings$Secure` | 설정 이름만 확인. 기본값, 적용 대상, OEM UI와 실제 값은 미확인. |
| `Intent`는 설치·보기·삭제 action 및 launcher category 상수를 선언하고 PackageManager는 activity 검색 API를 선언한다. | `javap android.content.Intent`, `android.content.pm.PackageManager` | 인텐트를 처리하는 국내 컴포넌트가 있다는 증거는 아니다. |
| 비교 커널의 `daudio_common_defconfig`에는 EHCI·xHCI, USB gadget, Android gadget 및 ADB function 설정이 있다. | `arch/arm/configs/daudio_common_defconfig:338`, `:342`, `:426`, `:449`~`:451` | 비교 소스의 defconfig이며 국내 실행 커널의 실제 설정은 미검증이다. |
| gadget Kconfig는 Android composite gadget과 ADB function의 의존성을 기술한다. `android.c`는 ADB function의 초기화와 bind 콜백을 정의한다. | `drivers/usb/gadget/Kconfig:860`, `:872`, `drivers/usb/gadget/android.c:781` | 커널 기능 구성의 정적 근거. 사용자 공간 데몬, 인증과 물리 포트 사용 가능성을 입증하지 않는다. |
| 국내 로그에는 OEM Activity 표시, Linux `3.1.10-tcc` 및 2025-01-14 커널 빌드가 기록됐다. | [국내 로그](STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md) | 국내 앱 설치 성공과 비교 커널 동일성은 확인되지 않았다. |

## 설치·개발자 접근 구조

표준 Android에서 앱 설치는 패키지의 무결성·서명 확인, 패키지 관리자에 대한 설치 요청, 요청자의 권한 또는 사용자 승인, 패키지 등록을 거친다. 일반 앱의 신규 설치, 기존 패키지 갱신, 시스템 이미지에 포함된 앱, 특권 권한 부여는 서로 다른 판단 지점이다. 플랫폼 서명은 특정 시스템 권한에 영향을 줄 수 있으나 일반 개발자 서명 앱의 허용 여부를 단독으로 결정하지 않는다. 국내 정책의 실제 분기는 `UNKNOWN`이다.

OEM은 설치 UI와 요청자를 제공하거나 제거하고, 런처 표시·허용 목록·권한 부여·서명 정책을 변경할 수 있다. 이는 조사할 수 있는 정책 계층이며 국내 OEM이 해당 제한을 구현했다는 관측은 아직 없다. 인텐트 상수, APK 파일 인식, 설치 서비스 존재, 실제 설치 성공은 각각 별개의 증거다. API 17 스텁에는 정책 구현이 없으므로 위 정책의 이 빌드별 세부 구현과 기본값은 확인하지 못했다.

ADB는 개발자 통신 경로이고 shell은 해당 연결에서 부여된 사용자 ID와 권한으로 동작한다. root shell은 별도 권한 상태다. ADB 접속, 앱 설치 권한과 root 획득을 각각 판정해야 한다. 국내 `adbd` 구성, 인증 요구, shell 권한 및 사용자에게 제공되는 경로는 `UNKNOWN`이다.

USB Host는 주변기기를 연결하는 역할이고 USB Device/gadget은 다른 host에 기기로 노출되는 역할이다. 호스트 컨트롤러 또는 저장장치 마운트 기록만으로 실제 포트의 gadget 역할을 확정할 수 없다. 커널에 gadget function이 있어도 userspace 설정·데몬·인증 및 물리 연결이 성립해야 사용 가능하다. 기존 국내 로그의 특정 시점 USB 구성은 전체 개발자 정책을 확정하지 않는다. [USB 로그](STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md), [기존 설치 조사](EXP-20261206-03_APP_INSTALL_EVIDENCE.md)

## K3 GT에서 요청할 자료 우선순위

기존 K3 GT 시스템 자료의 확보는 외부 연구자 보고이며, 아래 개별 파일의 존재와 공유 가능 여부는 모두 `UNKNOWN`이다. K3 GT는 비교 대상이며 국내 Stinger의 동일 빌드 자료가 우선하는 직접 근거다. 공유 전 원자료의 공개·제공 권한을 제공자가 확인해야 한다. 사용자가 직접 선택해 요청할 수 있는 최소 묶음은 **빌드 식별 정보와 설치 UI·설치 정책·런처의 대응 파일 및 의존성**이다.

| 우선 | 후보 자료 | 풀 수 있는 질문 |
|---|---|---|
| 1 | `build.prop` 등 빌드 식별 정보와 각 파일의 출처·차종·지역·버전·해시 | 동일 빌드 묶음과 비교 범위 식별. `build.prop`만으로 실제 런타임 속성이나 서명 정책을 확정하지 못한다. |
| 1 | PackageInstaller 후보 APK/ODEX와 manifest·리소스·의존 framework | 설치 요청의 수신, 사용자 승인 UI 및 파일 유형·권한 조건. |
| 1 | Settings·Launcher 후보 APK/ODEX와 manifest·리소스 | 설치 허용 설정 노출, 일반 앱 표시·시작·삭제 진입점과 필터. |
| 1 | `services.jar`/ODEX와 `framework.jar`/ODEX, 대응 boot classpath 의존성 | 패키지 설치·삭제 요청자의 권한 검사, 서명·업데이트 검사, 정책 구현. 정적 분석 결과를 실제 기기의 활성 정책과 구분한다. |
| 2 | Engineering Mode APK/ODEX와 대응 framework/resource | 제조사 개발·진단 앱의 공식 설치 또는 실행 인터페이스 존재 여부. 인증 정보는 요청·공개하지 않는다. |
| 2 | `com.lge.ivi.jar`/ODEX 등 OEM framework 후보 | 위 앱들이 호출하는 OEM 서비스와 권한·호출 조건. 서비스 구현체가 별도면 그 대응 파일도 필요하다. |
| 2 | `init.rc`, 관련 init 설정 및 USB 구성 자료 | USB 역할 구성, 서비스 선언·시작 조건. 선언은 실행·인증 성공을 뜻하지 않는다. |

전체 system 이미지 없이도 개별 파일로 질문 일부를 조사할 수 있다. ODEX는 동일 빌드 framework 및 classpath가 없으면 분석 범위가 제한된다. 설정·패키지 등록 자료에는 개인 정보가 포함될 수 있으므로 필요한 부분과 제공 권한을 확인한다.

## P1 공개 취약점 적용성

기존 로컬 연구에서 CVE-2016-5195를 비교 커널의 후보로 조사했다. 2016년 공개된 Linux 커널 copy-on-write 관련 취약점이며, 기존 보고는 비교 소스의 특정 수정 형태를 찾지 못했다고 기록한다. **수정 커밋의 정확한 식별자와 영향 범위는 이번 보유 자료에서 독립 확인하지 못했다.** C457 및 국내 커널의 패치 상태, 대체 백포트 또는 완화, 관련 구성과 실제 적용성은 `UNVERIFIED`다. 국내 커널의 2025년 빌드 시각은 패치 적용 여부를 결정하지 않는다. 국내 동일 빌드 소스·패치 이력·실행 설정과 신뢰 가능한 공식 수정 이력이 있어야 정적 비교를 진행할 수 있다. [기존 보고의 정정 §4.7](EXP-20261201-02_REPORT.md)

## 결론 및 다음 단계

국내 설치 제한의 존재·구현·개발자 접근 정책은 `UNKNOWN`이고 정상 APK 설치 경로는 `NOT_CONFIRMED`다. 기존 자료로는 비교 커널의 USB 구성과 API 선언 수준까지 확인했다. 설치 관리자와 OEM UI의 실제 정책을 확인하려면 위 1순위 동일 빌드 자료가 필요하다. K3 GT 제공 가능 자료의 목록과 출처·빌드 식별자를 먼저 확인하면 필요한 묶음을 좁힐 수 있다. 외부 연락은 수행하지 않았다.

`PROJECT_PRIMARY_GOAL: NATIVE_APPLICATION_EXECUTION`; `APP02_NORMAL_INSTALL_PATH: NOT_CONFIRMED`; `APP_SECURITY_ARCHITECTURE_RESEARCH: AUTHORIZED_STATIC_ONLY`; `KR_SIGNATURE_TRUST_POLICY: UNKNOWN`; `KR_ADB_ACCESS_POLICY: UNKNOWN`; `KR_APK_INSTALL_PATH: NOT_CONFIRMED`; `VEHICLE_APP_INSTALLATION: NO_GO`; `VEHICLE_ADB_ROOT: NO_GO`.

명령은 `rg`, `sed`, `git rev-parse`, `git log`, `javap`와 `git diff --check`다. 앱, 에뮬레이터, 권한 상승 코드 및 펌웨어는 실행하지 않았다.
