# STG01 보완 — LGE / Telechips IVI 플랫폼 조사

## 1. 작업 ID

`STG01` 보완 범위. 신규 작업 ID는 생성하지 않는다. 최종 판정: `APPROVED / COMPLETED_WITH_LIMITATIONS` (2026-11-29 최종 승인). 이 문서는 `APPROVED_WITH_MINOR_CORRECTIONS` 정정을 반영한 판본이며, 승인 후 추가 로컬 분석은 수행하지 않는다.

## 2. 작업 목적

국내 Stinger 실차 로그에서 특정된 LGE / Telechips 플랫폼 단서를 기준으로, 기존 HKMC 중심 비교에서 LGE IVI 플랫폼 계보로 조사 범위를 확장한다. 목적은 신규 증거 존재 여부 확인, 기존 연구와 중복되지 않는 자료 목록 작성, 시스템 바이너리 확보 경로 평가, 최소 자료와 승인 사항 정리다.

## 3. 수행한 작업

- 기존 로컬 보고서와 분석 산출물을 우선 확인했다. 기존 원본 로그 전체를 재분석하지 않았다.
- 로컬 검색으로 `com.lge.ivi.engineermode`, `koecn`, `TCC893X_EVM`, `TCC893x`, `Linux 3.1.10-tcc`, `HNavigationEngineeringAdaptor`, `LGUInitDecrypt`, `verify_upgradeimage`, `wrs_ss_sbdev`, `ivibackup`, `ivilog`의 기존 출처를 확인했다.
- GitHub 공개 검색 API를 읽기 전용으로 조회했다. 코드 검색 API는 인증 오류가 나므로 미확인 상태로 두었다.
- 신규 공개 자료로 MDPI 논문, DOI, LGE 오픈소스 목록, NHTSA TSB URL을 읽기 전용으로 확인했다. DeepSeek 조회에서는 논문/DOI가 HTTP 403, LGE 목록은 모델명 미표시, TSB는 PDF 바이너리 응답으로 세부 추출이 제한됐다.
- ChatGPT가 별도로 확인한 MDPI 원문 및 NHTSA TSB PDF 텍스트 검증 결과를 사용자 전달 증거로 추가 반영했다. DeepSeek가 직접 검증했다고 기록하지 않는다.
- `HKMC_Navi_ECN.apk`, `com.mnsoft.navi`, `ECN`, `ECN-LGE`에 대해 기존 `docs/`·`analysis/` 산출물만 scoped search를 수행했다. 원본 로그 전체는 재분석하지 않았다.
- `ECN-LGE`의 출처를 추적하기 위해 기존 산출물 `analysis/stg03-13/variant_kr.json`·`variant_eu.json`과 생성 코드 `decode_variant.py`, 원본 입력 `oem_variant_resource.npkg`의 해당 필드만 읽기 전용으로 확인했다. 전체 펌웨어 재분석은 하지 않았다.
- clone/download, 제조사 서버 직접 접근, 커뮤니티 원문, 외부 연락, 외부 코드 실행, 취약점 PoC 실행, 실차 접근, 도구 개발은 하지 않았다.

## 4. 변경 파일

신규 생성:

- `/Users/monoless/Works/stinger-native/docs/STG01_LGE_PLATFORM_RESEARCH_REPORT.md`

최소 정정:

- `/Users/monoless/Works/stinger-native/docs/STG01_STG04_PORTING_COMPARISON_REPORT.md`

최종 리뷰 정정(2026-11-29):

- `/Users/monoless/Works/stinger-native/docs/STG01_LGE_PLATFORM_RESEARCH_REPORT.md` — 해시 검증 표현 정정, `ECN-LGE` 출처 추적(7.7.2), 유럽 Tucson 재평가(7.9), 상태표 갱신
- `analysis/` 아래 산출물·코드·원본은 **읽기 전용 확인만** 수행했고 수정·삭제·이동하지 않았다

변경하지 않음:

- `/Users/monoless/Works/stinger-native/ROADMAP.md`
- `/Users/monoless/Works/stinger-native/docs/BASELINE.md`
- 마일스톤 및 기존 원본 로그·분석 산출물

## 5. 실행한 명령

- 로컬: `find`, `git status --porcelain`, `git diff --check`, scoped `search_codebase`
- 공개: GitHub repository search API, MDPI/DOI 페이지, LGE 오픈소스 목록, NHTSA TSB PDF 읽기 전용 조회
- 검증: whitespace/민감 패턴 검사, 분석 산출물 JSON 4개 해시 재확인
- ECN-LGE 출처 추적: `analysis/stg03-13/decode_variant.py` 코드 경로 확인, `firmware/original/stinger_sd_original.img` 및 `firmware/reference/stg03-11-tucson-eu/.../oem_variant_resource.npkg`의 해당 필드만 Base64 디코드 후 cp949 문자열·`Platform` 필드 비교
- whitespace 보강: 미추적 문서 2개에 대해 줄 끝 공백·CRLF·탭 직접 검사 (`git diff --check`는 미추적 파일을 검사하지 않음)

## 6. 테스트 결과

- 신규 빌드/ unit test는 없다.
- 민감 원문, 진입 절차, 비밀번호, 커뮤니티 원문, 실차 사진은 문서에 포함하지 않았다.
- 공개 GitHub 코드 검색은 HTTP 401, DeepSeek의 MDPI/DOI 조회는 HTTP 403으로 직접 본문 확인이 제한됐다. 결과를 추정하지 않았다.
- ChatGPT 원문 확인 결과는 별도 증거로 기록했다. DeepSeek 직접 검증으로 표시하지 않는다.
- LGE 오픈소스 목록은 페이지 자체만 확인했고, 지정 모델명과 다운로드 링크는 표시되지 않았다.
- NHTSA TSB는 DeepSeek 조회에서 PDF 바이너리 응답이었으나, ChatGPT가 Page 3 부품번호를 별도 확인했다.
- ECN scoped search 결과: `HKMC_Navi_ECN.apk` 정확 문자열은 기존 산출물에서 미발견, `com.mnsoft.navi`는 기존 해외 US Navi APK 산출물에 존재, `ECN-LGE`는 `variant_kr.json`/`variant_eu.json` Platform 값에 존재.
- 분석 산출물 JSON 4개(`consolidated.json`, `final_metrics.json`, `large_member_scan.json`, `overflow_member_scan.json`)의 SHA-256이 변경 전과 동일함을 확인했다.
- 원본 Kernel Log 및 DropBox archive의 SHA-256은 이번 실행에서 직접 재검증하지 않았다. `NOT_REVERIFIED_IN_THIS_RUN`으로 구분한다.
- 미추적 연구 보고서 2개는 `git diff --check`와 별도로 줄 끝 공백·CRLF·탭을 직접 검사했고 위반 0건이었다.
- `ECN-LGE` Platform 값은 원본 `.npkg` payload에 리터럴로 존재하는 제조사 측 값이며, 도구 생성 분류나 수동 입력이 아님을 확인했다.
- `git status`는 신규/수정 문서만 표시하며 commit/push는 하지 않았다.

## 7. 확인된 사실

### 7.1 국내 실차 직접 증거 — 로컬 기존 산출물 재사용

| 식별자 | 기존 출처 | 검증 수준 | 분류 |
|---|---|---|---|
| `com.lge.ivi.engineermode/.SystemInfoActivity` | `system_app_crash@*.txt` 계열 Activity 실행 기록 | `CALL_SITE` | `EXACT_BUILD_MATCH` ( 국내 실차 로그, 해당 빌드 맥락) |
| `HNavigationEngineeringAdaptor::setEngineeringMode(std::string)` | `system_app_crash@*.txt.gz` 계열, 129건/14 멤버 | `LOG_REFERENCE` | `EXACT_BUILD_MATCH` for symbol reference; 구현 body는 `UNKNOWN` |
| `LGE/koecn/koecn`, `TCC893X_EVM`, `user/release-keys` | `SYSTEM_RECOVERY_LOG` property dump | `PROPERTY_DUMP` | `EXACT_BUILD_MATCH` for property value; 제품 코드 의미는 `UNVERIFIED` |
| `Linux 3.1.10-tcc`, `tcc893x`, ARMv7, 2 CPU, L2 512 KiB | Kernel Log | `LOG_REFERENCE` | `EXACT_BUILD_MATCH` for runtime log; exact SoC submodel `UNKNOWN` |
| `LGUInitDecrypt`, `LGUReleaseDecrypt`, `verify_upgradeimage` | `upgrade.log`, updater counts | `LOG_REFERENCE` | `SAME_OEM_PLATFORM`, 국내 updater package `UNKNOWN` |
| `wrs_ss_sbdev` | Kernel Log, 1건 | `LOG_REFERENCE` | `UNVERIFIED` 의미 |
| `/ivibackup`, `/ivilog`, `/safesystem`, `/saferecovery`, `/safesnapshot` | Kernel partition list / PM:FS 로그 | `LOG_REFERENCE` | `EXACT_BUILD_MATCH` for partition presence; 검증된 backup/restore는 아님 |

`HKMC_EngineerMode`와 `com.hkmc.system.app.swupdate`는 해외 EU/US 비교 자료에 등장하고, 국내 로그 범위에서는 미확인이다. 국내 updater 패키지명은 확인되지 않았으므로 `UNKNOWN`이다.

### 7.2 공개 GitHub 자료

| 자료 | 출처 | 공개 범위 | 분류 | 판단 |
|---|---|---|---|---|
| `cvetaevvitaliy/tcc893x` | GitHub repository search API | public, default `master`, description "Telechips tcc893x tcc892x Android 4.2.2 SDK, U-boot, Kernel", API `size` 3,076,607 KB, forks 6, stars 4 | `SAME_SOC_ONLY` + `RELATED_IMPLEMENTATION` | TCC893x 계열 BSP/kernel/U-Boot 자료 후보. LGE AVN 전용 기술 자료가 아니라서 `SAME_OEM_PLATFORM` 아님. clone/download 미수행 |
| `com.lge.ivi.engineermode` | GitHub code search API | HTTP 401 Unauthorized | `UNVERIFIED` | 인증 없이 동일 패키지 사용 사례 확인 불가. 추정하지 않음 |
| `TCC893X_EVM` repository name search | GitHub repository search API | total_count 0 | `UNVERIFIED` | 저장소명 기준 결과 없음. 코드/문서 내부 존재는 배제하지 않음 |
| `LGUInitDecrypt` repository name search | GitHub repository search API | total_count 0 | `UNVERIFIED` | 저장소명 기준 결과 없음 |
| `analysis/stg03-09-public/gen5-followup.html` | 로컬 기존 공개 페이지 보존본 | TCC893X SoC, leaked SDK, secret recovery trigger 언급 | `RELATED_IMPLEMENTATION` | 해외 Gen5 연구자 서술. 국내 빌드 적용성과 복구 성공은 입증하지 않음 |

### 7.3 식별자별 의미

- `koecn`: 국내 property dump의 product/device/name 값으로 확인되나, 정식 제품명·지역·OEM 의미는 로컬 자료만으로 `UNVERIFIED`다.
- `TCC893X_EVM`: property/model 문자열로 확인되나 EVM 보드 실사용 여부와 exact chip subset은 `UNKNOWN`이다.
- `Linux 3.1.10-tcc`: Kernel Log의 커널 버전 문자열로 확인되며 공개 TCC893x SDK 계열과 `SAME_SOC_ONLY` 관계 후보다.
- `HNavigationEngineeringAdaptor`: 국내 native 로그 심볼로 `EXACT_BUILD_MATCH`, 구현 소스/바이너리 body는 `BLOCKED_BY_MISSING_EVIDENCE`.
- `LGUInitDecrypt` / `verify_upgradeimage`: 국내 upgrade log 심볼로 `LOG_REFERENCE`, 실제 updater 패키지와 서명/복호화 구현은 `UNKNOWN`.
- `wrs_ss_sbdev`: 커널 로그 심볼이나 의미/역할 미확인.
- `ivibackup` / `ivilog`: 국내 partition mount/FS 로그로 존재 확인. 백업·복구 성공 증거는 아님.

### 7.4 연구 질문별 1차 판정

| 질문 | 1차 판정 | 근거 |
|---|---|---|
| Q1. 동일 LGE Engineering Mode 패키지 사용 사례 | `UNVERIFIED` | 국내 `CALL_SITE`는 확인, 공개 code search는 401로 미확인 |
| Q2. `koecn` 의미/범위 | `UNVERIFIED` | property 값만 확인, 제품 정의 문서 없음 |
| Q3. TCC893x 공개 BSP/Kernel/OEM 자료 | 부분 확인 | `cvetaevvitaliy/tcc893x` 존재, OEM 기술문서는 `UNVERIFIED` |
| Q4. 동일/유사 Engineering 구성요소 | `UNVERIFIED` | 국내 symbol 확인, 타차량 사례 미확인 |
| Q5. LGE OEM Framework/updater 계열 특정 | `UNVERIFIED` | 기존 로그 심볼만, framework body/updater package 없음 |
| Q6. 공개 연구의 시스템 바이너리 확보 | `RELATED_IMPLEMENTATION` | 해외 Gen5/SDK 언급은 있으나 국내 동일 빌드 아님 |
| Q7. 검증 가능한 백업/복구 사례 | `UNVERIFIED` | `/ivibackup` 파티션 존재만, restore 성공 없음 |
| Q8. 일반 APK와 Root 분리 경로 | 충분한 근거 | 타차량 Gen5 사례와 국내 installer 권한 미확인 근거로 별도 관리 타당 |

### 7.5 신규 학술 자료 — MDPI 2023 논문

| 항목 | 내용 | 출처/검증 수준 |
|---|---|---|
| 제목 | `Android-Based Audio Video Navigation System Forensics: A Case Study` | ChatGPT 원문 확인, DeepSeek HTTP 403 |
| 저널/출판일 | Applied Sciences, 2023, 13(10), 6176 / 2023-05-18 | ChatGPT 원문 확인, DOI `10.3390/app13106176` |
| URL | `https://www.mdpi.com/2076-3417/13/10/6176`, `https://doi.org/10.3390/app13106176` | ChatGPT 원문 확인 2026-11-29, DeepSeek 읽기 전용 조회 403 |
| Table 2 | K5 2015 / NIRO EV 2018, LG Electronics, `LAN5020KKJF` / `IA88431DELE`, Android 4.2.2, Linux 3.1.10, ext4, eMMC 32 GB | `PRIMARY_SOURCE_VERIFIED_BY_CHATGPT` |
| Section 3.3·4.1 | Engineering Mode 진입법 확보를 위해 리버스 엔지니어링 수행, 구체 과정은 논문에서 생략, 대상 AVN은 차량에서 분리 | `PRIMARY_SOURCE_VERIFIED_BY_CHATGPT` |
| 보고된 성공 | Android 4.2.2 기반 두 제품에서 숨겨진 ADB 메뉴, USB ADB Shell, Dirty COW 기반 Root, eMMC 이미지 확보 성공 | `RESEARCHER_REPORTED_SUCCESS` |
| 저장소 구조 | `/system`, `/data`, `/ivilog`, `/ivibackup`, `mmcblk0`, `mmcblk1` 명시 | `PRIMARY_SOURCE_VERIFIED_BY_CHATGPT` |
| Data Availability | 데이터가 본문에 포함된다고 명시. 별도 eMMC 이미지/OEM APK/Framework 저장소 안내는 확인되지 않음 | `PRIMARY_SOURCE_VERIFIED_BY_CHATGPT` |
| 검증 한계 | 독립 재현 없음, 국내 Stinger 적용성 미검증, Android 버전별 결과 일반화 금지 | `INDEPENDENT_REPRODUCTION_NOT_PERFORMED`, `STINGER_APPLICABILITY_UNVERIFIED` |
| PoC/실행 | 취약점 테스트, PoC 다운로드/빌드/실행 없음 | 본 범위 |

분류:

- K5 2015 / NIRO EV 2018 사례는 `SAME_OEM_PLATFORM_CANDIDATE`다. 동일 제조사, Android/Kernel major 버전, ext4/eMMC, 로그·백업 경로가 국내 Stinger와 겹친다.
- 논문의 ADB/Root 성공은 연구 대상 두 제품에 한정되며, 국내 `koecn`, `TCC893X_EVM`, exact kernel build, domestic Engineering APK, ADB policy, Dirty COW 상태를 확정하지 않는다.
- 이미지 확보와 복구 성공은 구분한다. 따라서 `EXACT_BUILD_MATCH`가 아니라 `SAME_OEM_PLATFORM_CANDIDATE + RELATED_IMPLEMENTATION`으로 분류한다.

### 7.6 공통 식별자 및 저장소 구조 비교

| 구조 | 논문 대상 | 국내 Stinger 기존 근거 | 일치 범위 | 판정 |
|---|---|---|---|---|
| `mmcblk0` | 내장 eMMC | 기존 Kernel Log의 partition/block 맥락과 부합하는지 기존 산출물로만 제한 확인 | 저장장치 구조 유사 | `SAME_OEM_PLATFORM` |
| `mmcblk1` | 외장 지도 SD | 국내 SD 카드 사용 baseline과 범위상 유사 | 물리 역할 유사, 동일 device node 확정 아님 | `UNVERIFIED` |
| `/system` | Android system partition | 국내 property dump 및 Android 4.2.2 baseline | 경로 수준 일치 | `SAME_OEM_PLATFORM` |
| `/data` | Android data partition | 국내 baseline/Android 구조 | 경로 수준 일치 | `GENERIC_ANDROID` |
| `/ivilog` | 로그 파티션 | 국내 Kernel Log/DropBox에서 `ivilog` 확인 | 경로/목적 유사 | `SAME_OEM_PLATFORM` |
| `/ivibackup` | 백업 파티션 | 국내 Kernel Log/DropBox에서 `ivibackup` 확인 | 경로 존재 일치, 복구 성공 아님 | `SAME_OEM_PLATFORM` |
| `/ivilog/dropbox/` | 로그 관리 구조 | 국내 DropBox 분석 산출물 존재 | 구조 유사 | `SAME_OEM_PLATFORM` |

판정 근거: 기존 국내 로그 재분석 없이 `docs/STG01_KR_VEHICLE_LOG_EVIDENCE_REPORT.md`와 `analysis/stg01_kr_vehicle_log_20261129/` 기존 산출물을 사용했다.

### 7.7 LG 오픈소스 및 부품번호 공개 자료

| 자료 | 출처 | 조회 결과 | 분류 |
|---|---|---|---|
| LGE Open Source Vehicle Component 목록 | `https://opensource.lge.com/product/list?ctgr=024&subCtgr=051` | 접근 가능, B2B > Vehicle Component 페이지. `LAN5020KKJF`, `IA88431DELE`, CK/K5 모델명은 표시되지 않음 | `UNVERIFIED` |
| LGE refs 29~31 | 논문 참고문헌 목록 | ChatGPT 확인 범위에는 포함되지 않음. 기존 전달에서 참고문헌 번호와 오픈소스 URL 일부만 제공 | `UNVERIFIED` |
| NHTSA TSB ELE264 | `https://static.nhtsa.gov/odi/tsbs/2022/MC-10224805-0001.pdf`, 2022-10 | DeepSeek 조회는 PDF 바이너리 응답, ChatGPT가 원문 텍스트 확인. Page 3 부품번호 5개가 기존 전달과 일치 | `PRIMARY_SOURCE_VERIFIED_BY_CHATGPT` |
| TSB 부품번호 | `96560-J5750FHV`, `96560-J5760FHV`, `96560-J5761FHV`, `96560-J5762FHV`, `96560-J5763FHV`, 개선품 `FF` 접미사 | 일부 2018~2020MY Stinger CK, 생산기간 2017-10-01~2019-05-31. 국내 장착 확정 아님 | `SAME_PRODUCT_FAMILY` |

### 7.7.1 ECN scoped search

| 식별자 | 로컬 결과 | 판정 |
|---|---|---|
| `HKMC_Navi_ECN.apk` | 기존 `docs/`·`analysis/` 텍스트 산출물에서 정확 문자열 미발견 | `NOT_FOUND_IN_SCOPED_SEARCH` |
| `com.mnsoft.navi` | 기존 해외 US Navi APK 산출물에 존재 (`STG03_06`, `STG03_07`, `STG03_15` 등) | `SAME_OEM_PLATFORM_CANDIDATE`, 국내 동일성 `UNKNOWN` |
| `ECN` 단독 토큰 | `koecn`은 기존 property dump에 존재. 단독 `ECN` 토큰은 의미 있는 신규 근거 없음 | 부분 문자열 오탐 구분 |
| `ECN-LGE` | `analysis/stg03-13/variant_kr.json`, `variant_eu.json`의 Platform 값에 존재 | 아래 7.7.2에서 출처 추적 |

### 7.7.2 `ECN-LGE` 출처 추적 — 최종 확인 결과

| 항목 | 확인 결과 |
|---|---|
| 산출물 | `analysis/stg03-13/variant_kr.json`, `variant_eu.json` |
| 생성 코드 | `analysis/stg03-13/decode_variant.py` (`main()` 74~75행) |
| 원본 입력 (국내) | `firmware/original/stinger_sd_original.img` (FAT32 오프셋 4,194,304), 내부 경로 `BIN/G40/oem_variant_resource.npkg`, `BIN/G45/oem_variant_resource.npkg` |
| 원본 입력 (유럽) | `firmware/reference/stg03-11-tucson-eu/Tucson_TLe_FL_EU/BIN/G40/oem_variant_resource.npkg` 및 `BIN/G45/oem_variant_resource.npkg` |
| 원본 데이터 필드명 | `CAR_LIST[<VehicleCode>]["Platform"]` |
| `ECN-LGE` 실제 문자열 여부 | `OEM_BINARY_STRING`. 원본 `.npkg` Base64 payload를 cp949 디코드한 텍스트에 리터럴 5회 존재 |
| 도구 자체 분류 여부 | 아님. 스크립트는 Base64 디코드·JSON 파싱·`json.dumps` 저장만 수행하며 값을 생성·매핑하지 않음 |
| 수동 입력 여부 | 아님. 사용자·도구가 값을 주입하는 코드 경로 없음 |
| 증거 분류 | `OEM_BINARY_STRING` |

데이터 전달 관계:

```
원본 .npkg (제조사 배포 컨테이너)
  -> decode_variant.py: Base64 런 연결 -> b64decode -> cp949 디코드 -> json.loads
  -> variant_kr.json / variant_eu.json 그대로 직렬화 (값 변형 없음)
```

해시·근거:

| 파일 | 크기 | SHA-256 |
|---|---|---|
| `BIN/G40/oem_variant_resource.npkg` (국내) | 474,444 | `0032a2465697245c6a27e64f33584a3cbb02c948088dcdad10251bbd7c17c839` |
| `BIN/G45/oem_variant_resource.npkg` (국내) | 474,444 | `0032a2465697245c6a27e64f33584a3cbb02c948088dcdad10251bbd7c17c839` (G40과 동일) |
| `BIN/G40/oem_variant_resource.npkg`, `BIN/G45/oem_variant_resource.npkg` (유럽) | 476,876 | `8c246a636a3cac807a8195456925d0154c80f598ab709f053282f9a3c43095ae` |
| 디코드된 JSON payload (공통) | 17,617 | `0d82975e09d06e6eef9163d16482dde9144a91bc80f94b977598506f39133821` |
| `variant_kr.json` / `variant_eu.json` | 18,448 | `73dbafb7ccc73c41a402005f3156c656c488c010d03cc254e900435690512036` (두 파일 바이트 동일) |

해석 시 주의:

- 국내·유럽 컨테이너는 SHA-256이 다르지만 **디코드된 JSON payload는 바이트 동일**하다. 즉 `variant_*.json` 2개가 동일한 것은 분석 오류가 아니라 원본 payload가 동일하기 때문이다.
- `variant_eu.json`을 "유럽 전용 별도 자료"로 해석하지 않는다. 유럽 컨테이너에서 추출했으나 내용은 국내 컨테이너와 같다.
- payload의 `Region` 필드는 22개 차종 전부 `AUS`이고, `MCOLS_VERSION`은 `MCOLS 2022-12-23T11_15_30+0900.xls`다. 이 파일은 지역별 목록이 아니라 차종별 플랫폼 매핑표다.

**중요 — `ECN-LGE`는 국내 Stinger의 Platform 값이 아니다.**

| VehicleCode | Platform | Manufacture |
|---|---|---|
| `CK` | `STD5-LGE` | Kmc |
| `CK19` | `STD5-LGE` | Kmc |
| `TLFL` (Tucson) | `STD5-MOBIS` | Hmc |
| `AEEV19`, `AEHEV18`, `AEPHEV19`, `PD`, `YB` | `ECN-LGE` | Hmc / Kmc |

22개 차종 분포: `STD5-LGE` 9건, `STD5-MOBIS` 8건, `ECN-LGE` 5건.

따라서 이전 보고서에서 `ECN-LGE`를 국내 Stinger 플랫폼 계보의 일치 근거로 사용한 서술은 **근거 오류**다. 국내 Stinger에 대응하는 값은 `STD5-LGE`이며, `ECN-LGE`는 Stinger가 아닌 5개 차종에만 배정된 값이다. `ECN-LGE` 일치는 국내 Stinger 플랫폼 동일성의 증거로 사용할 수 없다.

미확인: `STD5-LGE`·`STD5-MOBIS`·`ECN-LGE` 문자열의 정식 정의, 플랫폼 세대 명명 규칙, `ECN`·`STD5` 약어의 의미는 `UNKNOWN`이다.

GPL 공개 소스와 독점 OEM system APK/framework는 구분한다. 공개 Kernel/BSP가 존재하더라도 서명된 시스템 바이너리나 권한 정책을 제공하지 않는다.

### 7.8 신규 질문별 갱신 판정

| 질문 | 갱신 판정 | 근거 |
|---|---|---|
| Q1. K5/NIRO가 국내 Stinger와 동일 소프트웨어 계열인가 | `SAME_OEM_PLATFORM_CANDIDATE`, 동일 여부 `UNVERIFIED` | Android/Kernel/제조사/파티션 유사, exact build 차이 |
| Q2. LAN5020KKJF/IA88431DELE 공개 Kernel/BSP | `UNVERIFIED` | ChatGPT 확인 Table 2에 모델명 존재, LGE 목록 페이지에서는 미표시, 다운로드 미수행 |
| Q3. `com.lge.ivi.engineermode` / `koecn` / ECN 연결 | `UNVERIFIED`, ECN 계보 `UNKNOWN` | 논문 원문에 `HKMC_Navi_ECN.apk`, `com.mnsoft.navi` 확인. `koecn` 연결은 미확인 |
| Q4. 숨겨진 ADB 메뉴 후속 공개 연구 | `UNVERIFIED` | 논문 원문은 리버스 엔지니어링 과정 생략, 후속 검색 미확인 |
| Q5. 시스템 이미지/비민감 APK 공개 여부 | `UNVERIFIED` | Data Availability는 본문 포함 명시, 별도 저장소 안내 미확인 |
| Q6. /system 분석이 국내 Engineering/Framework에 도움 | 가능성 있음, `UNVERIFIED` | 동일 OEM 계열 가능성, 본체 미확보 |
| Q7. 국내 LGE 모델명/부품번호 공개 특정 | `UNVERIFIED` | TSB는 북미 부품, 국내 장착 미확정 |
| Q8. Mobis Gen5 대비 직접 비교 대상 | 부분 충족 | LGE AVN 사례로 더 직접이나 exact build 아님 |
| Q9. `ECN-LGE`가 국내 Stinger 플랫폼 근거인가 | **아니다. 근거 오류 정정** | 같은 원본에서 `CK`/`CK19`는 `STD5-LGE`(Kmc). `ECN-LGE`는 AEEV19·AEHEV18·AEPHEV19·PD·YB 5건에만 배정 |
| Q10. `ECN-LGE` 증거 수준 | `OEM_BINARY_STRING` | 원본 `.npkg` payload cp949 텍스트에 리터럴 5회. 도구 분류·수동 입력 아님 |

### 7.9 유럽 Tucson 비교 연구 재개 가치 평가

판정 전제: 5절 조건은 "`ECN-LGE`가 `OEM_SOURCE_METADATA` 또는 이에 준하는 직접 증거로 확인된 경우"다. 확인 결과 `ECN-LGE`는 `OEM_BINARY_STRING`으로 원본에 실재하지만, **국내 Stinger(`CK19`)의 Platform 값이 `STD5-LGE`이므로 `ECN-LGE` 일치를 매개로 한 Tucson 비교 전제가 성립하지 않는다.**

| 항목 | 확인 결과 | 판정 |
|---|---|---|
| 국내 Stinger vs 유럽 Tucson 플랫폼 관계 | 같은 payload에서 `CK19`=`STD5-LGE`(Kmc), `TLFL`=`STD5-MOBIS`(Hmc). 서로 다른 Platform 값 | `SAME_PRODUCT_FAMILY`(동일 매핑표), Platform 상이 |
| 기존 유럽 펌웨어 확보 범위 | `TLFL.EUR.SOP.V140.251023.STD_M` 확보, 23 GB, `BIN/G40·G45/oem_variant_resource.npkg` 포함. 최상위 ZIP은 암호화로 system/Recovery·시스템 앱 본체 미확보 | `PARTIAL` |
| 기존 Engineering APK 및 updater 확보 상태 | EU Tucson: `HKMC_EngineerMode`/`HKMC_SwUpdate` APK 본체 미확보. 국내: updater package `UNKNOWN` | `NOT_ACQUIRED` |
| LGE Framework 기존 증거 | 로그 심볼(`HNavigationEngineeringAdaptor`, `LGUInitDecrypt`, `verify_upgradeimage`)만. framework body 없음 | `UNVERIFIED` |
| `libExSL*.enc` 관계 | EU·US 파일별 해시 동일, 국내형 관계는 `SUPPORTED_HYPOTHESIS` | `UNVERIFIED` |
| `oem_std5_ecn_kmc.npkg` | 국내 34,626,948 B / EU 34,310,001 B, SHA-256 상이. 파일명에 `ecn` 포함 | `SAME_PRODUCT_FAMILY`, 내용 동일성 `UNKNOWN` |

재개 가치 결론:

- `ECN-LGE` 일치를 Tucson 비교의 근거로 쓰는 경로는 **폐기**한다. 이 전제는 원본 데이터와 모순된다.
- 대신 `STD5-LGE`(`CK19`) vs `STD5-MOBIS`(`TLFL`)라는 **다른 Platform 값**이 확인됐다. 이는 오히려 국내 Stinger와 Tucson이 플랫폼 라벨 수준에서 구분된다는 증거다.
- 따라서 유럽 Tucson 자료는 "동일 플랫폼 비교"가 아니라 "동일 세대 Gen5 내 이종 Platform 비교"로만 가치가 있다. 우선순위는 낮아진다.
- `oem_std5_ecn_kmc.npkg`가 국내·EU 양쪽에 존재하고 파일명에 `ecn`을 포함하므로, ECN 계열 콘텐츠 자체는 양 지역에 배포된다. 다만 이는 `variant` 매핑표의 `ECN-LGE` 라벨과 별개 축이며, 둘을 동일시하지 않는다.

최소 후속 작업 후보(승인 전 미수행):

1. `oem_std5_ecn_kmc.npkg` 국내·EU 헤더/레코드 비교 — 기존 `npkg_compare.json`에 이미 부분 산출물이 있어 재분석 없이 해석만 가능.
2. `STD5-LGE`·`STD5-MOBIS`·`ECN-LGE` 문자열의 정식 정의 확인 — 국내외 문서·정비 자료 기반. 실차 접근 불필요.
3. 유럽 Tucson `.ver` 매니페스트에서 `system`/`recovery`/앱 항목 유무 확인 — 기존 1,452개 인벤토리 범위에서 가능.

`ECN-LGE` 일치만으로 동일 OS, SoC, Framework, ADB 정책 또는 펌웨어 호환성을 확정하지 않는다. 실제 추가 바이너리 분석은 사용자 승인 전 수행하지 않았다.

## 8. 추론 및 가설

- 국내 Stinger의 LGE/Telechips 단서는 실차 로그에서 직접 확인된 값과 심볼이다. 신규 논문은 LG전자 Android 4.2.2 / Kernel 3.1.10 AVN에서 ADB·Root·저장소 이미지 확보 성공을 보고하므로, HKMC 기반 해외 Gen5보다 플랫폼 계보상 더 직접적인 비교 자료다.
- 그럼에도 K5 2015 / NIRO EV 2018은 국내 Stinger와 exact build가 아니다. 동일 제조사, OS/Kernel major, EXT4/eMMC, `/ivilog`/`/ivibackup` 경로 유사성만으로 동일 SoC, 동일 Engineering APK, 동일 ADB 정책, 동일 취약점 존재를 확정하지 않는다.
- `com.lge.ivi.engineermode`는 국내 우선 연구 대상으로 유지한다. `HKMC_EngineerMode`는 해외 비교 대상이며 국내 패키지명으로 승격하지 않는다.
- `cvetaevvitaliy/tcc893x`는 동일 SoC 계열 자료 후보이나 LGE IVI 전용 BSP가 아니다. 따라서 `SAME_SOC_ONLY` 이상으로 분류하지 않는다.
- `LGUInitDecrypt`, `verify_upgradeimage`, `wrs_ss_sbdev`는 updater/kernel 로그 심볼일 뿐 구현 body나 권한 정책을 입증하지 않는다.
- `/ivibackup` 파티션 존재와 논문의 저장장치 이미지 확보 보고는 별개다. 국내 검증 가능한 전체 시스템 backup/restore 성공은 여전히 미확보다.
- 일반 APK 실행과 Root 확보는 목표 단계가 다르다. 논문의 root 성공 보고는 국내 적용 근거가 아니며, 실차 ADB/Root NO_GO는 유지한다.
- `variant` 매핑표는 차종별 플랫폼 라벨을 담은 제조사 배포 데이터다. 국내 Stinger(`CK`/`CK19`)의 라벨은 `STD5-LGE`이고 `ECN-LGE`가 아니다. 따라서 `ECN-LGE` 문자열이 국내 실차 로그의 `koecn`·`com.lge.ivi.engineermode`와 연결된다는 이전 가설은 성립 근거를 잃었다. 두 값의 관계는 `UNKNOWN`으로 되돌린다.
- `variant` payload의 `Region`이 전 차종 `AUS`인 점은 이 표가 지역별 배포 목록이 아니라 차종 코드→플랫폼 매핑표임을 시사한다. 다만 표의 작성 주체·용도는 `UNKNOWN`이다.

## 9. 미검증 사항

- 다른 AVN에서 동일 `com.lge.ivi.engineermode` 패키지 사용 여부
- `koecn`의 정식 제품 정의, 지역, OEM 내부 의미. `STD5-LGE`·`ECN-LGE`와의 관계는 `UNKNOWN`
- `STD5-LGE`, `STD5-MOBIS`, `ECN-LGE` 문자열의 정식 정의, 세대 명명 규칙, 약어 의미
- ECN 계보 동일성: `UNKNOWN`
- TCC893x exact submodel, EVM 보드 사용 여부, LGE 전용 커널/BSP 존재
- `LAN5020KKJF`, `IA88431DELE`의 공식 Kernel/BSP 등록 여부와 자료 범위: `UNVERIFIED`
- LGE OEM framework class, updater package/activity, 서명/권한 정책
- `HNavigationEngineeringAdaptor`, `LGUInitDecrypt`, `verify_upgradeimage`, `wrs_ss_sbdev` 구현 body
- Figure 2, refs 29~31의 세부 원문 (Section 3.3, 4.1, Table 2, Data Availability는 ChatGPT 확인 완료)
- 논문 연구진이 확보한 시스템 이미지 또는 비민감 APK 목록 공개 여부
- 숨겨진 ADB 메뉴 관련 후속 공개 연구 존재 여부
- 국내 ADB 구현: `UNKNOWN`
- 국내 Dirty COW 패치 상태: `UNKNOWN`
- 국내 LGE 제품 모델명과 실제 장착 부품번호
- 시스템 바이너리 확보 사례와 합법적 입수 경로
- `/ivibackup` 기반 실제 복구 성공 및 boot-unrecoverable 대응. 백업/복구 검증 상태는 `PARTIAL`
- ADB/Root 가능성, USB 설정, 순정 설정 변경 권한. 국내 Root 적용성은 `UNVERIFIED/BLOCKED`
- 원본 Kernel Log 및 DropBox archive SHA-256: 이번 실행 `NOT_REVERIFIED_IN_THIS_RUN`
- `oem_std5_ecn_kmc.npkg` 국내·EU 내용 동일성: `UNKNOWN` (컨테이너 SHA-256 상이만 확인)

## 10. 위험 및 제약

- GitHub public search API, MDPI/DOI, LGE 목록, NHTSA PDF 조회는 읽기 전용이며 접근 제한·응답 형식 한계가 있다. 401/403과 PDF 바이너리 응답은 부재 증거가 아니다.
- `cvetaevvitaliy/tcc893x` 저장소는 약 3.0GB 규모로 보고됐다. clone/download는 승인 없이 수행하지 않는다.
- ChatGPT 원문 확인과 DeepSeek 직접 조회 제한을 구분한다. 논문/TSB 원문 검증은 `PRIMARY_SOURCE_VERIFIED_BY_CHATGPT`다.
- 논문 연구자의 ADB/Root 성공 보고는 해당 대상 차량에 한정되며 독립 재현 없음, 국내 Stinger 적용성은 `UNVERIFIED`다.
- 이미지 확보와 복구 성공을 구분한다. 백업/복구 검증은 `PARTIAL`이다.
- Dirty COW 취약점 테스트, PoC 다운로드/빌드/실행은 하지 않는다. 국내 패치 상태는 `UNKNOWN`이다.
- 동일 SoC, 동일 Android/Kernel 버전, 동일 OEM, 동일 마운트 경로만으로 동일 펌웨어·동일 권한 정책·동일 취약점을 판단하지 않는다.
- 동일한 `Platform` 라벨도 원본 필드 값일 뿐 동일 OS·SoC·Framework·ADB 정책·호환성의 증거가 아니다. 서로 다른 라벨(`STD5-LGE` vs `STD5-MOBIS`)이 오히려 차이의 단서다.
- `variant_kr.json`·`variant_eu.json`은 `.gitignore`의 `/analysis/` 규칙으로 Git 미추적이다. 이번에 확인한 값은 로컬 산출물이며 commit 대상이 아니다.
- GPL 공개 소스와 독점 OEM system APK/framework를 구분한다.
- 제조사 서버 접근/다운로드, 연구자 연락, 커뮤니티 원문 수집은 별도 승인 전 하지 않는다.
- 실차 ADB/Root NO_GO, M1 미달성, M2 NO_GO, M3 미착수를 유지한다.
- ROADMAP/milestone 변경, commit/push는 승인 전 하지 않는다.

## 11. 완료 조건 충족 여부

| 완료 조건 | 결과 |
|---|---|
| 기존 포팅 비교 보고서 최소 정정 및 종료 | 충족: 지정 정정 반영, `COMPLETED_WITH_LIMITATIONS` 표시 |
| LGE 플랫폼 관련 신규 증거 존재 여부 확인 | 충족: 공개 TCC893x SDK, MDPI 논문, LGE 목록, NHTSA TSB URL 확인 |
| 기존 연구와 중복되지 않는 자료 목록 작성 | 충족: 12.1 참조 |
| 국내 시스템 바이너리 확보 가능 경로 평가 | 충족: 12.3 참조, 미승인 실행 없음 |
| 추가 연구에 필요한 최소 자료와 승인 사항 정리 | 충족: 12.2~12.4 참조 |
| MDPI 논문 원문 검증 결과 반영 | 충족: ChatGPT 확인 2026-11-29, DeepSeek 직접 검증 아님 명시 |
| NHTSA TSB Page 3 부품번호 검증 결과 반영 | 충족: ChatGPT 확인, 국내 장착 미확정 유지 |
| ECN 관련 식별자 scoped search | 충족: 7.7.1 참조, 원본 로그 재분석 없음 |
| 분석 산출물과 원본 로그 해시 검증 구분 | 충족: JSON 4개 해시 확인, 원본 Kernel Log/DropBox는 `NOT_REVERIFIED_IN_THIS_RUN` |
| 미추적 문서 whitespace 검증 | 충족: 줄 끝 공백·CRLF·탭 직접 검사, 위반 0건 |
| `ECN-LGE` 출처 및 증거 수준 확인 | 충족: `OEM_BINARY_STRING`, 7.7.2 참조. 국내 Stinger 라벨은 `STD5-LGE`로 근거 오류 정정 |
| 유럽 Tucson 비교 연구 재개 가치 평가 | 충족: 7.9 참조. `ECN-LGE` 매개 전제 불성립, 우선순위 하향 |
| 신규 증거가 없다면 반복 분석 없이 종료 | 충족: 추가 clone/download 없이 종료 |
| ROADMAP/milestone 변경 보류 | 충족 |
| 실차 ADB/Root NO_GO 유지 | 충족 |
| M1 미달성, M2 NO_GO, M3 미착수 유지 | 충족 |

## 12. 다음 작업 제안 및 최종 결론

### 12.1 기존 연구와 중복되지 않는 자료 목록

| 자료 | 출처/상태 | 분류 | 연구 가치 |
|---|---|---|---|
| `cvetaevvitaliy/tcc893x` repository metadata | GitHub public, 미clone | `SAME_SOC_ONLY` | TCC893x BSP/kernel/U-Boot 계열 비교. 약 3.0GB, 별도 승인 필요 |
| MDPI 2023 논문 | ChatGPT 원문 확인 2026-11-29, DeepSeek 403 | `SAME_OEM_PLATFORM_CANDIDATE` | LGE AVN ADB/Root/eMMC 이미지 확보 사례. Figure 2, refs 29~31 미확인 |
| LGE Open Source Vehicle Component 목록 | 접근 가능, 모델 미표시 | `UNVERIFIED` | 공식 BSP/kernel 등록 여부 확인. 제조사 서버 작업은 별도 승인 |
| NHTSA TSB ELE264 | ChatGPT가 Page 3 원문 확인 | `SAME_PRODUCT_FAMILY` | 북미 Stinger 부품번호 5건 단서. 국내 장착 확정 아님 |
| ECN 계열 공개 자료 (`HKMC_Navi_ECN.apk`, `com.mnsoft.navi`) | 논문 원문 확인 + 로컬 scoped search | `UNKNOWN` | `com.mnsoft.navi`는 기존 US Navi APK 산출물에 존재. ECN 계보 동일성 미확정 |
| `variant` 플랫폼 매핑표 (`oem_variant_resource.npkg`) | 국내 SD + EU Tucson 확보, 읽기 전용 디코드 완료 | `OEM_BINARY_STRING` | 22개 차종 Platform 라벨. `CK19`=`STD5-LGE`, `TLFL`=`STD5-MOBIS`, `ECN-LGE`는 5건 |
| 동일 `com.lge.ivi.engineermode` 사용 타차량 사례 | code search 401 | `UNVERIFIED` | 필요 시 인증된 검색 또는 사용자 제공 자료 필요 |
| 국내 `com.lge.ivi.engineermode` APK/ODEX/resource | 미확보 | `BLOCKED_BY_MISSING_EVIDENCE` | 국내 우선 대상 구현 확인 |
| 국내 updater package APK/ODEX/resource | package `UNKNOWN` | `BLOCKED_BY_MISSING_EVIDENCE` | `LGUInitDecrypt`/`verify_upgradeimage` 구현 확인 |
| verified full backup/restore proof | 미확보 | `UNVERIFIED` | `/ivibackup` 실제 복구 능력 확인 |

### 12.2 비교 연구 우선순위 (2026-11-29 승인)

| 순위 | 대상 |
|---|---|
| P0 | 국내 Stinger 동일 빌드, K5 JF PE `STD5-LGE`, 국내 Engineering APK/ODEX 및 LGE Framework, LG전자 공식 공개 소스 확보 후보 |
| P1 | 기타 `STD5-LGE` VehicleCode 대응 차량, 국내 LGE AVN 포렌식 논문 사례, 해외 Stinger Root 성공 사례, Veloster N 및 i30 PD APK 설치 구현 |

유럽 Tucson은 동일 플랫폼 비교 대상이 아닌 **차이점 비교 대상**으로만 유지하고 추가 분석은 보류한다. 논문에 등장하는 K5 및 니로 EV의 정확한 Platform 라벨은 `UNKNOWN`을 유지한다.

### 12.3 국내 시스템 바이너리 확보 가능 경로 평가

| 경로 | 판정 | 승인 사항 |
|---|---|---|
| domestic 동일 빌드 APK/ODEX/framework 제공 | 최우선, 가장 낮은 위험 | 사용자 제공 또는 명시 승인된 안전한 전달 경로 |
| MDPI 논문 원문/보충자료 열람 | 확보됨(ChatGPT 원문 확인) | Figure 2, refs 29~31 등 잔여 항목은 사용자 제공 또는 명시 승인된 읽기 전용 경로 필요 |
| LAN5020KKJF 관련 공식 공개 소스 | 보류 | LGE 공식 오픈소스 metadata 조사 승인 필요. 지원 종료 모델일 가능성 |
| IA88431DELE 관련 공식 공개 소스 | 보류 | 동일. 다운로드는 별도 승인 |
| ECN 계열 관련 공개 자료 | 보류 | `HKMC_Navi_ECN.apk`, `com.mnsoft.navi` 계보 확인. 공개 자료 존재 여부 `UNVERIFIED` |
| `STD5-LGE` / `STD5-MOBIS` / `ECN-LGE` 정의 확인 | 보류 | 국내외 문서·정비 자료 기반. 실차 접근 불필요. 신규 다운로드 금지 유지 |
| `oem_std5_ecn_kmc.npkg` 국내·EU 비교 해석 | 보류 | 기존 `npkg_compare.json` 범위에서 해석만 수행. 추가 추출은 승인 필요 |
| 국내 Stinger 실제 AVN 제조사 모델/부품번호 | 사용자 제공 필요 | 차량 문서·정비 기록 기반. 실차 접근 없이 확인 가능한 범위만 |
| 국내 same-build `com.lge.ivi.engineermode` APK/ODEX | 미확보 | 사용자 제공이 유일한 저위험 경로 |
| 국내 LGE Framework | 미확보 | 동일 |
| 논문 연구자 후속 연구 및 공개 기술 자료 | 보류 | 연구자 연락은 별도 승인 전 금지 |
| 공개 TCC893x SDK clone/download | 보류 | 자료명/출처/약 3.0GB/검증 가치 제시 후 별도 승인. 실행 전 hash·용량·격리 경로 검증 |
| LGE 공식 오픈소스 다운로드 | 보류 | 제조사 서버 접근과 파일 다운로드는 별도 승인 |
| 커뮤니티 원문/첨부 | 보류 | 외부 연락·원문 수집 금지 유지, 민감 자료 전송 금지 |
| 실차 Recovery/ADB extraction | NO_GO | 실차 NO_GO 유지, 복구 검증 전 불가 |

### 12.4 최소 자료와 승인 사항

1. 국내 `com.lge.ivi.engineermode` APK/ODEX/resource, same-build 확인용 build fingerprint
2. 국내 updater package명과 APK/ODEX/resource, `upgrade.log` 대조용 build hash
3. `framework`/`framework-ext` JAR/ODEX, `packages.xml`, `build.prop`, `default.prop`
4. `adbd`, `init*.rc`, USB gadget/config, `install-recovery.sh`, fstab, partition map
5. `HNavigationEngineeringAdaptor`, `LGUInitDecrypt`, `LGUReleaseDecrypt`, `verify_upgradeimage`, `wrs_ss_sbdev` 대응 library/binary
6. `/ivibackup`, `/ivilog`, `/safesystem`, `/saferecovery` 실제 백업·복구 절차와 성공 증거
7. 승인: 논문 잔여 항목(Figure 2, refs 29~31) 열람, LGE 공식 오픈소스 metadata 조사, clone/download 1GB 이상, 제조사 서버 접근, 외부 자료 실행, 연구자 연락, 실차 접근은 각각 별도 명시 승인

### 12.5 현재 연구 상태

| 항목 | 상태 |
|---|---|
| STG01 LGE 플랫폼 계보 연구 | `APPROVED / COMPLETED_WITH_LIMITATIONS` |
| 국내 Stinger OEM Platform metadata | `STD5-LGE` |
| K5 JF PE | 최우선 동일 플랫폼 비교 후보 (`STD5-LGE`) |
| K5/NIRO LGE AVN | `SAME_OEM_PLATFORM_CANDIDATE` |
| LGE 공식 Kernel/BSP 등록 여부 | `UNVERIFIED` |
| `ECN-LGE` 증거 등급 | `OEM_BINARY_STRING` |
| `ECN-LGE` = 국내 Stinger 근거 | `INVALIDATED` (가설 철회) |
| ECN-LGE와 koecn 관계 | `UNKNOWN` |
| 유럽 Tucson(`TLFL`) Platform 라벨 | `STD5-MOBIS` |
| 유럽 Tucson 비교 | 차이점 비교 대상만 유지, 추가 분석 보류 |
| 논문 K5·니로 EV Platform 라벨 | `UNKNOWN` |
| 국내 Engineering APK/ODEX | `NOT_ACQUIRED` |
| 국내 OEM Framework | `NOT_ACQUIRED` |
| 국내 ADB 구현 | `UNKNOWN` |
| 국내 Dirty COW 패치 상태 | `UNKNOWN` |
| 국내 Root 적용성 | `UNVERIFIED/BLOCKED` |
| 백업 및 복구 검증 | `PARTIAL` |
| 기존 로컬 분석 | `PAUSED` |
| 외부 자료 | `WAITING_FOR_EVIDENCE` |
| NUDL | `CLOSED_WITH_LIMITATIONS` |
| 실차 ADB/Root | `NO_GO` |
| M1 / M2 / M3 | 미달성 / NO_GO / 미착수 |

### 12.6 최종 결론

- 가장 유력한 비교 플랫폼은 LG전자 Android 4.2.2 / Linux 3.1.10 기반 K5 2015 (`LAN5020KKJF`)와 NIRO EV 2018 (`IA88431DELE`)다. 이는 HKMC Gen5보다 플랫폼 계보상 더 직접적인 비교 대상이다.
- 국내 LGE AVN과의 실제 공통점은 제조사 계열, Android/Kernel major 버전, ext4/eMMC 구조, `/system`·`/data`·`/ivilog`·`/ivibackup`·`mmcblk0`·`mmcblk1` 경로/구조 유사성이다.
- 동일 구현 여부를 판단하기 부족한 증거: exact build, `koecn` 의미, `com.lge.ivi.engineermode` 공통 사용, `HKMC_Navi_ECN.apk` 실체, ECN 계보, 국내 updater package, ADB menu/policy, Dirty COW patch 상태, 공식 Kernel/BSP 범위, 시스템 이미지/APK 공개 여부.
- MDPI 원문과 TSB Page 3은 ChatGPT가 별도 확인한 `PRIMARY_SOURCE_VERIFIED_BY_CHATGPT` 증거다. DeepSeek는 HTTP 403 및 PDF 바이너리 응답으로 직접 검증하지 않았다.
- **정정: `ECN-LGE`는 국내 Stinger의 Platform 값이 아니다.** 원본 `oem_variant_resource.npkg` payload에서 `CK`/`CK19`는 `STD5-LGE`(Kmc)이고, `ECN-LGE`는 AEEV19·AEHEV18·AEPHEV19·PD·YB 5개 차종에만 배정된다. 따라서 `ECN-LGE` 일치를 국내 Stinger 플랫폼 계보 근거로 쓰던 서술은 철회한다.
- `ECN-LGE`의 증거 등급은 `OEM_BINARY_STRING`이다. 원본 payload에 리터럴로 존재하며 도구 생성 분류나 수동 입력이 아니다. 다만 문자열 실재와 플랫폼 동일성은 별개다.
- 유럽 Tucson(`TLFL`)은 같은 payload에서 `STD5-MOBIS`다. 국내 Stinger와 라벨이 다르므로 유럽 Tucson 비교는 "동일 플랫폼 비교"가 아니라 "동일 세대 내 이종 Platform 비교"로만 유효하다. 우선순위는 하향한다.
- `variant_kr.json`과 `variant_eu.json`은 SHA-256이 동일하다. 국내·EU 컨테이너는 다르지만 디코드된 payload가 바이트 동일하기 때문이며, 분석 오류가 아니다.
- 공식 공개 소스 확보 후보: LAN5020KKJF, IA88431DELE, ECN 계열 공개 자료, 국내 실제 AVN 제조사 모델/부품번호, 국내 same-build `com.lge.ivi.engineermode` APK/ODEX, 국내 LGE Framework, 논문 연구자 후속 연구. 다운로드/clone/연락은 별도 승인 대상이다.
- Engineering APK 및 Framework 확보 경로는 국내 same-build 제공이 최우선이고, 공개 Kernel/BSP는 boot/OS 계열 비교용이며 서명된 OEM APK/framework를 대체하지 않는다.
- 기존 결론의 변경: 비교 우선순위가 HKMC Gen5에서 LGE Android 4.2.2 AVN 논문 사례로 이동했다. 그러나 국내 동일성, ADB/Root 가능성, 복구 성공은 변경되지 않고 `UNVERIFIED`, `UNKNOWN`, `PARTIAL` 또는 `BLOCKED_BY_MISSING_EVIDENCE`다.
- 일반 APK 실행과 Root 확보는 별도 경로로 유지한다. 국내 적용성은 `UNVERIFIED`이고 실차 ADB/Root는 `NO_GO`다.
- 이번 작업은 신규 작업 ID, clone/download, 실차 접근, 도구 개발, 취약점 PoC 실행, commit/push 없이 문서 범위에서 종료한다. 최종 판정: `APPROVED / COMPLETED_WITH_LIMITATIONS` (2026-11-29). 승인 후 추가 로컬 분석은 수행하지 않는다.



## 공개 자료 보완 — Ceed CD Framework 및 모델 비교 (2026-12-04 승인)

기존에는 [같은 논문](https://doi.org/10.1007/s11416-022-00430-5)을 보안 관점에서 인용했다. Gianpiero Costantino·Ilaria Matteucci, 2022-05-25 공개, §3.1.3·§4.1·§4.2.1의 추가 근거는 유럽 Ceed **CD**, `CD.EUR.SOP.003.30.180703.STD_M`, Android 4.2.2 Gen5 iAVN에 한정된다. 기존 Ceed JD 판매 자료와 다른 대상이다. 연구진은 `com.lge.ivi.jar`에 `ConfigurationManager`와 `CarInfoManager`가 있음을 보고하고, 비시스템 앱이 OEM 인터페이스에 접근할 수 있다고 설명했다. 연구진이 작성한 Android 앱의 실행 및 그 접근에 Root 권한이 없었다고 보고했다. 기본 상태에서 제3자 앱 설치가 허용된다는 뜻은 아니며 설치 가능성과 버전별 정책은 별개다. 개별 API 권한·서명 요건과 국내 Stinger 동일 구현은 `UNVERIFIED`다.

`CEED_NON_ROOT_APP_EXECUTION: SUCCESS_REPORTED`; `K3_GT_NON_ROOT_APP_EXECUTION: UNKNOWN`; `STINGER_NON_ROOT_APP_EXECUTION: UNVERIFIED`; `STINGER_ROOT_REQUIRED_FOR_NATIVE_APP: UNKNOWN`. Root 필요 여부를 독립 질문으로 유지하고, 비Root 앱 실행과 Root 연구를 향후 분리하는 것은 **설계 후보**다. 공식 M1~M3·STG 완료 조건은 바뀌지 않는다.

공개 [ANRCETI 제품 목록](https://ro.anrceti.md/files/doc/lista_produselor_oc/Lista%20Web_01.05.2025.pdf#page=102)의 LG `IA88613QLNG` 등과 [Sportage QL 수리 사례](https://oematic.pl/blog/naprawa-nawigacji-kia-sportage-ia88613qlng-usb/)의 동일 모델·부품번호는 `COMPARISON_ONLY`: 국내 QL PE의 `STD5-LGE`나 Stinger 동일성을 확정하지 않는다. 해당 사례의 USB 회로 수리는 부팅 불능 복구 증거가 아니다. [ANRCETI UM 모델 목록](https://ro.anrceti.md/files/doc/lista_produselor_oc/Lista%20Web_01.05.2025.pdf#page=136)의 `IAH8434UMNG` 등도 Sorento UM 비교 후보이며 국내 장착·플랫폼은 미검증이다. Carnival KA4 후석 RSE QuickBoot 자료는 대상 장치가 달라 국내 Stinger AVN 근거에서 제외한다.
