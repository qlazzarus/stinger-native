# EXP-20261206-03 国内 APK 설치·실행 경로 증거 평가

## 목적과 조사 범위

2026-12-06 기준 APP02의 미해결 질문을 조사했다. 기존 APP02는 국내 Kernel Log와 DropBox 외부 tar 1,101개 파일, Recovery 및 오류 기록을 조사했고 설치 경로를 확인하지 못했다. 주요 앱 로그는 E/A 수준이며 crash 기록에는 일부 정보 수준 메시지가 있다. 로그 범위, 보관 기간과 중첩 압축 자료에 따라 관측 범위가 제한된다. 기존 전수 검색 결과는 재사용했다.

이번에는 기존 보고에서 결과를 개별 확인하기 어려운 `PackageManagerService`, `INSTALL_NON_MARKET_APPS`, `ActivityManager`, `android.intent.category.LAUNCHER`, `android.intent.action.DELETE`만 원본 사본의 외부 tar 일반 파일 1,101개에서 읽기 전용으로 검색했다. 중첩 압축 파일은 해제하지 않았다. 입력 내용은 공개 문서에 옮기지 않았다. [국내 로그 보고](STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md), [기존 앱 경로 대조](EXP-20261206-01_APP_RESEARCH.md)

## 완료 조건 판정

| 질문 | 판정 | 증거와 한계 |
|---|---|---|
| APK 전달 경로 | `NOT_CONFIRMED` | USB 저장장치·SD 마운트는 기존 로그에서 관측됐다. APK 파일 전달 및 이를 설치로 이어주는 처리자는 확인되지 않았다. |
| 일반 APK 설치 요청 인터페이스 | `NOT_CONFIRMED` | 기존 APP02의 PackageInstaller·설치 MIME 검색은 범위 내 미발견이다. 순정 파일 관리자, 제조사 개발·진단 설치 인터페이스도 미확인이다. |
| 자체 개발자 서명 허용 | `UNKNOWN` | 국내 설치 허용 정책과 인증서 검증·기존 앱 교체 규칙 미확인. Recovery의 `release-keys`는 일반 APK 허용 여부를 결정하지 않는다. |
| 설치된 일반 앱 실행·종료 | `NOT_CONFIRMED` | 국내 OEM `SystemInfoActivity`가 표시된 기록은 Android Activity 실행의 관찰이다. 일반 앱 노출·선택 및 종료 UI는 확인되지 않았다. |
| 설치한 앱 삭제 | `NOT_CONFIRMED` | 국내 삭제 UI, 권한과 동작 결과가 없다. 다른 기기 삭제 사례를 국내에 적용할 수 없다. |

## 설치 구성 요소 증거

| 대상 | 기존 또는 이번 관찰 | 판정 |
|---|---|---|
| `PackageManagerService` | 이번 외부 tar 검색 0개 행·0개 파일 | 해당 범위 문자열 미발견. 서비스 부재나 비동작은 미확정. |
| `PackageInstaller`, `com.android.packageinstaller`, `installd`, `INSTALL_PACKAGES`, APK MIME | APP02 기존 범위 검색에서 미발견 | 구현·설정·실제 요청 여부 `UNKNOWN`. 화면 설치 앱과 패키지 설치 서비스는 별도다. |
| `INSTALL_NON_MARKET_APPS` | 이번 외부 tar 검색 0개 행·0개 파일 | 해당 설정의 존재·값과 적용 정책 `UNKNOWN`. |
| `ActivityManager` | 이번 검색 34개 행·5개 파일. 기존 crash 기록에서 OEM Activity 표시 | 로그 관측. 일반 앱 런처 표시나 설치 성공은 미입증. |
| `IPackageManager` | 기존 crash/log 문맥의 참조 | 인터페이스 참조. 구체적인 설치 요청·허용 동작은 미입증. |
| LAUNCHER·DELETE intent 문자열 | 이번 지정 문자열 각각 0개 행·0개 파일 | 로그 검색 범위에서 미발견. 인텐트 처리기나 UI의 부재는 미확정. |

기존 APP00의 ActivityManager 프로세스 기동을 PackageManagerService 자체 실행으로 해석한 문장은 근거가 부족하다. APP02의 ADB 설치에 화면용 PackageInstaller가 반드시 필요하다는 표현과 시스템 이미지가 모든 자료의 유일한 선결 조건이라는 표현도 철회한다. 조사 범위에서 설치 실패 로그가 없다는 결과는 과거 설치 시도의 부재를 입증하지 않는다.

## 비교 사례

| 사례 | 전달·설치 인터페이스와 설치 권한 | 실행·OEM 의존성 | 서명·국내 적용 제한 |
|---|---|---|---|
| Ceed CD 유럽형 | 연구 논문의 앱 실행 보고가 있으나 기존 로컬 기록에는 구체적 전달·설치 인터페이스와 설치 권한이 없다. 원문은 로컬 미보유. | 연구진 비Root 앱 실행 및 LGE OEM framework 접근 보고. | 자체 개발자 키 허용 여부 `UNKNOWN`. 다른 차종·빌드. [비교](STG01_LGE_PLATFORM_RESEARCH_REPORT.md) |
| Veloster N | 기존 자료에 호스트 도구와 ADB 설치 성공 보고. 제조사 공식 지원 여부 `UNKNOWN`. | 대시보드·Hub 실행 보고, 차량 기능에 HKMC OEM API 의존. 설치 권한과 앱 기능별 권한은 구분. | 기록된 성공은 다른 제품·개발 빌드. 임의 개발자 키 일반 허용 여부 `UNKNOWN`. [비교](STG01_STG04_PORTING_COMPARISON_REPORT.md) |
| i30 PD | GUI installer·ADB 설치 및 삭제 기능 기록. USB update stick의 APK 전달 용도는 `UNKNOWN`. 공식 지원 여부 `UNKNOWN`. | Dashboard·Hub 및 HKMC OEM 기능 사용. 설치와 개별 특권 기능 권한을 구분. | 특정 포팅 앱의 platform test key 요구 기록. 일반 APK 전체와 국내 정책으로 일반화 불가. [비교](STG01_STG04_PORTING_COMPARISON_REPORT.md) |
| K3 GT | 제공 자료에서 시스템 구성 연구가 보고됐다. APK 전달·설치 인터페이스는 현재 검토한 자료에서 확인되지 않았다. | 일반 앱 실행 경로와 권한 `UNKNOWN`. | 공개 허가가 확인되지 않은 외부 연구자 자료의 세부 내용은 비공개. 국내 Stinger 동일성 `UNVERIFIED`. |
| 국내 Stinger Engineering Mode | 사용자의 실차 진입과 OEM Activity 표시가 기록됐다. 조사한 메뉴에서 설치 인터페이스는 확인되지 않았다. | OEM 앱 활동 표시 기록. 일반 앱 실행·종료 경로 `UNKNOWN`. | 바이너리 본체·정책 미확보. 절차 및 인증 정보 비공개. [로그](STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md) |

## 최소 추가 자료와 판별 질문

모든 자료는 대상 차량·지역·빌드·출처가 식별되는 사본이어야 한다. 실제 국내 파일명과 존재는 미확인이다.

| 우선 | 자료 | 직접 확인할 질문 |
|---|---|---|
| 1 | 동일 빌드에서 사용자가 APK를 전달·설치·실행·삭제한 사실을 뒷받침하는 공식 설명 또는 출처가 확인된 기록 | 매체, 사용자 인터페이스, 요구 권한, 앱 서명, 실제 성공 범위. 각 단계가 같은 빌드에서 확인됐는지. |
| 2 | 국내 OEM Launcher 및 Settings·파일 관리자·설치 UI 후보의 APK/ODEX와 필요한 framework/resource | APK MIME 처리기, 설치·삭제 진입점, 일반 앱 목록 필터, Activity 노출 및 권한 요구. 정적 선언과 실행은 별도. |
| 3 | 국내 `services.jar`/ODEX, `framework.jar`/ODEX 및 설치 정책 설정 후보 | 설치 요청 수신, 호출자 권한, 서명 검사 및 삭제 정책. 서로 호환되는 동일 빌드 파일이 필요하다. |
| 4 | 국내 Engineering Mode APK/ODEX와 의존 자료, 공식 개발·진단 문서 | 제조사가 제공하는 설치·실행 인터페이스의 존재와 노출 조건. |
| 5 | 출처가 확인된 `packages.xml` 등 패키지 등록 정보와 정상 부팅 시점 정책 자료 | 등록된 구성요소와 관련 정책의 단서. 개인 정보 제거와 수집 시점 명시가 필요하며 단독으로 전체 정책을 확정할 수 없다. |
| 6 | `init.rc` 및 USB 설정 사본 | USB 기능 구성의 정적 단서. 정상 APK 설치 경로를 단독으로 증명하지 않는다. |

K3 GT 및 K5 JF PE 비교에서는 동일 공급 계열 여부와 빌드, 일반 앱 설치 인터페이스, 자체 서명 허용 여부, 런처·삭제 UI를 각각 확인한다. 비교 기기의 결과는 국내 Stinger에 그대로 적용하지 않는다. 전체 시스템 파티션이 없어도 개별 자료가 질문 일부를 해결할 수 있다.

## 상태 및 제약

`EXP-20261206-02: COMPLETED_WITH_LIMITATIONS`, `HELLO_STINGER_APK_BUILD: COMPLETED_REPORTED`, `APK_DEX035_VERIFICATION: PASSED_REPORTED`, `APK_V1_SIGNATURE_VERIFICATION: PASSED_REPORTED`, `APK_EMULATOR_RUNTIME: NOT_VERIFIED`, `APP02: HIGHEST_PRIORITY`, `APP03_BUILD_ENVIRONMENT: PARTIALLY_VERIFIED`, `APP04_MINIMAL_APPLICATION: BUILD_COMPLETED`, `APP05_EMULATOR_VALIDATION: DEFERRED`, `KR_APK_INSTALL_PATH: NOT_CONFIRMED`, `KR_SIGNATURE_TRUST_POLICY: UNKNOWN`, `KR_APPLICATION_LAUNCH_PATH: NOT_CONFIRMED`, `VEHICLE_APP_INSTALLATION: NO_GO`, `VEHICLE_ADB_ROOT: NO_GO`, `PROJECT_PRIMARY_GOAL: NATIVE_APPLICATION_EXECUTION`.

이번 작업은 `rg`, `sed`와 Python `tarfile` 읽기 전용 검색을 사용했다. 신규 자료 다운로드·외부 연락·실차 접근·앱 설치·에뮬레이터 실행은 수행하지 않았다. 일곱 질문에 대해 증거와 미확인 상태를 정리했으며 국내 설치 경로는 새로 확인되지 않았다.
