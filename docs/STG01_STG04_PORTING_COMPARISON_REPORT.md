# STG01 / STG04 보완 — i30 PD 및 Veloster N 포팅 구조 비교 연구

## 1. 작업 ID

`STG01` / `STG04` 보완 범위. 신규 작업 ID는 생성하지 않는다. 본 보고서는 `APPROVED_WITH_MINOR_CORRECTIONS`에 따른 최소 정정을 반영해 `COMPLETED_WITH_LIMITATIONS`로 종료한다. 기존 STG01 Kernel Log/DropBox 분석의 `APPROVED / COMPLETED_WITH_LIMITATIONS`와 실차 ADB/Root `NO_GO`를 유지한다.

## 2. 작업 목적

국내 2020 Stinger Gen5 Standard 기준값을 유지한 채, 공개된 Veloster N Dashboard와 i30 PD Dashboard의 실제 포팅 구조·OEM 의존성·ADB/APK 전제·백업/복구 한계를 정적 비교한다. 목적은 재사용 가능한 구조와 국내 Stinger에서 필요한 최소 시스템 자료를 구분하는 것이며, 앱 구현·빌드·설치·실차 시험은 포함하지 않는다.

## 3. 수행한 작업

- 로컬 기존 보고서와 분석 산출물을 재사용했다. `veloster-n-dashboard`, `i30-pd-dashboard`의 로컬 clone/download는 없었다.
- GitHub 공개 HTML/API/raw 문서를 읽기 전용으로 열람했다. README, INSTALL, BUILD, STATUS, manifest, `UsbDebugControl.java`, `FontManager.java`, `menu-entry/profile.json`, installer README, i30 포팅 README, compare/commit metadata, 공개 Issue/PR 상태를 확인했다.
- 공개 인증 값, Factory Test 명령 바이트, 비밀번호, 키/서명 개인값은 이 문서에 옮기지 않았다.
- 국내 Stinger 원본 로그 재분석, 실차 연결, ADB/Root/Recovery/Factory Test, firmware 수정, 외부 코드 실행, commit/push는 하지 않았다.

## 4. 변경 파일

신규 생성:

- `/Users/monoless/Works/stinger-native/docs/STG01_STG04_PORTING_COMPARISON_REPORT.md`

변경하지 않은 문서:

- `/Users/monoless/Works/stinger-native/ROADMAP.md`
- `/Users/monoless/Works/stinger-native/docs/BASELINE.md`
- `/Users/monoless/Works/stinger-native/docs/STINGER_NATIVE_RESEARCH_HANDOFF.md`
- 기존 STG01/STG04/STG05 보고서

## 5. 실행한 명령

- 로컬 확인: `find`, `git status --porcelain`
- 공개 조회: GitHub repository/contents/commit/compare/issues/pulls API와 raw 문서 읽기 전용 조회
- 문서 검증: `git diff --check`, `git diff --no-index --check` (신규 untracked 문서), 민감 패턴 검색, 원본 로그 해시 재확인

## 6. 테스트 결과

- 신규 앱을 구현하거나 빌드하지 않았으므로 unit test/build test는 없다.
- 신규 문서의 whitespace 검사와 내부 상대 링크/파일 존재 검사를 수행했다.
- 문서에 구체 인증 후보 값, Factory Test 명령 바이트, 비밀번호, VIN, 전화번호, 이메일, 계정 식별자가 없음을 확인했다.
- 기존 원본 로그 해시가 이전 기록과 동일함을 재확인했다.
- `git status`는 신규 문서만 untracked로 표시하며 commit/push는 하지 않았다.

## 7. 확인된 사실

### 7.1 공개 기준점

| 항목 | Veloster N | i30 PD | 확인 등급 |
|---|---|---|---|
| 원본 저장소 | `reikop/veloster-n-dashboard`, public, default branch `main` | `sung9155/i30-pd-dashboard`, public fork, default branch `main` | `VERIFIED_PUBLIC` |
| 고정 대조 커밋 | 조회 시점 `main` HEAD `908a5546859a537683f97d637e2c216b251a576b`, 2026-11-28, "Release 1.15.0: USB update" | README가 원본 비교 기준으로 `2be141b`를 명시; 전체 SHA `2be141bf47ee808a43b3307edd00b6b37341fc0c`, 2026-10-26 | `VERIFIED_PUBLIC` |
| 현재 i30 HEAD | 해당 없음 | `0cfc8062d0a7d4954ef0c72de8379cd906c39de4`, 2026-11-29, USB 업데이트 문서 갱신 | `VERIFIED_PUBLIC` |
| 비교 범위 | 해당 없음 | GitHub compare 화면 메타데이터는 base `2be141b`, head `main`, 3 contributors, 657 commits, 593 files changed 표시. 전체 커밋·변경 파일 수를 포팅 필수 변경량으로 해석하지 않는다. | `VERIFIED_PUBLIC_METADATA` |
| gen5fw | `rgerganov/gen5fw`, standard Gen5 firmware patch/deploy tools, 해외 펌웨어 수정·재패키징 사례 | 동일 도구를 i30/Veloster 앱 포팅 근거로 쓰지 않음 | `VERIFIED_PUBLIC` |

`2be141b`는 i30 README가 명시한 원본 비교 commit이다. 이 값은 포크 저장소 history에 존재하며 작성자는 원본작자 `reikop`이다. 다만 upstream `main`의 현재 HEAD와 동일하다는 뜻은 아니다.

### 7.2 차량별 포팅 변경사항

| 분류 | Veloster N 원본 | i30 PD 포팅본 | 근거 등급 |
|---|---|---|---|
| 제품 식별 | `ro.product.name=jsn_kr`, API 17, 검증 빌드 `eng.vmadmin.20250902.081552`; installer가 product/SDK 확인, build 불일치는 경고 후 계속 | `pd_kr`, API 17, 확인 빌드 3종; installer가 `pd_kr` 확인, 다른 빌드는 경고/값 검증 요청 | `VERIFIED_PUBLIC` |
| Android 빌드 호환 | Android 4.2.2/API 17, DEX 035, V1/JAR 서명, min/target 17 | 동일 API/DEX/서명 계승; AOSP **platform** test key 서명이 PD에서 필요 | `VERIFIED_PUBLIC` |
| 패키지명 | `com.veloster.dashboard`, `com.veloster.carplayhub` | 동일 패키지명 계승 | `VERIFIED_PUBLIC` |
| 차량 데이터 | JSN Signals, hscan feed, N Mode, PSG/Micom 계열 OEM 데이터 | hscan slot 재해석, `i30pd_port/HSCAN_DECODE.md`, `i30pd_port/logs`, `i30pd_port/tools`; 차에 쓰지 않고 읽기만 한다는 저자 명시 | `VERIFIED_PUBLIC_DOCUMENT` |
| API 변경 | `MiscManager.setSystem(5/6)`, `com.hkmc.Feature.hasFeature("com.hkmc.software.ium")`, property `sys.usb.config` / `persist.sys.dipo.state` | feature 없음 경로에서 `intent.action.FACTORY_TEST` broadcast로 uart/micom 경유, 상태는 `sys.usb.config` 확인; 일부 OEM service 부재 시 fallback | `VERIFIED_PUBLIC_SOURCE` |
| Launcher/My Apps | Dashboard Activity + `com.veloster.carplayhub/.HubActivity`; ☆/알림/HOME 가장자리 바로가기 | 동일 HubActivity 계승, MODE/☆/quick entry 변형은 open PR/실험 포함 | `VERIFIED_PUBLIC` |
| 설치/삭제 | Windows/mac/Linux/phone installer, `adb install -r`, same version skip, signature 충돌 시 uninstall 후 재설치 | GUI installer, `adb install -r`, 삭제/원래대로, signature 충돌 처리, USB update stick | `VERIFIED_PUBLIC` |
| 시스템 수정 | compile-stub은 build-only, 실제 runtime은 차량 `automotive` library 필요; font 변경은 `/system/bin/amossu` 호출, 재부팅 요구 | SystemUI 1초 안내 화면 patch, `MicomFactoryService`, `setCustomKey`, `INSTALL_PACKAGES`/`DELETE_PACKAGES` 등 platform-signed 권한 사용 | `VERIFIED_PUBLIC` |

분류:

- **공통 코드:** `apps/dashboard`, `apps/hub`, `shared/src/com/veloster/*`, `menu-entry` 기본 구조, Java 7/API 17/DEX 035, Android 4.2 V1 signing 요구, host test/build script 패턴.
- **차량별 코드:** `jsn_kr`/`pd_kr` product gate, build incremental gate, feature 분기, signal slot decode, gear/RPM/TMU/TPMS 해석, quick entry 키 처리, HUD/Neon Drive 모델.
- **펌웨어별 해외 비교 코드:** `compile-stubs/` 선언, `automotive` library, `MicomFactoryService`, `Feature`/`MiscManager`, `HKMC_SystemUI`, `HKMC_EngineerMode`, `HKMC_SwUpdate`, feature XML, OEM signature trust. 국내 Engineering Mode 우선 연구 대상은 실차 로그에서 확인된 `com.lge.ivi.engineermode`이며, `HKMC_EngineerMode`/`HKMC_SwUpdate`는 해외 비교 대상이다. 국내 updater 패키지명은 현재 `UNKNOWN`이다.
- **현재 자료로 검증 불가 코드:** 국내 Stinger 동일 class 구현 본체, 국내 feature 값, 국내 ADB menu, 국내 `adbd`, USB VID/PID, root helper 존재/권한, recovery/backup 성공. 상태는 `BLOCKED_BY_MISSING_EVIDENCE`로 구분한다.

### 7.3 OEM Framework 및 class 목록

공개 stub/class와 실제 참조는 다음과 같이 구분한다.

| FQCN 또는 식별자 | libraries/권한 | 호출 위치 | Stinger 기존 자료와의 관계 | 판정 |
|---|---|---|---|---|
| `com.hkmc.misc.MiscManager.setSystem(int)` | OEM `automotive`/framework, reflection | Veloster `UsbDebugControl`; i30 feature 분기 후 호출 | 미국형 JADX에 `MiscManager` import 및 `getLCDTemperature()/getLCDInfo()/setNavigationForeground()` 호출은 있으나 `setSystem(5/6)`는 미확인 | 공통 참조 가능, USB 경로 동일성 `UNKNOWN` |
| `com.hkmc.Feature.hasFeature(String)` | OEM framework | Veloster/i30 `UsbDebugControl` | 기존 Stinger 로그/DEX에 feature 본체 미확보 | `UNKNOWN` |
| `com.hkmc.software.ium` | feature flag | Veloster 즉시 path, i30 부재 시 factory path | 국내 feature 값/존재 `UNKNOWN` | `UNKNOWN` |
| `android.os.SystemProperties.get()` | Android framework | `sys.usb.config`, `persist.sys.dipo.state` | Recovery property dump는 있으나 normal boot USB state는 없음 | `ESTIMATE_NOT_LOGGED` for normal boot |
| `intent.action.FACTORY_TEST` / `intent.extra.FACTORY_TEST` broadcast | OEM/system service | i30 `UsbDebugControl` | 기존 JADX 지정 범위에서 미확인 | 공개 i30 source만 `VERIFIED_SOURCE` |
| `com.hkmc.micom.*`, `com.hkmc.bcm.*`, `com.hkmc.pgs.*`, `com.hkmc.media.*`, `com.hkmc.setup.*`, `com.hkmc.VehicleInfoManager` | build-only stub | compile classpath | 국내 구현 본체 미확보 | `BUILD_ONLY_STUB` |
| `com.hkmc.device.EngineeringMode` | 해외 OEM framework 비교 대상 | 기존 미국형 JADX `NaviDeviceManager`, `NaviConfig` 참조/생성 | 국내 우선 연구 대상은 `com.lge.ivi.engineermode`; HKMC class는 해외 비교용 | `SIMPLE_REFERENCE` + `CALL_SITE`; 국내 body `UNKNOWN` |
| `com.hkmc.system.app.swupdate/.UpdateModeActivity` | 해외 Activity component | `NaviConfig` component enabled 조회 | 국내 updater package/activity는 `UNKNOWN` | `RELATED_IMPLEMENTATION`, 국내 `UNKNOWN` |
| `com.android.settings.deviceinfo.SystemInfoActivity` | AOSP/OEM Settings | `NaviConfig` intent | 숨은 touch 처리 증거 아님 | `CALL_SITE`, 구현 `UNKNOWN` |
| `/system/bin/amossu` | setuid root helper | Veloster `FontManager.root()` | 국내 존재/소유자/권한/정책 `UNKNOWN` | `VERIFIED_SOURCE` (Veloster), 국내 `UNKNOWN` |
| `android.permission.INSTALL_PACKAGES`, `DELETE_PACKAGES`, `REBOOT`, `SYSTEM_ALERT_WINDOW`, `WRITE/READ_EXTERNAL_STORAGE`, `RECEIVE_BOOT_COMPLETED` | platform signature/permission policy | manifest | 국내 설치 서명 신뢰/권한 정책 `UNKNOWN` | `VERIFIED_PUBLIC`, Stinger `UNKNOWN` |

Build-only stub는 compile 편의용이며 실제 차량 framework 구현 본체가 아니다. 실제 실행에는 차량의 `automotive` library가 필요하다는 점이 `docs/BUILD.md`에 명시되어 있다.

### 7.4 ADB 및 APK 설치 전제조건 비교

| 항목 | Veloster N | i30 PD | 국내 Stinger |
|---|---|---|---|
| Engineering Mode 진입 | Settings → SW 정보/업데이트 숨은 touch, code path 분석 근거; 사용자 실차 시도는 실패 보고 | 설치 문서상 초기 진입 요구, 구체 인증 처리 본체 미확인 | 진입 성공 관찰은 있으나 `Module Info`/ADB 메뉴 미발견; 원인 `UNKNOWN` |
| Factory Test 의존 | Diagnosis → Factory Test 초기 필수 | 동일 계열, feature 부재 시 broadcast로 포트 전환 | `NOT_FOUND_IN_INSPECTED_MENUS`; 부재 확정 아님 |
| OEM USB 제어 | `MiscManager.setSystem(5/6)`, `ium` feature | `ium` 없으면 factory broadcast, `MicomFactoryService` 주석 | feature/service 미확보, `UNKNOWN` |
| USB Host/Device | 차 USB port ↔ PC/phone OTG, success report with USB VID/PID | A-A/data cable, device `pd_kr`, VID/PID 일부 보고 | VID/PID/configfs/port role `UNKNOWN` |
| ADB shell | `adb devices -l`, getprop 성공 보고 | adb install/logcat 성공 기록 | `UNKNOWN`, 실차 NO_GO |
| 일반 shell vs root shell | 일반 shell 설치 성공과 `amossu root` researcher report 구분 | root 성공 근거 이번 범위에서 미확인 | 일반 shell도 `UNKNOWN`, root `UNVERIFIED/BLOCKED` |
| APK 권한/서명 | AOSP platform test key, V1/JAR, signature match 필요 | 동일 platform key 필요; testkey는 거절 사례 | 서명 신뢰 정책 `UNKNOWN` |
| OEM system app 수정 | menu-entry는 선택형, OEM source 필요, public 배포 없음 | SystemUI patch는 separate consent flow, hash/build gate | 모두 미적용 |
| 재부팅 지속성 | USB debug는 restart 후 off; font는 reboot 후 확인 요구 | debug broadcast는 nonpersistent, restart 후 CarPlay 복귀 주석 | `UNVERIFIED`, 재부팅/복구 검증 없음 |

모든 내용은 정적 비교 한정이며 공개 인증 값과 명령 바이트는 재출력하지 않았다.

### 7.5 시스템 자료 확보 및 복구 전략

- Veloster N 연구자는 download firmware `system.ext4`, `/app`, `/framework`, ODEX/resource를 함께 정적 분석했다. 공개 문서는 code path와 특정 차량 성공을 보고하지만 OEM 원문은 배포하지 않는다.
- i30 PD 연구자는 upstream commit `2be141b` 대비 포크 diff, 실차 capture log, hscan decode, installer/build 문서, hash/signature gate를 공개했다.
- i30 installer는 product gate, release hash, APK size/SHA-256, signature check, same-version skip, uninstall/restore, USB stick safety를 문서화한다. 다만 실제 차내 backup/system image 복구 성공은 아니다.
- Veloster installer도 bundle hash, product gate, same version skip, signature conflict handling을 가지며, 진단 기록은 읽기 전용이다.
- APK backup은 app settings/APK 재설치 수준이고, 전체 system/eMMC backup은 별개다. 기존 STG05 결론대로 SD RAW는 내장 저장소 전체 백업이 아니다.

### 7.6 국내 Stinger 적용성 비교표

| 기능 | 분류 | 근거 | 상태 |
|---|---|---|---|
| 일반 Android APK 실행 | `GENERIC_ANDROID` + `OEM_DEPENDENT` | Android 4.2.2/API 17, ARMv7, DEX 035; 설치 권한/서명 신뢰 미확인 | `UNVERIFIED` |
| Hello, Stinger! (단순 APK) | `GENERIC_ANDROID` | 이론적 단계이나 서명/ABI/install 경로 미검증 | `NOT_IMPLEMENTED`, `UNVERIFIED` |
| 독립 Launcher | `GENERIC_ANDROID` + `OEM_DEPENDENT` | manifest/HubActivity 패턴은 공통; domestic launcher entry unknown | `UNVERIFIED` |
| 순정 앱과 공존 | `OEM_DEPENDENT` | package/signature/resource 충돌 가능성; platform signature 필요 사례 | `UNVERIFIED` |
| 재부팅 이후 지속성 | `VEHICLE_DEPENDENT` + `ROOT_REQUIREMENT_UNKNOWN` | boot receiver/quick entry는 platform feature 의존 | `UNVERIFIED` |
| 읽기 전용 차량 데이터 활용 | `VEHICLE_DEPENDENT` | i30 hscan slot decode는 차종별; Stinger 신호 배치 없음 | `BLOCKED` by data |
| 순정 HUD 연동 | `VEHICLE_DEPENDENT` | HUD/Cluster renderer는 공통 UI, signal source는 차량별 | `BLOCKED` by data/API |
| ADB/Root 경로 | `ROOT_REQUIREMENT_UNKNOWN` + `BLOCKED` | Veloster/i30 사례는 타차량, domestic NO_GO | `NO_GO` |

## 8. 추론 및 가설

- Veloster N → i30 PD 포팅은 **앱 골격 재사용 + 차량별 데이터/USB/OEM 분기 치환** 구조다. 일반 dashboard rendering code는 상당 부분 공통이지만, product gate, signal decode, feature/USB path, installer 권한은 차량/펌웨어별이다.
- i30 PD의 성공은 같은 앱 계층이 두 플랫폼에서 동작할 수 있음을 보여주지만, 국내 Stinger에 동일 OEM API·feature·signature·USB 경로가 있다는 증명은 아니다.
- 국내 Stinger에서 가장 큰 병목은 UI code가 아니라 **순정 최초 진입, feature/service 존재, 서명 신뢰, 차량 데이터 slot 해석**이다.
- Recovery property dump의 `ro.debuggable=1`/`ro.secure=1`은 normal Android boot 증거가 아니며 ADB 가용성 근거로 쓰지 않는다.
- Build-only stub는 compile 편의용이며 framework 본체로 승격할 수 없다.
- USB debug ON/OFF와 일반 shell, APK install, root shell은 서로 다른 검증 단계다. 한 단계의 성공이 다음 단계를 입증하지 않는다.

## 9. 미검증 사항

- 국내 Stinger APK/ODEX body, full Activity list, permission policy, `Feature`/`MiscManager`/`MicomFactoryService` 구현, `com.hkmc.software.ium` 존재 여부
- `adbd`, USB VID/PID, configfs/gadget, host/device 역할, 물리 열거
- `amossu` 존재/권한/setuid/root shell 정책
- domestic signature trust, `INSTALL_PACKAGES`/`DELETE_PACKAGES` 부여 여부
- Stinger hscan/can signal slot, HUD data source, 진단 request safety
- reboot persistence, complete backup/restore, boot-unrecoverable recovery
- 2 decompression-failed DropBox member, held by existing limitation
- root/ADB success on domestic vehicle

## 10. 위험 및 제약

- 신규 작업 ID 없음, existing log analysis repeat 없음, 원본/민감 자료 외부 전송 없음.
- 저장소 clone/download, manufacturer server access, external code execution, external contact, firmware/package/installation 없음.
- 실차 connection, ADB/Root, Factory Test, Recovery/Factory Reset, MICOM/ECU/CAN, settings changes 모두 금지 유지.
- 공개 인증 값·Factory Test 명령 바이트·비밀번호는 공개 범위에서 제외했다.
- 공개 GitHub metadata는 조회 시점 값이며 가변적이다. 커밋 SHA와 HEAD는 보고 시점 기준이다.
- 보고서 승인 전 ROADMAP/milestone을 변경하지 않는다.

## 11. 완료 조건 충족 여부

| 완료 조건 | 결과 |
|---|---|
| 기존 두 프로젝트의 실제 포팅 차이 정리 | 충족: commit/compare/manifest/INSTALL/BUILD/source 기준 정리 |
| OEM Framework 및 차량별 의존성 목록 | 충족: public class/feature/permission 목록과 stub 구분 |
| 국내 Stinger 적용성 비교표 | 충족: 기능별 GENERIC/OEM/VEHICLE/ROOT/BLOCKED 분류 |
| 일반 APK 설치와 Root 필요성 분리 | 충족: shell/install/root 단계 분리, 근거 등급 유지 |
| 백업 및 복구 검증 한계 정리 | 충족: APK backup vs system backup 구분, verification 없음 명시 |
| 필요한 국내 시스템 자료 최소 목록 | 충족: 아래 12.1 참조 |
| 추가 로컬 연구 가능 여부 판단 | 충족: 공개 source 정리 가능, 신규 바이너리 없이는 구현 확인 불가 |
| 실제 신규 증거 없을 경우 명확히 종료 | 충족: 신규 국내 증거 없음, 반복 분석 종료 |
| 실차 NO_GO 유지 | 충족 |

## 12. 다음 작업 제안 및 필수 결론

### 12.1 최소 국내 시스템 자료 목록

| 우선 | 자료 | 목적 | 현재 |
|---|---|---|---|
| P0 | same-build `com.lge.ivi.engineermode` APK/ODEX 대응 파일 + resource | 국내 Engineering Activity/service/ADB menu 확인 | `NOT_ACQUIRED` |
| P0 | same-build 국내 updater package APK/ODEX 대응 파일 + resource | 국내 최초 진입 UI/업데이트 인증 확인 | package `UNKNOWN`, `NOT_ACQUIRED` |
| P1 | `HKMC_SwUpdate` / `HKMC_EngineerMode` 해외 비교용 APK/ODEX | 해외 OEM 구현 계열 비교 | `RELATED_IMPLEMENTATION`, `NOT_ACQUIRED` |
| P0 | same-build `framework` JAR/ODEX 최소 set | DEX/ODEX 분석 의존 해소 | `NOT_ACQUIRED` |
| P0 | `build.prop`, `default.prop`, `packages.xml` | product/build/package/권한 대조 | Recovery property dump만 부분 존재 |
| P1 | `adbd`, `init*.rc`, USB gadget/config/property | ADB와 port 역할 확인 | `NOT_ACQUIRED` |
| P1 | `Feature`, `MiscManager`, `MicomFactoryService`, feature XML | USB path 분기 확인 | `NOT_ACQUIRED` |
| P1 | `amossu` metadata/policy | root helper 존재/권한 확인 | `NOT_ACQUIRED` |
| P1 | hscan/slot capture, DBC, signal evidence | vehicle data/HUD feasibility | `NOT_ACQUIRED` |
| P2 | verified full backup/restore, recovery image | 복구 가능성 검증 | `NOT_ACQUIRED` |

### 12.2 추가 로컬 연구 가능 여부

현재 보유 자료만으로 가능한 것은 다음이다.

1. 공개 Veloster/i30 source, commit, manifest, installer 문서의 정적 비교와 domestic baseline 대조.
2. 기존 미국형 JADX 산출물에서 이미 확인된 `MiscManager`, `EngineeringMode`, `UpdateModeActivity`, `SystemInfoActivity` 참조의 분류 유지.
3. 공개 포팅 구조를 바탕으로 **요구 자료 목록과 검증 기준**을 정리하는 문서화.
4. 타차량 사례를 domestic proof로 승격하지 않는 한계 검토.

현재 자료로 검증 불가(`BLOCKED_BY_MISSING_EVIDENCE`)인 항목은 다음이다.

1. 순정 최초 진입 UI/인증 처리 본체.
2. Engineering Activity/Service, ADB menu 표시 조건, feature/policy.
3. `MiscManager.setSystem`, `MicomFactoryService`, `ium` feature의 실제 구현과 domestic 적용 여부.
4. USB gadget/configfs/VID/PID/adbd 존재 여부.
5. `amossu` 존재·권한·root shell 가능성.
6. Korean Stinger signal slot/HUD data source.
7. signature trust, install permission, reboot persistence, backup/restore 성공.

### 12.3 Root 없이 일반 APK 실행 목표의 별도 경로 근거

**근거가 있다.** 단, 성공 확정이 아니라 별도 경로를 설정할 기술적 근거가 있다.

- Android 4.2/API 17, ARMv7, V1/JAR 서명, platform test key, `adb install -r` 성공 사례가 Veloster N과 i30 PD에서 공개 문서로 보고되었다.
- 두 프로젝트는 dashboard/hub APK가 순정 앱을 대체하지 않고 설치·공존하는 구조를 보여준다.
- i30 PD는 root 성공 근거 없이 dashboard data read와 app install/실행 사례를 문서화한다. 적어도 **일반 APK install/exec 경로를 root shell과 분리해서 평가할 근거**는 있다.
- 단, 국내 Stinger에서는 product gate, signature trust, installer permission, feature/service, signal source가 `UNKNOWN`이다. 따라서 목표는 `GENERIC_ANDROID + OEM_DEPENDENT / UNVERIFIED`로 설정하고, root 획득과 연동하지 않는 별도 트랙으로만 둔다.

### 12.4 최종 질문에 대한 결론

1. **현재 보유한 자료만으로 추가 연구 가능한 것은?** 공개 포팅 구조 비교, 기존 DEX 참조의 재분류, 필요 자료/검증 기준 문서화, domestic NO_GO 유지 평가까지 가능하다. 신규 국내 구현을 확정하는 연구는 불가능하다.
2. **현재 자료로 검증 불가한 것은?** Engineering/updater APK·ODEX·resource, framework, build/package metadata, adbd/USB config, OEM feature/service, root helper, signal slot, signature policy, backup/recovery proof. 상태는 `BLOCKED_BY_MISSING_EVIDENCE`다.
3. **Root 없이 일반 APK를 실행하는 목표를 별도 경로로 설정할 근거가 있는가?** 있다. 타차량 Gen5 사례가 일반 APK install/실행과 root shell을 분리해 보여준다. 다만 국내 Stinger 적용성은 `UNVERIFIED`이며 실차 시도는 `NO_GO`다.

### 12.5 다음 작업 제안

- 본 보고서는 최소 정정 반영 후 `COMPLETED_WITH_LIMITATIONS`로 종료한다. ROADMAP/milestone은 사용자 승인 전 보류한다.
- 실차/ADB/Root/download/clone은 즉시 허용되지 않는다. 후속은 문서 범위의 `REVIEW_ONLY`로 제한한다.
- 신규 증거가 도착하면 기존 등급 규칙(`LOG_REFERENCE`, `PROPERTY_DUMP`, `DERIVED_FROM_LOG`, `ESTIMATE_NOT_LOGGED`, `CALL_SITE`, `FALSE_POSITIVE`, `UNKNOWN`)과 `BLOCKED_BY_MISSING_EVIDENCE`로 재분류하고, 신규 작업 ID 여부는 사용자 승인 후 결정한다.
- commit/push는 별도 명시 승인 전 하지 않는다.
