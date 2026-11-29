# Stinger Native 연구 성과와 현재 상태 — LLM 전달용

작성 기준: 2026-11-28 프로젝트 기록 및 이후 사용자의 승인·상태 지시, 2026-11-29 공개 증거 보완 수행 범위 승인과 STG01 Engineering Mode 역추적 최종 승인, 같은 날 사용자가 보고한 국내 Engineering Mode 실차 진입 증거 반영. 이 문서는 기존 자료와 사용자 확인 상태를 정리한 인계 자료이며 새 바이너리 분석이나 실차 시험 결과가 아니다. 상대 링크는 이 문서의 위치를 기준으로 한다. 현재 승인 상태의 단일 기준은 [로드맵](../ROADMAP.md)이다. 사용자가 명시적으로 승인한 최신 상태를 따르며, 개별 과거 보고서의 ‘리뷰 대기’ 등 작성 당시 상태보다 우선한다. 진입 절차·비밀번호·커뮤니티 원문·실차 사진은 이 문서와 공개 문서에 기록하지 않는다.

## 1. 프로젝트 목표와 현재 결론

2020년형 국내 Kia Stinger 3.3 GT RWD의 순정 Gen5 Standard AVN에서, 순정 기능을 보존하면서 장기적으로 Root Shell·네이티브 앱·HUD 연동을 연구한다. 초기 추가 투자 비용은 0원이다. Raspberry Pi CarPlay 송신과 루팅 스마트폰 활용은 후순위이며 Gen5W 컨버전과 추가 장비 구매는 보류한다.

**연구 성과는 있다.** 국내 지도 SD 이미지의 구조와 메타데이터를 검증하고, 해외 펌웨어와 내비게이션 코드의 공통점·차이를 좁혔으며, 해외 Root 성공 사례의 전제와 국내 적용을 막는 근거 부족을 구체화했다. 자료 확보를 위한 공개 연구 문의와 오프라인 분석 기반도 마련했다.

**아직 국내 차량 Root는 달성하지 못했다.** 국내 순정 시스템·복구 구성요소와 검증된 내장 저장소 백업·복구 수단이 부족하다. 기존 해외 성공 사례, `.ver` 호환성 또는 CRC 표본 일치만으로 국내에서 Root가 가능하거나 안전하다고 판단할 수 없다.

## 2. 대상 차량과 신뢰 범위

| 항목 | 기준값 |
|---|---|
| 차량 | 2020 Kia Stinger 3.3 GT RWD |
| AVN | 국내형 순정 8인치 Gen5 Standard, 순정 HUD |
| 모델 | `CKCS.S5ALC.KR` |
| SW | `CK_20MY.KOR.SOP.061.250114.STD_H` |
| MICOM | `CK_20MY.KOR.0.4.531.230209.MICOM` |
| Navigation App | `STD5L.KOR.KIA.251021.0fed0ad` |
| 지도 | `KOR.18.49.69.000.201.0` |
| MON | `01.30` |
| 화면상 업데이트 날짜 | 2025.05.16 |
| 실차 확인일 | 2026-11-24 |

출처: [BASELINE.md](BASELINE.md)의 사용자 실차 확인값. SD 카드와 내장 시스템 전체의 버전 일치는 확인되지 않았다. 2026-11-29 사용자 실차 증거로 Engineering Mode 진입은 `CONFIRMED_ON_VEHICLE`, 최초 진입 방법은 `USER_VERIFIED_PRIVATE`다. 진입 방법·비밀번호·커뮤니티 원문·사진은 비공개 민감 자료이며 임의 복원하지 않고 사용자 제공 대기 상태로 기록한다. 비교 후보 K5 JF PE 국내형은 `JFES.S5ALC.KR`, `JF_PE.KOR.SOP.061.250114.STD_H`, `JF_PE.KOR.0.4.531.230209.MICOM`이며 SW 계열·빌드 식별자·MICOM 버전이 일치하지만 바이너리 동일성은 **UNVERIFIED**다. 2026-11-29 승인된 LGE 플랫폼 계보 연구에서 국내 SD의 `oem_variant_resource.npkg` `CAR_LIST` Platform 필드가 `STD5-LGE`(`CK`/`CK19`)로 확인됐다. `JFPE`도 `STD5-LGE`, 유럽 Tucson `TLFL`은 `STD5-MOBIS`, `ECN-LGE`는 별도 5개 VehicleCode다. 증거 수준은 `OEM_BINARY_STRING`이며 매핑표 적용 범위·실제 장착 AVN 대응·명칭 공식 정의는 별도 검증 대상이다. `ECN-LGE`가 국내 Stinger 값이라는 가설과 Tucson 공통 플랫폼 가설은 철회했고, `koecn`·`ECN-LGE`·`STD5-LGE`의 관계는 **UNKNOWN**이다. 국내·유럽 컨테이너의 공통 payload는 독립 2증거로 계산하지 않는다. 실제 차량의 Bootloader, 정확한 SoC 서브모델, 물리 RAM 확정값, Recovery 접근 및 복구 성공은 직접 증거가 없어 **UNKNOWN**이다. 2026-11-29 Kernel Log/DropBox로 일부 플랫폼 값이 확인됐으나 제조사 진본 인증이나 전체 구성 확정은 아니다. 다른 차량의 사양을 국내 baseline으로 대입하지 않는다.

## 3. 국내 SD 이미지와 메타데이터 연구 성과

1. **SD 보존:** 과거 국내 SD RAW의 Mac·ANALYSIS_HOST 사본은 각 31,104,958,464 bytes이고, 과거 검증 기록의 SHA-256은 `d60f6847ac0af52d7c473ab004d153d5ded69d974acaea888df03cc50a9a232b`이다. 당시 원본은 쓰기 가능으로 마운트된 이력이 있으며 장치 수준 쓰기 차단 미확인 상태에서 승인된 예외 절차로 수집됐다. 이 해시는 해당 검증 시점에 한정되며 물리 SD의 현재 상태를 뜻하지 않는다. **SD 이미지는 AVN 내장 저장소 백업이 아니다.** [STG05 보고서](STG05_REPORT.md).
2. **파일 목록:** 국내 `.ver`의 선언 파일 357개와 기존 이미지 파일시스템 인벤토리 기록의 경로·크기가 일치했다. 인벤토리 전체는 458개이고 `.ver`에 선언되지 않은 파일은 101개다. 정확한 중복 및 NFC·대소문자 정규화 충돌은 0건이다. 당시 기록상 인벤토리는 `.ver`와 독립적으로 파일시스템을 순회했으나 **최초 생성 코드를 독립적으로 재실행하지 못했다**. 경로·크기 일치는 바이트 내용과 무결성의 증명이 아니다. [보완 B](STG01_SUPPLEMENT_2026-11-28_B.md).
3. **Gen5W `.ver` 파서:** [gen5w-utils](https://github.com/Helloyunho/gen5w-utils) commit `c8d6bc476dd983c1fbf7c311f201e6f0d4aed47f`의 실제 소스를 검토하고 국내 `.ver` 사본이 `parse_ver.py`의 문법으로 파싱됨을 확인했다. 357개 경로 비교는 도구가 생략하는 상위 경로를 원본에서 별도로 읽어 수행했다. 이는 **목록 문법 호환성**이며 ENC 복호화, 업데이트 컨테이너, 전체 펌웨어 또는 실차 호환성을 뜻하지 않는다. [보완 A](STG01_SUPPLEMENT_2026-11-28_A.md).
4. **CRC 표본:** 5개 사본의 `.ver` 선언값은 전체 파일의 표준 CRC32 계산과 일치했다. 이 중 3개 음수는 signed 32-bit 표현을 unsigned로 변환해 일치시켰다. 0바이트 표본 하나는 경계 사례로 알고리즘 식별 증거가 제한적이다. 이 결과를 나머지 전체 파일이나 AVN의 실제 무결성·서명 검증 정책으로 일반화할 수 없다. [보완 C](STG01_SUPPLEMENT_2026-11-28_C.md).
5. **미선언 파일 분류:** 101개를 기존 증거에 따라 분류했다. 이 중 OS·파일시스템 메타데이터 후보 99개의 실제 내부 내용과 생성 주체는 확인하지 못했다. `.ver` 미선언을 검증·서명 대상에서 제외됐다는 뜻으로 해석하지 않는다. [보완 C](STG01_SUPPLEMENT_2026-11-28_C.md).
6. **무결성:** A~C 각 작업에서 보고된 범위의 원본·분석 사본 해시를 확인했고, C에서는 이미지 사본 전체의 작업 직전·직후 SHA-256 일치를 기록했다. 모든 과거 작업이나 물리 SD에 일괄 적용할 수는 없다. [연구 현황](STG01_RESEARCH.md).

## 4. 해외 펌웨어·내비게이션 코드 비교 성과

- **비교 자료 확보:** 미국 Stinger `CK19.USA.SOP.V140.250506.STD_H`와 유럽 Tucson `TLFL.EUR.SOP.V140.251023.STD_M` 자료 및 인벤토리가 있다. 기록상 US 2,206개 파일, EU 1,452개 파일이 각 시점의 manifest로 검증됐다. 유럽 V140은 원 저자가 분석한 Tucson V126과 다른 버전이다. 두 자료가 해외 Stinger Root 성공 당시 펌웨어와 동일한지는 모른다. [STG03-11](STG03_11_REPORT.md).
- **시스템 앱 본체와 등록의 구분:** US와 EU의 배포 userdata 기록에서 `HKMC_EngineerMode.apk` 및 `HKMC_SwUpdate.apk` 등록 단서를 찾았다. 해당 사실은 APK 본체, 시스템 파티션, 실제 차량의 앱 설치 상태 또는 Recovery 확보를 의미하지 않는다. [STG03-06](STG03_06_REPORT.md), [STG03-11](STG03_11_REPORT.md).
- **ENC 비교:** EU와 US에서 대응하는 두 내비게이션 ENC 파일은 각각 SHA-256이 같았고, 국내 대응 ENC 두 종류는 각각 이 해외 파일들과 달랐다. 파일 단위 바이트 비교이지 복호화 가능성이나 기능 차이를 증명하지 않는다. [STG03-11](STG03_11_REPORT.md).
- **미국형 JNI 정적 흐름:** 기존 US APK/라이브러리 분석에서 내비게이션 파일의 복호화 호출과 `.so`/`.sign` 관련 RSA 검증 호출 경로를 추적했다. 해당 JNI의 AES-CBC 설정 호출에서는 **256비트 키 설정**이 보였고, 별도 Gen5W `decrypt_navi.py`는 **AES-128-CBC**를 사용한다. 입력 파일과 처리 계층이 같은지 미확인이다. AES 설정 호출이나 함수명만으로 국내 ENC의 실제 알고리즘 또는 전체 OTA 검증 방식을 확정하지 않는다. [STG03-10](STG03_10_REPORT.md), [보완 A](STG01_SUPPLEMENT_2026-11-28_A.md).
- **국내 `upgrade.lgk`:** 기존에 확보한 컨테이너의 내부 구조와 실제 처리 경로는 미해결이다. 새 처리 코드나 형식 근거 없이 복호화·무작위 키 탐색을 진행하지 않는다. 내비 ENC와 LGK가 같은 포맷이라는 증거도 없다.

## 5. Gen5·Gen5W 및 해외 Root 연구 성과

- [원 연구자 후속 글](https://xakcop.com/post/hyundai-hack-2/)은 해외 2020 Stinger에서 ADB 연결 및 전체 Root 과정 성공을 보고한다. [gen5fw 고정 README](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/README.md)는 원래 캐나다 펌웨어 차량에 중동 펌웨어를 사용한 사례를 기술한다. 이는 연구자·협력자의 **보고**이며 현재 국내 차량에서의 직접 검증은 아니다.
- 공개 기록에 사례가 나타나는 시점은 2023-01-17까지 확인했다. 정확한 실차 성공 날짜, 성공한 중동 SW 버전·파일 해시·AVN 부품번호는 미확인이다. 중동 펌웨어를 사용한 이유와 Root의 필수 조건 여부, 캐나다 순정에서도 같은 방식이 통하는지는 알 수 없다.
- 연구자가 기술한 Gen5 접근은 특정 Recovery·이미지 처리 경로, Engineering 기능과 ADB, stock setuid `amossu` 및 기기별 권한 정책 등에 의존한다. ADB 연결과 Root 획득은 별개다. 국내 기기에 `amossu`가 존재하는지와 소유자·권한·SELinux·mount 정책은 UNKNOWN이다. 실제 차량 적용 절차는 승인되지 않았다. [비교 연구](STG01_CROSS_PLATFORM_ROOT_RESEARCH.md).
- 2026-11-29 공개 증거 보완에 따라 Veloster N Dashboard는 P0 비교 연구 대상, i30 PD Dashboard는 P1 이식 구조 비교 대상으로 추가했다. 두 프로젝트의 공통 `com.veloster.*` 계승과 차이(`com.hkmc.software.ium`, `MiscManager.setSystem`, Engineering Factory Test/`MicomFactoryService`, 서명·신호 가정)는 비교 근거이지 국내 Stinger 이식성의 증명이 아니다. [공개 근거 보고서](STG01_PUBLIC_EVIDENCE_REPORT.md). 같은 날 최종 승인으로 STG01 국내 Gen5 공개 증거·Engineering Mode 진입 구현 역추적 보완을 종료했다. 국내 DEX에서 EngineeringMode 객체 생성·호출과 SW 정보 component/intent 참조를 확인했으나 구현 본체와 순정 최초 진입 UI·인증 구현은 미확보다. 2026-11-29 사용자 실차 확인으로 진입 자체는 `CONFIRMED_ON_VEHICLE`이고 최초 진입 방법은 `USER_VERIFIED_PRIVATE`로 분류한다. 확인된 메뉴는 Navigation, Screen Capture, Log, Factory Reset, Telematics Server Setting, DMB EWS Test, Navigation 하위 GPS/DR/MM·Route·Debug·Config·Version, VCRM Standard Log, Hafmma : CopyToNavi, Shortcut Mode, DTC Check, AR View Test, Show Debug Text, Show Debug Menu List, Use ScreenCapture, Show RG Prompt, Show ISLA Data다. 메뉴 존재와 실제 기능·권한은 구분한다. ADB 메뉴는 `NOT_FOUND_IN_INSPECTED_MENUS`, 국내 ADB 숨김 정책은 `UNVERIFIED_KR`이다. 구현 분석은 BLOCKED, 기존 국내 자료 분석은 PAUSED다.
- 같은 보완에서 소스 코드의 `/system/bin/amossu` 호출은 `VERIFIED_SOURCE`, setuid/root 동작은 `RESEARCHER_REPORTED`, 국내 Stinger 존재는 `UNKNOWN`으로 분리했다. 2026-11-29 기존 gen5fw README와 연구자 후속 글을 대조한 `Module Info`, `mDispAdb`, `ADB_HIDE_FEATURE`, `com.hkmc.software.engineermode.adb_hide.xml`, Engineering APK, `amossu`는 해외 연구 결과이거나 국내 미확인 항목이다. 국내 확인 메뉴에 `Module Info`와 ADB 메뉴는 없었다. 일반 APK 표시는 root를 요구하지 않지만 ABI·API·설치 경로·신뢰 서명·OEM 공유 라이브러리·런치 진입점·복원 정책은 국내 Stinger에서 대부분 UNKNOWN이다. 백업 스크립트나 제거 가이드는 내부 저장소·부팅 실패 복구 성공을 입증하지 않는다.
- Gen5W의 [NEMESIS](https://github.com/xwtk/hmg_nemesis)는 Android 기반 특정 Gen5W를 대상으로 하며, 최초 권한 획득 경로와 설치 후 실행 환경을 구분해 검토했다. 공개 사례별로 SoC·업데이트 구조 및 Android/Linux 계열 차이가 있어 Gen5W를 단순한 화면·Wi-Fi 차이로만 가정할 수 없다. 국내 Gen5의 동일 구성이나 취약점은 확인되지 않았다. CROSS-01에서 읽은 NEMESIS `main`의 정확한 HEAD commit은 고정하지 못해 재현성에 제한이 있다.

## 6. NUDL 오프라인 연구 성과와 한계

공개 nudl v1.3.0 commit `2a0e31a0e562941e23fcd4b7f94f9907c0ac776f`을 확보해 메타데이터 조회와 펌웨어 다운로드 호출 경로를 조사했다. 별도 연구 사본에 manifest-only 명령을 작성하고 고정 Rust·Cargo 의존성을 갖춘 네트워크 차단 환경에서 빌드했다.

- 전체 CLI 시험 13개와 별도 실행한 기존 모듈 시험 6개가 통과했다. **6개는 13개에 포함되는 동일 시험**이므로 독립 시험 19개로 합산하지 않는다.
- 통제된 mock에서 다운로드 진입점 미호출을 계측하고 직접 호출하는 양성 대조를 확인했다. 별도 loopback 시험 빌드는 실제 HTTP 오류·timeout·redirect·출력 실패 및 분할 수신의 8 MiB 제한을 검사했다. 12바이트 합성 파일을 이용한 로컬 다운로드 회귀도 수행했다.
- loopback은 서버 주소만 치환한 **별도 빌드**다. 원래 보존 실행 파일 자체의 HTTP 경로, 실제 TLS·제조사 응답 호환성, HTTP 시험 빌드의 다운로드 함수 직접 계측과 다운로드 기능 전체 회귀는 미검증이다. 국내 공식 배포 manifest나 시스템 펌웨어는 확보하지 않았다. [NUDL 오프라인 보고서](STG01_NUDL_OFFLINE_IMPLEMENTATION.md).
- 상태는 **CLOSED_WITH_LIMITATIONS**, HTTP 통합 검증 PARTIAL, 실시간 조회 보류다. 이 결과는 제조사 서비스 이용조건이나 실시간 조회 승인이 아니다.

## 7. 지금까지 해결하지 못한 핵심 문제

1. 국내 `upgrade.lgk`의 내부 구조, 처리기와 검증 경로.
2. 국내 ENC의 실제 암호 형식과 평문, SIGN의 검증 구조 및 실제 사용 여부.
3. 국내 순정 updater, Engineering APK·대응 ODEX, `amossu` 및 관련 권한·설정의 실체.
4. 현재 차량의 OS·하드웨어·부트 체인과 내장 파티션 구성.
5. Engineering Mode 접근, ADB 노출·인증, Root 경로 및 부작용.
6. AVN 내장 저장소의 정확한 백업 범위와 부팅 불능 상황에서 검증된 복구 수단.
7. 해외 Root 성공에 쓰인 정확한 버전 및 지역별·버전별 성공 조건.

이 공백 때문에 국내 Root 적용성은 **UNVERIFIED/BLOCKED**이고 실차 ADB 및 Root는 **NO_GO**다. 이 판단은 연구가 성과 없이 끝났다는 뜻이 아니라, 실제 차량에 적용할 근거와 복구 조건이 아직 없다는 뜻이다.

## 8. 다음에 필요한 최소 증거

**P0:** 국내 동일 빌드의 `HKMC_SwUpdate.apk/.odex` 대응 파일, `HKMC_EngineerMode.apk/.odex` 대응 파일, 관련 framework/resource, 그리고 위 파일의 출처·빌드·무결성 정보. 파일명은 비교 플랫폼 기반 후보이며 국내 Stinger의 실제 파일명으로 확정하지 않는다. 2026-11-29 승인 기준 P0는 국내 Stinger 동일 빌드, K5 JF PE `STD5-LGE`, 국내 Engineering APK/ODEX 및 LGE Framework, LG전자 공식 공개 소스 확보 후보다. P1은 기타 `STD5-LGE` VehicleCode 대응 차량, 국내 LGE AVN 포렌식 논문 사례, 해외 Stinger Root 성공 사례, Veloster N 및 i30 PD APK 설치 구현이다. 유럽 Tucson(`STD5-MOBIS`)은 동일 플랫폼 비교 대상이 아닌 차이점 비교 대상으로만 유지하고 추가 분석은 보류한다. 논문에 등장하는 K5·니로 EV의 정확한 Platform 라벨은 `UNKNOWN`이다. K5 JF PE 국내형을 우선 비교 대상으로 추가하고, Veloster N Dashboard는 P0, i30 PD Dashboard는 P1 비교 대상으로 유지한다. 국내 Engineering Mode는 실차 진입이 확인됐지만 구현 본체와 ADB 숨김 정책은 미확인이므로 `com.hkmc.software.engineermode.adb_hide.xml`, `Module Info`, `mDispAdb`, `ADB_HIDE_FEATURE` 대응 여부를 기존 자료 대조 범위에서 구분한다. 개별 파일이나 이미 존재하는 비민감 속성 기록이 있으면 전체 펌웨어 없이도 일부 질문을 정적 검토할 수 있다. 진입 절차와 비밀번호는 공개 질의나 외부 AI에 전달하지 않는다.

**P1:** `build.prop`, `packages.xml`, 관련 시스템 서비스, 국내 Stinger `amossu` 존재·소유자·mode·권한 정책 증거, 검증 가능한 백업·복구 자료. i30 PD 차량별 이식 구조, 제조사 API·Framework 비교, 최소 일반 APK 실행 선행 조건, 성공 당시 중동형 원본 및 캐나다형 비교 자료, OS/시스템 구성, 내장 파티션·Recovery도 비교 대상으로 유지한다. 다른 차량·지역·버전은 비교 대상으로만 사용한다. 중동형은 PC 정적 비교용이며 국내 차량에 설치하지 않는다.

**출처·버전·해시 확인 항목:** 자료를 받으면 원문·제공자·차량·지역·모델·SW·파일 크기·SHA-256·제공된 서명·수신 날짜·URL을 기록하고, APK/ODEX 짝과 framework/resource가 같은 빌드인지 확인한다. build metadata와 packages 등록 경로는 파일 본체 확보로 승격하지 않는다. 자체 해시 일치와 제조사 진본 인증은 다르다. 필요한 최소 오프라인 정적 분석은 사용자 리뷰와 승인 이후에만 제안한다. 구체적인 출처 후보·공백 및 미발송 문의는 [자료 확보 보고서](STG01_CROSS_EVIDENCE_ACQUISITION.md)와 [기존 요청서](STG01_SUPPLEMENT_2026-11-28_C_REQUESTS.md)를 참고한다.

**P2:** Gen5 QEMU 공개 근거, 커스텀 대시보드·런처, 순정 물리 HUD 연동. Gen5 QEMU kernel은 공개 근거가 없어 `UNKNOWN`으로 유지한다. Gen5W/NEMESIS는 별도 플랫폼으로만 비교한다.

위 출처·버전·해시 확인 항목을 적용하고 기존 자료와 중복을 확인한다. 필요한 최소 오프라인 정적 분석 계획은 사용자 리뷰와 승인 이후에만 제안한다.

## 9. 외부 문의와 승인 상태

[gen5fw Issue #37](https://github.com/rgerganov/gen5fw/issues/37)은 **프로젝트 사용자가 ChatGPT의 도움을 받아 직접 작성한 공식 외부 연구 문의**다. 기록상 `SUBMITTED / WAITING_FOR_RESPONSE`. ChatGPT의 신규 답변 모니터링은 사용자가 등록했다고 확인했다: `REGISTERED (USER_CONFIRMED)`. 이 문서는 답변을 새로 조회하지 않았으며 답변 상태를 실시간으로 보장하지 않는다. 중복 게시·새 Issue·사용자 승인 없는 연락은 하지 않는다.

- STG00 완료; STG01 부분 완료 및 보완 A~C 승인; STG02 기존 범위 승인·추가 자료 필요; STG03·04 기존 수행 범위 승인. STG05는 **조사 완료 승인**, 실제 백업·복구 수단과 성공은 미검증.
- STG06-PREP01~03 완료 승인; 실차 ADB·Root 본 작업은 NO_GO·미착수. STG07 이후 미착수, STP00~07 보류.
- STG01 보완 A~C, CROSS-01·02 완료 승인. 2026-11-29 공개 증거 및 Engineering Mode 진입 구현 역추적 보완은 최종 ACCEPTED로 종료; 신규 작업 ID 없음. 같은 날 사용자 실차 증거로 Engineering Mode 진입 `CONFIRMED_ON_VEHICLE`, 최초 진입 방법 `USER_VERIFIED_PRIVATE`, ADB 메뉴 `NOT_FOUND_IN_INSPECTED_MENUS`, 국내 ADB 숨김 정책 `UNVERIFIED_KR`을 기록했다. 구현 분석 BLOCKED, 기존 국내 자료 분석 PAUSED, 신규 시스템 자료 INCOMPLETE, 외부 신규 증거 WAITING_FOR_NEW_EVIDENCE. 국내 Stinger Root 적용성 입증이나 Milestone 1 달성이 아니며 M1은 부분 진전·미달성, M2는 NO_GO다.
- 2026-11-29 사용자 제공 Kernel Log·DropBox 추가 분석은 `APPROVED_WITH_MINOR_CORRECTIONS` 정정 후 `COMPLETED_WITH_LIMITATIONS`로 종료하며 기존 STG01 승인 상태와 별도 관리한다. `bits_per_pixel:32`는 Kernel Log 직접 기록으로 정정했고 Android 4.2.2·API 17·JDQ39·`LGE/koecn/koecn`·`TCC893X_EVM`·`user/release-keys`·2025-01-14 빌드 반영을 확인했다. DropBox 커버리지는 전체 1,115 / 성공 1,000 / 초과 접근 84 / 실패 2 / 미지원 21이다. `setSystem` 103건과 태그 71건은 오탐 유지, Engineering Mode 관찰 구성요소·Recovery 10개·OEM 업데이터 문맥·파티션 매핑 출처를 정리했다. 실차 ADB·Root NO_GO, M1 미달성, M2 NO_GO, M3 미착수 유지.

- ENC/SIGN 및 해외 네이티브 라이브러리 처리 구조 연구 **COMPLETED_WITH_LIMITATIONS 종결**: STG03-13/FU·14·15 모두 APPROVED. 국내 시스템 자료 **INCOMPLETE**, 외부 자료 **WAITING_FOR_EVIDENCE**, 국내 Root **UNVERIFIED/BLOCKED**, 국내 ENC/LGK **UNRESOLVED**, 국내외 네이티브 로딩 동일성 **UNVERIFIED**, **M1 미달성, M2 및 실차 ADB/Root NO_GO, M3 미착수**. SIGN은 해외 코드상 내부 앱 데이터 저장소의 `.so`를 대상으로 하나 실제 검증 성공과 불일치 원인은 미확정. updater/Engineering 직접 연결 근거 미발견. L0 자율 승인 유지, 신규 질문·증거 없는 반복 금지.
- 병목 구분: 국내 Stinger는 **동일 빌드 시스템 패키지 및 구현 파일 확보 문제**다. 해외 비교 펌웨어는 **확보한 외부 패키지에서 내부 시스템 구성 요소를 확보하지 못한 문제**다. Tucson V126과 V140의 동일 경로 및 외부 컨테이너 형식은 내부 구조, 암호화 정책 또는 호환성의 동일성을 의미하지 않는다. 2026-11-29 Tucson V126 교차 검토는 기존 범위 내 문서 정정으로 종료하며 신규 작업 ID를 만들지 않는다.
- 신규 자료 우선순위 **P0**: K5 JF PE 국내형 우선 비교 자료, 해외 Root 성공 당시 중동형 SW·AVN 모델, 중동 펌웨어 사용 이유와 필수 조건, 국내 동일 빌드 Navi APK·네이티브 라이브러리, 국내 Engineering APK·ODEX·Framework, 국내 순정 updater, 국내 amossu 존재·권한 정책. **P1**: 국내 build.prop·OS/하드웨어 정보, 내장 파티션·Recovery, 검증 가능한 백업·복구 사례, 해외 성공 당시 펌웨어 원본, 국내 시스템 펌웨어 전체. Engineering Mode 진입 절차와 비밀번호는 우선순위 질의에 포함하지 않는다.
- 보류: AES/RSA 내부 구현 상세, OTP 드라이버·ioctl, PRNM·지도 콘텐츠 상세, MPD 인증, UPGRADE.LGK 처리, 기존 ENC/SIGN 반복, 기존 국내 자료 반복 분석, NUDL 추가 개발, 신규 바이너리 분석·도구 개발. 재개 조건 중 국내 Stinger Engineering Mode 성공 사례는 2026-11-29 사용자 실차 증거로 확인됐다. 이 증거로 기존 자료 대조와 문서 갱신 범위만 처리하며, 검증 가능한 백업·복구 사례나 별도 안전 승인 없이 실차 NO_GO를 해제하지 않는다.
- **M1 부분 진전·미달성, M2 NO_GO, M3 미착수.** 신규 자료나 외부 답변만으로 실차 NO_GO가 자동 해제되지는 않는다.

## 10. 다른 LLM이 지켜야 할 조건

- 새 증거 없이 기존 자료를 반복 분석하지 않으며 사용자 승인 없이 새 작업 ID를 생성하지 않는다.
- 원본 SD 쓰기·변경, 실차 연결·설정 변경, 펌웨어 생성·수정·재패키징·설치, 지역 간 교차 설치, MICOM/ECU 수정 및 CAN 송신은 금지다.
- 국내 SoC·OS·Root·복구 성공을 추정으로 채우지 않는다. 해외 연구자의 주장, 프로젝트의 직접 정적 확인, 가설, 미확인을 구분한다.
- 제조사 서버 접근·실제 파일 다운로드·외부 게시나 연락은 현재 금지한다. NUDL 추가 개발은 보류한다. 물리 SD 접근도 별도 승인 전 금지한다.
- 외부 답변 수신 시 원문·작성자·날짜·URL을 기록하고 직접 확인과 제3자 의견을 구분한 다음 기존 결과·국내 baseline과 비교한다. 필요한 최소 후속 작업을 제안하고 사용자 리뷰·승인 후 시작한다.
- 연구용 `analysis/`, `upstream/`과 민감 자료 `private/`, `private-research/`는 Git 제외 대상이다. 진입 절차·비밀번호·커뮤니티 원문·실차 사진은 외부 AI API·자동 컨텍스트·외부 검색에 전달하지 않는다. `.gitignore`는 접근 통제 자체를 보장하지 않고 기존 추적·커밋 이력 노출 여부는 별도 확인한다. 실제 원본이 없으면 임의 복원하지 않고 사용자 제공 대기로 기록한다. 저장소 이력만으로 분석 자료를 복원할 수 있다고 가정하지 않는다.

## 11. 환경, 자료 보존 및 역할

MacBook은 개발·Git·문서 관리 및 Navigation Updater 환경이고 ANALYSIS_HOST은 `LOCAL_ARTIFACT_DIR/`의 연구 저장소·정적 분석 서버다. 국내 SD RAW 사본의 과거 보존 위치와 검증 범위는 [백업 인벤토리](STG05_BACKUP_INVENTORY.md), 해외 자료의 인벤토리·검증 기록은 [STG03 최종 보고서](STG03_FINAL_REPORT.md)를 따른다. RAW와 자료는 Git 제외일 수 있고 Git만으로 복원할 수 없다. 현재 파일 상태나 해시를 이번 문서 정비에서 재검증하지 않았다. 자체 SHA-256은 제조사 진본 인증이 아니다. 보유 장비의 추가 상세 사양은 확인된 기록 없이 추정하지 않는다.

사용자는 방향·위험 및 단계 승인을 결정한다. ChatGPT는 연구 리뷰와 사용자가 확인한 모니터링을 담당하고 연구 수행자와 도구는 승인 범위의 문서·오프라인 작업과 근거 기록을 담당한다. 기존 기록에는 Codex와 DeepSeek의 작업 결과가 함께 포함된다. ChatGPT의 Issue 답변 및 매월 24일 Gen5 동향 모니터링은 사용자 확인 상태이며 Codex가 최신 답변이나 예약 실행을 확인한 것은 아니다. 별도 모니터링 프로그램을 만들지 않는다.

## 12. 재개 조건과 최소 후속 작업

신규 증거가 없으면 대기한다. 2026-11-29 Engineering Mode 성공 증거는 이 순서에 따라 민감 원문·사진을 비공개로 분류하고, 차량·지역·SW·MICOM 일치를 기존 Baseline과 대조했으며, 메뉴 관찰과 기능·권한을 구분하고 최소 후속 범위만 남겼다. 원문·사진 파일은 로컬에서 확인하지 않았으므로 사용자 제공 대기로 기록한다. 앞으로 증거가 도착하면 ① 원문·출처·작성자·날짜를 비공개로 기록 ② 차량·지역·모델·SW와 신뢰 범위 확인 ③ 파일 크기·SHA-256·제공된 서명과 중복 확인 ④ 기존 연구 및 국내 Baseline 비교 ⑤ 해결 가능한 질문 식별 ⑥ 최소 후속 작업 제안 ⑦ 사용자 승인 후 연구 재개 순서로 처리한다. 실차 NO_GO는 별도 안전·복구 검토와 승인 없이 해제되지 않는다. [안전 규칙](../AGENTS.md), [Engineering Mode 안전 계획](ENGINEERING_MODE_SAFETY.md), [복구 평가](STG05_REPORT.md), [기술 백로그](STG03_RESEARCH_BACKLOG.md), [결정 기록](DECISIONS.md)을 함께 참조한다.


공개 준비와 기술 주장별 추적은 [증거 인덱스](RESEARCH_EVIDENCE_INDEX.md) 및 [재현성 안내](REPRODUCIBILITY.md)를 따른다. 이 문서 정리는 연구 재개 승인이 아니다.

상세 연구 증거와 공개 범위 축소 전 문서 사본은 로컬 전용으로 보존하며 Git만으로 복원되지 않는다. 공개 범위 축소는 기술 결론의 철회가 아니다.
