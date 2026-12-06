# EXP-20261206-07 최초 앱 설치와 후속 갱신 증거

## 목적과 범위

`EXP-20261206-06`은 `APPROVED_WITH_LIMITATIONS`다. 신규 질문은 두 비교 프로젝트에서 최초 앱 설치, 화면 실행과 이후 USB 갱신을 어떤 시점의 어떤 근거로 분리할 수 있는지다. 기존 확보 저장소의 공개 문서·소스·Git 이력, 공개 Releases 및 Issues 목록을 살폈다. 실차 검증을 독립 재현하지 않았다.

## Veloster N JSN

2026-10-23 최초 공개 commit `488f93296554e0a541a1e25cdaa71b36fa573e21`의 README는 N Dashboard v5가 대상 차량에 설치되고 초기 화면 값이 확인됐으며 My Apps v8도 이전에 설치됐다고 보고한다. 같은 커밋의 `docs/LIMITATIONS.md`는 2026-10-22에 v5를 **일반 앱 UID로 설치·실행**했다고 구체화한다. 기기는 국내 JSN `jsn_kr`, `daudioplus_jsn_kr`, TCC893X, API 17, `eng.vmadmin.20250902.081552`다. 문서에는 정확한 차량 연식이 없다. [초기 README](https://github.com/reikop/veloster-n-dashboard/blob/488f93296554e0a541a1e25cdaa71b36fa573e21/README.md), [초기 검증 범위](https://github.com/reikop/veloster-n-dashboard/blob/488f93296554e0a541a1e25cdaa71b36fa573e21/docs/LIMITATIONS.md)

초기 문서는 최초 설치의 전제로 작동 중인 ADB를 명시한다. 다만 v5 설치가 해당 기기에서 **생애 최초 설치였는지, 이전 버전의 갱신이었는지는 기록으로 확정할 수 없다**. 일반 앱 UID 실행은 보고됐으나 최초 설치 중 root shell 사용 여부를 독립적으로 증명하는 전체 기록은 확보하지 못했다. 실행 시 UID와 설치 작업의 권한은 구분한다. 프로젝트의 패키지는 OEM `automotive` 라이브러리를 요구하며, 국내 `koecn` 시스템과 API·서명 정책·ADB 경로 동일성은 미검증이다. 공급사 플랫폼 분류도 해당 초기 검증 기록만으로 확정하지 않는다.

후속 상태 문서는 2026-10-27 My Apps v10 설치 후 readback 해시 일치 및 사용자의 화면 재실행을 보고한다. 이는 해당 버전 설치·실행의 연구자 및 차주 보고이며 최초 설치의 증명은 아니다. Veloster USB 앱 갱신은 확인한 문서 기준 에뮬레이터 검증이며 실차 갱신은 미검증이다. [고정 상태 문서](https://github.com/reikop/veloster-n-dashboard/blob/a04c46927cb509a1e41e06518fc6528703564f0c/docs/STATUS.md)

## i30 PD

고정 commit `e190459fda0438ab736db946a0c30366a4dcc08f`의 README 및 설치기 소스는 국내 i30 PD D-Audio Plus `pd_kr`에서 세 개 빌드의 설치 또는 작동을 보고한다. 2026-01 빌드의 BlueLink 대상 `eng.vmadmin.20260114.084130`, 별도 LOW 대상 `eng.vmadmin.20260114.084725`, 2024-02 대상 `eng.vmadmin.20240205.105401`이다. 코드 주석은 LOW의 2026-10-31 설치·작동과 2024 빌드의 2026-11-03 설치·값 확인을 보고한다. 모델 연식·OEM 공급사·개별 버전에서 두 앱 각각의 화면 증거는 이 기록만으로 확정하지 않는다. [고정 README](https://github.com/sung9155/i30-pd-dashboard/blob/e190459fda0438ab736db946a0c30366a4dcc08f/README.md), [고정 설치기 소스](https://github.com/sung9155/i30-pd-dashboard/blob/e190459fda0438ab736db946a0c30366a4dcc08f/i30pd_port/installer/install.ps1)

설치기 소스는 ADB를 통한 패키지 관리자 설치 요청을 포함한다. 문서는 2026-11-03 Mac 설치기를 사용한 차량 설치를 보고한다. 이는 연구자 보고와 소스의 대조이며, 각 차량의 최초 설치 세션 기록·설치 호출자 UID·설치 당시 root shell 사용 여부를 독립 확인한 것은 아니다. 앱 실행 시 일반 UID와 설치 단계의 root 사용 여부도 분리한다. [고정 설치 문서](https://github.com/sung9155/i30-pd-dashboard/blob/e190459fda0438ab736db946a0c30366a4dcc08f/INSTALL.md)

2026-11-29 commit `6497b842f1ae801cd6868bb26494398bdf10b3d5`은 차주의 USB 앱 갱신 확인을 기록한다. 해당 기능이 있는 Hub의 사전 설치가 선결 조건이며 설치 성공 분기는 여전히 `UNKNOWN`이다. 앱 번들은 두 앱으로 제한된다. 최초 앱 설치와 구분한다. [USB 갱신 기록](https://github.com/sung9155/i30-pd-dashboard/blob/6497b842f1ae801cd6868bb26494398bdf10b3d5/docs/USB_UPDATE.md)

## 출처 귀속 및 증거 한계

i30 저장소의 `docs/LIMITATIONS.md`는 첫머리에서 원작 Veloster 문서를 그대로 둔다고 명시한다. 그 안의 2026-10-22 일반 앱 UID 설치·실행 보고는 **Veloster 증거**이며 i30 PD의 별도 실차 관측으로 세지 않는다. i30 최초 포팅 코드 이력은 2026-11-02 commit `cd925b48e42871c0489ff266a41eb372274ed87d`에서 확인했다. 선행 기록의 전체 최초 설치 여부를 단정하지 않는다.

공개 Releases와 Issues 목록도 검토했다. 확인 가능한 현재 공개 목록에서 위 판정을 바꾸는 최초 설치의 독립 증거는 찾지 못했다. Issues 목록은 접근 가능한 화면 범위이며 모든 과거 이슈·첨부를 전수 검증한 것은 아니다. 개발자 작성 설명과 실차 세션 원본 증거의 차이를 유지한다.

## 결론

초기 commit은 Veloster 앱 설치·실행 보고의 시점과 일반 앱 UID를 구체화한다. i30 자료는 특정 세 빌드에서 설치·동작 보고를 구체화하며, USB 후속 갱신 보고의 이력도 고정한다. 두 사례 모두 `RESEARCHER_REPORTED / COMPARISON_ONLY`다. 일반 앱 UID 실행은 root 없이 실행되는 사례를 뒷받침하나 설치 시점 권한·ADB 진입 전제까지 확정하지 않는다. 최초 설치라는 사건의 완전한 독립 증거는 확보하지 못했다.

국내 `KR_INITIAL_APK_INSTALL_PATH: NOT_CONFIRMED`, `KR_PACKAGEINSTALLER_AVAILABILITY: UNKNOWN`, `KR_SIGNATURE_TRUST_POLICY: UNKNOWN`, `KR_APPLICATION_LAUNCH_PATH: NOT_CONFIRMED` 판정은 변경되지 않는다. K3 GT 자료는 미확보이며, 파일이 제공되면 출처·공유 가능 범위·차량·빌드·경로·크기·SHA-256을 먼저 확인한다. 추가 실차 시험이나 추출을 요청하지 않는다. 이 최초 설치 사례의 반복 조사는 신규 증거까지 보류한다.

읽기 전용 `git log`, `git show`, `rg`, `sed`와 공개 웹 자료를 사용했다. 비교 저장소의 Git 이력을 추가로 가져왔으며 코드·설치기 실행이나 외부 연락은 수행하지 않았다. 국내 LGK `CLOSED_WITH_LIMITATIONS`, QEMU `PAUSED`, APK 추가 개발 `DEFERRED`, 실차 ADB·Root·APK 설치·펌웨어 변경 `NO_GO`를 유지한다.
