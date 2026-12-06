# EXP-20261206-06 APK 설치 경로 비교 연구

## 연구 질문과 자료

2026-12-06 사용자 지시에 따라 기존 해외 사례의 실제 소스에서 최초 설치와 후속 앱 갱신의 전제조건을 비교하고, AOSP API 17 설치 UI와 패키지 관리자의 경계를 조사했다. 국내 펌웨어와 실차는 실행하지 않았다. 앞서 보류한 추가 공개 소스 확보 및 비공식 연구의 정적 검토를 수행했다. Android 설치 모델은 국내 OEM 구현의 가설을 구성하는 비교 기준이다.

| 자료 | 고정 버전 및 출처 | 취급 |
|---|---|---|
| AOSP PackageInstaller | tag `android-4.2.2_r1`, commit `8c61b898160c77798d72840fb990476ccfcb9eaf`, Apache 2.0 | 정적 검토. [원본](https://github.com/aosp-mirror/platform_packages_apps_packageinstaller/tree/8c61b898160c77798d72840fb990476ccfcb9eaf) |
| Veloster N Dashboard | commit `a04c46927cb509a1e41e06518fc6528703564f0c`, 2026-11-30, MIT | 소스·저자 검증 범위. [원본](https://github.com/reikop/veloster-n-dashboard/tree/a04c46927cb509a1e41e06518fc6528703564f0c) |
| i30 PD Dashboard | commit `e190459fda0438ab736db946a0c30366a4dcc08f`, 2026-12-06, MIT | 소스·저자 실차 보고. [원본](https://github.com/sung9155/i30-pd-dashboard/tree/e190459fda0438ab736db946a0c30366a4dcc08f) |
| gen5fw | 로컬 commit `8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27` | 비교용 MOBIS 펌웨어 포맷. [원본](https://github.com/rgerganov/gen5fw/tree/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27) |
| iGAS 도구 | 로컬 commit `6396e8b8ea512533cf2b6c43587c89fb2a3c4982` | ZIP 갱신 패키지 정적 코드. [원본](https://github.com/atawi44/hyundai-igas-firmware-tools/tree/6396e8b8ea512533cf2b6c43587c89fb2a3c4982) |

신규 공개 저장소 3개는 임시 작업 디렉터리에 clone하고, 확인한 15개 소스·문서 및 라이선스 파일은 Git 제외 `analysis/EXP-20261206-06/`에 보존했다. 참조 파일 SHA-256은 아래와 같다. 해시는 이번 사본의 바이트 식별이며 저작자 또는 제조사 진본 인증이 아니다.

| 파일 | SHA-256 |
|---|---|
| AOSP `AndroidManifest.xml` | `183ae4594f6aa66d0739ffd1d52d7a2412d32c59eb16c2c2632f088f04fd0415` |
| AOSP `PackageInstallerActivity.java` | `d2b0d7c4634f18b57a6262c8d7ff7f961ef667df11bb16be28c7bd1a351bcee2` |
| AOSP `InstallAppProgress.java` | `6b470f0745de0031fe083951e9a58e4972c6bfa9f000be9f582840d8137c58fe` |
| Veloster `UsbInstaller.java` | `14614201d963664e9f8a8da59e222528ac9481719f396c06efa55e249e7e5510` |
| i30 `UsbInstaller.java` | `640a80e422f91fd1854b15ce497ab45715b0c9d909adb038e7406132fb5d3c43` |

## 신규 관찰 — i30 PD USB 앱 갱신

i30 PD 프로젝트의 `docs/USB_UPDATE.md`는 2026-11-29 차주가 USB로 두 앱을 **실차 갱신**했다고 보고한다. 같은 문서는 API 17 에뮬레이터에서 갱신 흐름을 별도로 보고한다. 이는 `RESEARCHER_REPORTED / COMPARISON_ONLY`이며 독립 재현하지 않았다. 대상은 i30 PD `pd_kr` API 17로, 국내 Stinger `koecn`의 동일한 OEM 정책을 입증하지 않는다. [고정 문서](https://github.com/sung9155/i30-pd-dashboard/blob/e190459fda0438ab736db946a0c30366a4dcc08f/docs/USB_UPDATE.md)

코드의 앱별 역할을 확인했다. **해당 기능이 포함된 Hub가 먼저 설치되어야 한다.** `UsbInstaller`는 서명된 번들과 기기·패키지·버전·해시 조건을 검사하고, 설치 요청을 보낸 뒤 설치 버전의 변화를 확인한다. 코드에는 권한이 허용된 앱의 패키지 관리자 호출과 거부 시 시스템 설치 UI를 요청하는 대체 분기가 있다. 프로젝트 문서는 번들의 대상이 두 앱이라고 기술한다. **실차 보고가 구체적으로 어느 분기를 사용했는지 명시하지 않으므로 분기별 실차 성공은 `UNKNOWN`이다.** 이 사례는 사전 설치된 사용자 앱의 업데이트 경로에 대한 신규 근거다. 순정 Stinger의 첫 APK 설치나 임의 APK 설치 경로는 `NOT_CONFIRMED`다. [i30 구현](https://github.com/sung9155/i30-pd-dashboard/blob/e190459fda0438ab736db946a0c30366a4dcc08f/apps/hub/src/com/veloster/carplayhub/usb/UsbInstaller.java)

Veloster의 대응 구현에도 유사 구조가 있다. 저자의 `docs/USB_UPDATE.md`는 해당 USB 갱신 경로를 API 24 에뮬레이터에서 확인했고 당시 차량에서는 미확인이라고 한다. 두 대시보드 manifest는 `automotive` 공유 라이브러리를 필수로 선언한다. 단순 앱도 해당 OEM 라이브러리를 필요로 한다는 근거는 아니다. 두 Hub는 launcher Activity를 조회하고 접근 가능한 활동을 열도록 구현했다. 국내 순정 Launcher가 동일한 정책을 적용하는지는 `UNKNOWN`이다. [Veloster USB 검증 범위](https://github.com/reikop/veloster-n-dashboard/blob/a04c46927cb509a1e41e06518fc6528703564f0c/docs/USB_UPDATE.md)

기존 Root 사례는 해외 Stinger에서 특정 비교 firmware·Recovery·정책 전제 아래의 연구자 성공 보고이며, 앱 설치에는 별도로 PackageManager와 진입점이 필요하다. 시스템 변경에 필요한 root와 사전 설치된 앱의 일반 Activity 실행·앱 갱신은 별개로 평가한다. 해당 해외 절차의 국내 사용, 실차 적용 및 독립 복구는 검증되지 않았다. [연구자 원문](https://xakcop.com/post/hyundai-hack-2/)

## AOSP API 17 실제 설치 흐름

AOSP `AndroidManifest.xml`은 설치 UI에 설치·삭제 권한을 선언하고 파일 URI 및 APK MIME intent filter를 기술한다. `PackageInstallerActivity`는 패키지 URI를 확인하고 출처 정책 설정을 조회하며 설치 확인 UI를 준비한다. 확인 이후 `InstallAppProgress`가 패키지 관리자에 설치 요청을 전달한다. `PackageManagerService`의 해당 요청은 `INSTALL_PACKAGES`를 확인한다. 즉 요청을 제시하는 앱, 권한을 보유한 설치 UI, 최종 패키지 관리 서비스는 구분되는 구성요소다. ActivityManager는 Activity 실행을 중재하며, OEM Launcher·Settings·Engineering 앱은 별도의 진입점 후보이고 구현 확보 전까지 `UNKNOWN`이다. [AOSP 설치기](https://github.com/aosp-mirror/platform_packages_apps_packageinstaller/tree/8c61b898160c77798d72840fb990476ccfcb9eaf), [AOSP PackageManager](https://android.googlesource.com/platform/frameworks/base.git/%2B/android-4.2.2_r1/services/java/com/android/server/pm/PackageManagerService.java)

이 AOSP 태그의 설치기는 `Settings.Global.INSTALL_NON_MARKET_APPS`의 조회 기본값 0을 사용한다. 특정 시스템 호출자 분기를 별도로 처리하고, 이후 설치 확인 UI가 있다. 이는 이 소스의 동작이며 국내 설정값·UI 존재·허용 상태를 의미하지 않는다. 개발자 서명으로 만든 독립 앱의 설치 허용 여부와 platform 서명에 의해 특정 특권을 부여받는지는 다른 판단이다. 같은 패키지의 갱신에는 기존 서명 비교가 별도로 적용된다.

ADB는 별도 사용 환경의 인증·shell 권한에 의존한다. Android USB gadget 커널 구성은 userspace `init` 서비스·`adbd`, 활성 설정, 포트 역할과 독립적이다. 기존 국내 로그와 커널의 동일 검색을 반복하지 않았다. 국내 설치기·Settings·Launcher·EngineeringMode·framework·services·init·adbd 실물과 정책은 미확보다. [기존 정책 분석](EXP-20261206-04_INSTALL_SECURITY_ARCHITECTURE.md)

## LGK와 K3 GT 재평가

기존 조사에서 국내 LGK 본문 형식·내부 접근법·시스템 구성 요소는 미확인이다. gen5fw의 `decrypt_file`은 특정 크기 헤더·오프셋·고정 블록 구조를 전제로 한다. 기존 검증에서 국내 LGK는 이 **직접 입력의 크기 불변식**에 맞지 않았다. iGAS 도구의 코드와 README는 `update_package.zip` 내부 ZIP 항목을 대상으로 한다. 두 도구의 결과는 다른 공개 도구나 LGK 내부의 모든 계층에 대한 판정이 아니다. [기존 호환성 기록](UPSTREAM_COMPATIBILITY.md)

종료 사유는 국내 LGK 내부 규격과 신뢰할 수 있는 같은 빌드 updater·시스템 구성 요소의 **자료 부족**, 대상 형식에 대응하는 검증된 도구 부족, 기존 질문에서 추가 단서가 없는 상태의 반복 통계 분석 제한이다. 환경 제한과 보안 정책은 실행·무력화 시도를 제한하지만, 허용된 정적 형식 분석 자체의 중단 사유로 일반화하지 않는다. 이번 공개 코드에서 국내 LGK 내부를 식별할 새로운 직접 근거는 찾지 못해 `CLOSED_WITH_LIMITATIONS`를 유지한다.

K3 GT는 연구자 제공 기록에서 시스템 이미지 확보와 파일시스템 관련 정보가 보고됐으나 출처·공유 허가 및 실물은 사용자에게 확인 중이다. 파일시스템 자기 일관성에 대한 기존 산술 검토는 추출 경로의 성공이나 국내 LGK와의 동일성 검증이 아니다. 실제 후보 파일의 존재를 추정하지 않는다. 추가 실차 시험이나 추출을 요청하지 않는다.

## 공개 취약점 — CVE-2016-5195

Debian 보안 추적기는 영향 설명과 upstream 수정 commit `19be0eaffa3ac7d8eb6784ad9bdbc7d67ed8e619`를 명시한다. 배포판별 백포트는 버전별로 다르다. 국내 Linux `3.1.10-tcc` 2025-01-14 빌드 문자열은 수정 존재 여부를 판정하지 못한다. C457 소스에서 특정 패치 형태가 검색되지 않았다는 기존 기록 역시 국내 미패치를 입증하지 않는다. 국내 동일 빌드 커널 소스·패치 이력·빌드 설정 및 실제 적용 결과가 필요하다. 관련 exploit 구현·실행은 수행하지 않았다. [Debian CVE 추적](https://security-tracker.debian.org/tracker/CVE-2016-5195), [upstream 수정](https://github.com/torvalds/linux/commit/19be0eaffa3ac7d8eb6784ad9bdbc7d67ed8e619)

## 판정과 남은 자료

1. 새로 수행한 범위는 공개 대시보드 소스 확보와 사전 설치 앱의 USB 갱신 구조, API 17 설치기 원본 및 공개 CVE 수정 이력의 정적 검토다.
2. i30의 USB 앱 갱신 실차 보고는 신규 비교 근거다. 최초 설치 및 국내 적용 가능성은 판정을 변경하지 않는다.
3. 국내 LGK의 새 내부 규격·검증 가능한 접근법은 확보하지 못해 종전 판정을 유지한다.
4. K3 GT 자료를 사용자가 확보하면 빌드 식별·출처·공유 허가를 확인하고 PackageInstaller, Settings, Launcher, services/framework 및 의존 ODEX를 우선 평가한다. 제공 가능성은 미확인이다.
5. 비Root 앱 갱신 및 사용자 승인 UI의 비교 사례는 기술적 가능성을 뒷받침하지만 국내 기기에 같은 경로가 존재하는지는 `UNKNOWN`이다. 플랫폼 서명된 비교 앱이 실제 보유한 특권과 root shell을 구분한다.
6. 기존 Root 연구는 해외 시스템 구성·서명·접근 전제조건 비교와 필요한 국내 증거 식별에 기여한다. 국내 적용의 검증은 수행하지 않았다.
7. P0 병목은 동일 빌드 OEM 시스템·설치/실행 정책 자료의 부족이다. LGK 형식 미확정은 기술적 병목이며 벤치·실차는 안전 제한으로 검증 불가다. 법적 허용 여부는 관할권과 자료의 권리에 따라 별도로 확인해야 한다.
8. AOSP 설치기와 i30 후속 USB 갱신에 대한 근거가 추가됐다. `KR_APK_INSTALL_PATH: NOT_CONFIRMED`, `KR_SIGNATURE_TRUST_POLICY: UNKNOWN`, `KR_ADB_ACCESS_POLICY: UNKNOWN`, `VEHICLE_APP_INSTALLATION: NO_GO`는 유지한다.

기존 `hello-clean.apk`의 SHA-256 `a275a90d2617c27c1b96554221e88dde20a8d16eef28fc994c68bfa5d00cff36`을 재확인했다. 신규 APK 빌드, 에뮬레이터 실행, 실차·물리 SD 접근, 차량 펌웨어 변경, 우회 실행, 외부 연락은 수행하지 않았다.
