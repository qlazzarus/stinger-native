# EXP-20261206-09 Android 4.2.2 패키지 관리 구조

## 목적·입력

기존 설치 UI 분석 이후, PackageInstaller UI의 파일명 미발견 보고가 시스템 패키지 관리 전체에 무엇을 뜻하는지 AOSP 4.2.2 실제 구현으로 검토했다. K3 GT 보고는 Git 제외 기존 비공개 평가의 연구자 보고이며 바이너리는 미확보다. 이 문서에는 공유 허가 미확인 자료의 세부 목록이나 원문을 싣지 않는다. 국내 Stinger의 실제 구성과 비교 기기의 보고를 구분한다.

공개 AOSP `platform_frameworks_base`의 `android-4.2.2_r1` 소스 9개와 라이선스 고지를 `analysis/EXP-20261206-09/aosp/`에 보존했다. 크기·SHA-256·출처는 같은 디렉터리의 `PROVENANCE.txt`에 기록했다. 원격 tag ref는 `a10f97e9d34135dadda1f69f3a4495e3f442b009`로 관측했으며 별도의 peeled commit 조회는 완료하지 못했다. 태그를 통한 소스 확보와 자체 해시는 OEM 동일성이나 제조사 진본 인증이 아니다. 파일은 읽기 전용 정적 검토만 했다.

## 실제 AOSP 코드의 독립 경로

| 단계·구성요소 | 코드 관측 | 의미와 한계 |
|---|---|---|
| 부팅 | `SystemServer.java:218,250,823,866`은 ActivityManagerService와 PackageManagerService를 시작하고 각각 준비 과정을 호출한다. | 해당 AOSP 서버 기동 경로에 UI PackageInstaller 실행은 보이지 않는다. OEM 기동 구현·상태는 별도. |
| 설치된 앱 등록 | `PackageManagerService.java:1006-1023,1145-1168,1235-1245`는 설정을 읽고 framework·시스템·vendor 및 조건부 사용자 앱 디렉터리를 스캔한다. | 기존 앱의 스캔 경로와 사용자에게 제공되는 설치 UI는 구분된다. 특정 기기의 실제 앱 기동 성공을 증명하지 않는다. |
| 등록과 UID | `Settings.java:175-187,445-486,1211`은 패키지 설정·목록 파일, shared UID 또는 신규 appId 할당과 설정 기록을 구현한다. | `packages.xml`·`packages.list`는 등록 상태의 단서이며 파일 자체가 OEM 실행 정책 전체는 아니다. |
| Manifest와 인증서 | `PackageParser.java:568,942,1017,1889`는 인증서 수집 및 sharedUserId·uses-permission·Activity 파싱을 구현한다. | Manifest 선언, 설치 과정의 인증서 검사와 런타임 권한 부여는 별개다. |
| 컨테이너 서비스 | `PackageManagerService.java:235-238,475-535,5617-5648`은 설치 요청 권한을 검사하고 작업 큐에서 특정 DefaultContainerService component를 bind한다. `DefaultContainerService.java:87,158,316`은 Binder를 통해 복사·패키지 정보 분석 등 기능을 제공한다. | UI 설치기와 별도 구현이지만 서비스 파일의 존재만으로 정상 bind·권한·설치 성공은 확정할 수 없다. |
| 컨테이너 권한 | AOSP `DefaultContainerManifest.xml`은 별도 패키지·서비스를 선언하고 서비스에 `COPY_PROTECTED_DATA` 권한을 요구한다. | APK가 있다거나 exported라는 사실만으로 모든 앱이 호출할 수 있다고 볼 수 없다. |
| 저장소 작업 | `installd.c:135-151,540-562`는 init이 제공하는 제어 소켓을 열고 설치·최적화·삭제 등 작업을 처리한다. | 데몬의 저수준 기능과 사용자가 APK 설치 요청을 할 수 있는 권한은 다른 계층이다. init 소켓 권한 및 실제 서비스 상태는 별도 근거가 필요하다. |
| Activity 실행 | `ActivityManagerService.java:2455-2471,4880-4898`과 `ActivityStack.java:2542-2556,3028`은 Activity 요청·resolve·component 권한과 exported 검사를 보여준다. | 앱 설치 성공, 런처 목록 노출 및 접근 가능한 Activity 실행은 각각 별도 조건이다. |
| 삭제 | 기존 `EXP-20261206-05`에서 AOSP PackageManager의 `DELETE_PACKAGES` 검사 확인. | 삭제 UI와 서비스 권한은 구분하며 국내 안전한 삭제 경로는 미확인. |

AOSP 4.2.2의 `Launcher2` manifest는 HOME Activity를 선언한다. 이는 그 구현의 구성이고 국내 OEM Launcher가 일반 앱을 열거·표시하는지에 관한 증거는 아니다. [AOSP Launcher2 manifest](https://android.googlesource.com/platform/packages/apps/Launcher2/%2B/android-4.2.2_r1/AndroidManifest.xml), [AOSP PackageManagerService](https://android.googlesource.com/platform/frameworks/base.git/%2B/android-4.2.2_r1/services/java/com/android/server/pm/PackageManagerService.java)

**결론:** AOSP 구조에서는 별도의 화면 설치기 APK가 없어도 시스템 서버의 패키지 관리, 부팅 시 앱 등록과 Activity 관리가 유지될 가능성이 있다. 이를 OEM의 실제 가동 상태나 새로운 APK의 설치 가능성으로 승격하지 않는다. 설치를 요청하는 주체와 권한, 컨테이너 서비스의 호출 가능 여부, 서명 및 진입점은 각각 검증이 필요하다. K3 연구자의 특정 이름 미발견은 해당 경로·목록의 보고이며 Android component 전체의 부재를 입증하지 않는다.

## LGE 계보와 공개 LGK 자료

기존 직접 근거상 Stinger CK와 비교 K5 JF PE는 OEM 컨테이너 metadata의 `STD5-LGE` 문자열을 공유하지만 해당 문자열의 실제 기기 적용 범위와 바이너리 동일성은 미검증이다. K3 BD의 식별과 파일 존재는 사용자 전달 연구자 보고이며 원본 바이너리를 받지 못했다. Ceed CD의 LGE framework와 앱 연구, K5 2015의 LGE 장치 및 Niro EV 2018의 Android 4.2.2 분석은 기존 비교 연구다. 차량·지역·연식·빌드가 달라 같은 Launcher 또는 설치 정책을 입증하지 않는다. [기존 플랫폼 비교](STG01_LGE_PLATFORM_RESEARCH_REPORT.md), [K5·Niro 원 논문](https://www.mdpi.com/2076-3417/13/10/6176)

신규 검색에서 2025년 Android IVI 로그 분석 논문의 초록을 찾았다. 공개 검색 메타데이터는 2017~2019년 Kia Jelly Bean IVI 3대 등의 로그 연구를 설명하나 논문 페이지 본문은 도구 접근에 실패했다. 앱 설치·실행 인터페이스 또는 국내 Stinger의 LGE 구현에 대한 직접 근거는 확인하지 못했다. 기존 Ceed CD·Veloster·i30 성공 보고를 신규 관측으로 다시 계산하지 않는다. [2025 논문](https://www.sciencedirect.com/science/article/pii/S2666281725001301)

LG LAN6000/6200 관련 기존 `upgrade_parser` 공개 언급은 재검색 결과에도 나타나지만 원 페이지 직접 접근은 실패했다. 검색 색인의 내용은 원문 검증이 아니며 기존 `NOT_ACCESSIBLE` 판정을 변경하지 않는다. K3 GT의 LGK 기반 자료 확보는 연구자 보고이고 파일·출처·도구·적용성은 미확보다. LGK 내부 형식·해독·시스템 추출의 새 직접 근거를 찾지 못해 `CLOSED_WITH_LIMITATIONS`를 유지한다. [기존 LGK 근거](UPSTREAM_COMPATIBILITY.md)

## K3 GT 바이너리 도착 후 최소 순서

제공 가능한 기존 파일의 출처·공유 권한·차량·빌드·원래 경로·크기·SHA-256을 먼저 확인한다. APK/ODEX 짝을 식별하고 ODEX에 기록된 의존성부터 부분 목록화한다. 실제 같은 빌드 framework 및 bootclasspath를 확인해 checksum을 대조한 뒤, 설치 주체 후보의 manifest·필터·권한, services/framework의 PackageManager 관련 구현, Launcher 후보의 앱 목록 정책을 순차 정적 분석한다. `init`과 build.prop은 서비스 선언·구성의 단서로 구별한다. 동일 빌드 계열과 바이너리 동일성은 별개다. 목록만으로 실제 구현을 주장하지 않으며 추가 실차 시험·추출을 요구하지 않는다.

## 상태 및 답변

K3 바이너리 없이 SystemServer·패키지 스캔·UID·컨테이너 바인딩·설치 데몬·Activity 권한의 AOSP 코드를 새로 확인했다. UI 미발견만으로 해당 시스템의 패키지 관리가 중단됐다고 판단할 수 없다. 국내 LGE 설치기·Launcher·서비스 구현의 **신규 직접 근거는 확보하지 못했다**. 공개 문헌과 AOSP로 구조·비교 질문은 좁힐 수 있지만, 국내 정책 및 K3 구현의 판단에는 실제 동일 빌드 구성 요소가 필요하다. 이 작업은 설치 경로를 실증하는 것이 아니라 필요한 UI·서비스·권한·런처의 증거 공백을 구체화했다.

`KR_INITIAL_APK_INSTALL_PATH: NOT_CONFIRMED`; `KR_SIGNATURE_TRUST_POLICY: UNKNOWN`; `KR_APPLICATION_LAUNCH_PATH: NOT_CONFIRMED`; `K3_BINARIES: NOT_ACQUIRED`; `KR_LGK: CLOSED_WITH_LIMITATIONS`; 실차 설치·ADB·Root·펌웨어 변경 `NO_GO`. 공개 소스 조사, `curl`, `rg`, `sed`, `shasum`, `git ls-remote` 및 링크 검토만 수행했다. 바이너리 실행, QEMU·에뮬레이터·APK 빌드와 실차 접근은 수행하지 않았다.
