# EXP-20261206-05 공개 APK 사례 및 AOSP 설치 정책

## 목적과 범위

2026-12-06 공개 웹 검색에서 LGE Gen5 차량, 국내 K3 GT BD·K5 JF의 자체 APK 설치·실행과 제조사 지원 개발자 인터페이스를 조사했다. 기존 Ceed CD·Veloster N·i30 PD 사례는 재조사하지 않았다. 공개 자료 열람과 검색을 수행했고 파일 다운로드·제조사 서버 접근·외부 연락은 수행하지 않았다. 검색은 결과가 노출된 범위에 한정된다.

## P0 신규 직접 증거

검색 범위에서 차종·AVN·빌드를 특정하고 자체 APK 설치와 Activity 실행을 뒷받침하는 **신규 LGE Gen5 또는 국내 K3 GT BD·K5 JF 사례는 확인하지 못했다.** 제조사가 지원하는 개발자 APK 설치 인터페이스도 확인하지 못했다. 이 결과는 사례 또는 기능의 부재를 뜻하지 않는다.

| 검토 후보 | 확인된 내용 | 판정 |
|---|---|---|
| 2024년 Gen5W LGE 연구 | 제3자 학술 논문이 Gen5W LGE 업데이트 구성요소의 서명 검사를 분석한다. 자체 펌웨어 연구이며 국내 Stinger Gen5의 일반 APK 설치 사례로 연결할 자료는 없다. | `COMPARISON_ONLY`; 차량 연식·APK 설치·Activity 실행·Root 필요·지원 설치 인터페이스 `UNKNOWN`. [논문](https://link.springer.com/article/10.1007/s11416-024-00522-4) |
| K5 JF 관련 Android 앱 검색 결과 | 공개된 CarBit 앱은 K5 JF용 차량 진단 프로필을 설명한다. 순정 AVN에 앱이 설치되어 Activity가 실행됐다는 기록은 확인되지 않는다. | `NOT_EVIDENCE_OF_AVN_INSTALL`. [앱 설명](https://www.apkmirror.com/apk/mda-vrp/carbit-elm327-obd2/carbit-elm327-obd2-3-5-2-release/) |
| K5 JF 사제 Android 내비 제품 | 제3자 시공 소개는 교체형 내비에 앱 다운로드를 설명한다. 순정 LGE AVN의 설치 증거는 없다. | `AFTERMARKET_ONLY`. [시공 소개](https://oh-car.kr/review/review-202510-224038894109) |

K3 GT 외부 연구자 제공 자료는 공유 권한과 파일 존재가 확인되기 전 비교용 보고로 유지한다. 확보 시 출처·차종·지역·빌드·크기·SHA-256·공유 범위를 먼저 확인한다.

## P1 Android 4.2.2 구현 직접 확인

공개 AOSP `android-4.2.2_r1` 태그의 `PackageManagerService.java`를 웹에서 확인했다. 국내 OEM 코드와의 동일성은 미검증이다.

| 구현 관찰 | 평가 |
|---|---|
| `installPackageWithVerificationAndEncryption`은 호출자에게 `INSTALL_PACKAGES` 권한을 요구한다. | 이 내부 서비스 호출의 권한 검사다. 사용자가 승인하는 설치 UI의 전체 흐름을 단독으로 설명하지 않는다. |
| `verifySignaturesLP`는 기존 패키지와 신규 패키지의 서명을 비교하며, shared user의 서명도 검사한다. | 기존 패키지 갱신·공유 UID와 관련된 비교다. 새로운 독립 패키지에 대한 국내 OEM 허용 정책은 별도다. |
| 권한 부여 코드의 signature 분기는 권한 정의 패키지 또는 platform 패키지와의 서명 일치를 확인하고 system 및 development 플래그에 따른 별도 조건도 다룬다. | 특정 서명 보호 권한의 부여 판단이다. 일반 개발자 키로 서명한 모든 앱의 설치 가능 여부를 의미하지 않는다. |
| `deletePackage`는 `DELETE_PACKAGES` 권한을 확인한다. | 서비스 호출 권한의 관찰이다. 삭제 UI 제공 여부와 사용자 승인 경로는 별도다. |

[AOSP Android 4.2.2 PackageManagerService](https://android.googlesource.com/platform/frameworks/base.git/%2B/android-4.2.2_r1/services/java/com/android/server/pm/PackageManagerService.java)

같은 태그의 PackageInstaller Activity 원문은 이번 웹 도구에서 접근 실패했다. 따라서 설정 기본값·사용자 승인 UI·해당 버전의 설치 activity 흐름은 이번에 확인하지 못했다. 최신 AOSP 또는 다른 커밋 결과를 4.2.2로 대체하지 않는다.

## 후속 판단

`EXP-20261206-04: APPROVED_WITH_LIMITATIONS / COMPLETED_WITH_LIMITATIONS`; `APP_SECURITY_ARCHITECTURE_RESEARCH: PARTIALLY_COMPLETED`; `APP02_NORMAL_INSTALL_PATH`, `KR_APK_INSTALL_PATH`, `KR_APPLICATION_LAUNCH_PATH`는 `NOT_CONFIRMED`; `KR_SIGNATURE_TRUST_POLICY`, `KR_ADB_ACCESS_POLICY`는 `UNKNOWN`; `VEHICLE_APP_INSTALLATION`, `VEHICLE_ADB_ROOT`는 `NO_GO`다. APK 빌드 결과는 기존 승인 상태를 유지한다.

P0 신규 직접 사례는 아직 확보하지 못했다. P1은 AOSP PackageManager 구현의 일부를 직접 확인했고 PackageInstaller 구현은 접근 실패로 남았다. 다음은 사용자가 확보하는 K3 GT 자료의 출처와 빌드 식별을 확인하고, 동일 빌드 PackageInstaller·Settings·Launcher·framework·services 후보의 존재와 공유 범위를 평가하는 것이다. P2 취약점 조사는 이번 범위에서 수행하지 않았다.
