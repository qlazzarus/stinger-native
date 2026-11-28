# STG03-12 통합 연구 결과 — 사용자·ChatGPT 리뷰 대기

## 1. 작업 ID
STG03-12A~D, 2026-11-28. STG00~02 및 STG03-01~11 완료 승인, 12 착수 승인. STG04는 예비 평가 자료 작성만 허용, 본 작업은 미착수. STG05 이후 미착수, Milestone 1 미달성.

## 2. 목적
국내 순정 AVN의 안전한 Root 및 네이티브 앱 연구에 필요한 기존 증거와 제한을 통합하고, 새 근거가 필요한 항목을 백로그로 옮겨 STG04 오프라인 예비 평가와 작업 범위를 제안한다. 다운로드·실차 작업은 범위 밖이다.

## 3. 수행한 작업
기존 STG03-01~11 보고서·manifest·ANALYSIS_HOST 보관 상태를 재사용해 지역별 결과를 비교했다. US·EU의 기존 파일별 해시와 국내 원본 목록을 대조한 승인된 결과를 통합하고 재분석은 하지 않았다. Mac·ANALYSIS_HOST의 자료 존재, manifest 해시 및 여유 공간을 조회했다. 국내 적용 예비 평가, 작업 명세 초안, 연구 백로그 및 연구자 문의 초안을 작성했다. 공식 Auto Q 및 버전 안내를 참고했으나 문의·예약·게시하지 않았다.

## 4. 변경 파일
[통합 보고서](STG03_FINAL_REPORT.md), [연구 백로그](STG03_RESEARCH_BACKLOG.md), [STG04 예비 평가](STG04_PRELIMINARY_ASSESSMENT.md), [연구자 문의 초안](STG03_10_RESEARCHER_DRAFT.md), [호환성 기록](UPSTREAM_COMPATIBILITY.md), [STG03 명세](tasks/STG03.md), [STG04 명세 초안](tasks/STG04.md), [결정 기록](DECISIONS.md), [로드맵](../ROADMAP.md).

## 5. 명령과 도구
기존 보고서·manifest `rg`/Python 읽기, `ls`, `du`, `df`, `shasum`, ANALYSIS_HOST SSH의 `ls`, `df`, `sha256sum`(manifest만), 공개 공식 웹 문서 조회. 전수 재해시나 바이너리 구조 반복 분석은 하지 않았다. 도구 설치·다운로드·파일 삭제·외부 전송은 하지 않았다. 기존 공식 Updater 다운로드는 이전 단계에 수행됐다.

## 6. 검증 결과 및 보존 상태
기존 US manifest SHA-256 `09892e457716e8d6bd59e692ac28c61bf3484ddf43631036d4f1dc4660f7188f`, EU manifest `b73001b95307935af04ca6b0ad7ebfd91e02ca9fa5e5076e71bed8cf45e15098`; 이번 Mac·ANALYSIS_HOST 각각 일치. 이는 **manifest 파일 확인**이며 이번에 펌웨어 전체를 재검증했다는 뜻은 아니다. 11 단계에서 US·EU의 ANALYSIS_HOST 전수 상대경로·크기·해시 비교는 각각 누락·추가·불일치 0이었고 이후 변경 여부는 이번에 전수 확인하지 않았다.

| 자료 | Mac 현 상태 | ANALYSIS_HOST 대응·기존 검증 |
|---|---|---|
| 국내 SD RAW | `firmware/original/stinger_sd_original.img`, 31,104,958,464 bytes, 권한 400 | `LOCAL_ARTIFACT_DIR/original/stinger_sd_original.img`, 같은 크기·400; 이전 두 사본 기준 SHA-256 `d60f6847ac0af52d7c473ab004d153d5ded69d974acaea888df03cc50a9a232b`. 이번 전수 재해시는 하지 않음. |
| 국내 추출본 | 이전 사용자 승인에 따라 Mac 사본 삭제 | `LOCAL_ARTIFACT_DIR/working/sd_files/`, 458파일·67디렉터리·12,631,547,361 bytes, 이전 전체 manifest 검증 성공. |
| 미국 Stinger | `LOCAL_BACKUP_DIR/2019_21_Stinger_USA/`는 사용자가 이전에 직접 삭제해 현재 없음 | `LOCAL_ARTIFACT_DIR/reference/usa-stinger-2019-21-ck19-usa-sop-v140-250506-std-h/`, 2,206파일·68디렉터리·24,768,167,815 bytes, 11에서 재검증 성공. |
| 유럽 Tucson | `firmware/reference/stg03-11-tucson-eu/Tucson_TLe_FL_EU/`, 논리 합계 25,196,986,345 bytes, `du -sh` 약 24 GiB | `LOCAL_ARTIFACT_DIR/reference/eu-tucson-tle-fl-tlfl-eur-sop-v140-251023-std-m/`, 1,452파일·174디렉터리·同합계, 11에서 전수 검증 성공. |

Mac 가용 약 38 GiB, ANALYSIS_HOST 약 321 GiB(조회 시점). **정리 후보:** EU Mac 다운로드 디렉터리만 이전에 검증된 ANALYSIS_HOST 사본을 전제로 약 24 GiB 물리 사용량 감소 가능성이 있다. 실제 APFS 가용 증가량 및 검증 이후 변경은 UNKNOWN. 삭제하지 않았으며 실제 삭제 전 사용자 승인과 필요 시 ANALYSIS_HOST 및 Mac 전수 재검증이 필요하다. RAW 두 사본은 제외한다. US Mac 사본은 이미 없어 추가 확보량 0. `Updater` 임시 파일 삭제 기능 미사용. 새 네트워크 공유 구축 보류.

## 7. 확인된 사실 — 지역별 비교

| 항목 | 국내 Stinger | 미국 Stinger | 유럽 Tucson TLe FL |
|---|---|---|---|
| 모델·SW | 사용자 Baseline `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`; SD와 실차 내부 일치 여부 미검증 | 2019–21 Stinger Gen5, `CK19.USA.SOP.V140.250506.STD_H`; `CKBS.S5AMC.US`는 공식 목록 참고, 다운로드 독립 모델 검증 UNKNOWN | Gen5, `TLFL.EUR.SOP.V140.251023.STD_M`; `TLCS.S5AMN.EU`는 공식 목록 참고. 2022 연구 V126과 다름 |
| 외부 업데이트 | 독립 `upgrade.lgk`; 처리 형식 UNKNOWN | `update_package.zip` 254,145,495 bytes, SHA-256 `b8779515ab2d9c978b2ced56054f8ac0f24f0b101ed255bd95e42060edb48180` | `update_package.zip` 220,392,886 bytes, SHA-256 `d03a53059264ff849b49d9383bd053b8a80304e5eaeacdcf46d1acb418962c08` |
| 내부 ZIP | 국내 LGK 내부 UNKNOWN | 외부에 `update.zip`·`otacerts.zip`, 암호화·stored·12-byte overhead, ZipCrypto에 부합; 평문 미확보 | 같은 외부 항목명·형식 정황; 평문 미확보. 내부 파일과 제조사 서명 UNKNOWN |
| ENC 공통성 | `libExSLAndroidJNI.enc` 및 `libExSLNavi.enc` 각 G40/G45 복제 | 대응 2종 각 G40/G45 복제 | 대응 2종의 전체 SHA-256은 US와 각각 동일; G40/G45 복제 |
| APK·Native | `HKMC_Navi_LCN.apk`는 0 bytes라 실제 APK 아님. 국내 Native 코드 미확보 | `HKMC_Navi_GEN5_MOBIS_ExSL.apk` 939,572 bytes, package `com.mnsoft.navi`, ARM ELF `libUSBEncdecjni.so`; `HKMC_Navi.apk`는 13-byte 비 APK | 독립 `HKMC_Navi.apk` 0 bytes; 시스템 APK 본체 미확보 |
| userdata/cache | 국내 LGK 내부 미확인 | 패키지에 포함된 userdata/cache EXT4 분석. 시스템 앱 2종 등록, system/Recovery 본체와 구분 | 패키지에 포함된 userdata/cache EXT4 분석. 같은 두 앱 등록, 216 디렉터리·392 항목에서 대상 앱·DEX/ODEX 본체 미발견 |
| Android·Recovery | 내장 system/Recovery 및 eMMC 백업 UNKNOWN | Android 앱·userdata 구조 일부 확인, system·Recovery 미확보 | 사용자 데이터 구조 일부 확인, system·Recovery 미확보 |
| gen5fw | `upgrade.lgk` 직접 지원 근거 없음 | **PARTIALLY_COMPATIBLE: 외부 ZIP 및 내부 2개 이름만**. 실제 복호화·6개 `encrypt_*` 입력·서명 UNKNOWN | 외부 이름·stored 암호화 구조 정황은 유사; 실제 입력·복호화·서명 UNKNOWN. US 판정을 EU 실동작 검증으로 확장하지 않음 |

국내·미국 ENC에서 확인한 공통 32-byte prefix는 `31ebc4a5e3a721f9bbef2ac428c29dd664d936b43bbb7be15165bed1ac4c124a`. EU ENC 두 종류는 미국 대응 파일과 전체 해시가 동일하므로 같은 prefix다. 이는 알고리즘·키·국내 호출이나 LGK 관계를 입증하지 않는다.

| ENC 종류 | KR SHA-256 / bytes | US·EU SHA-256 / bytes |
|---|---|---|
| `libExSLAndroidJNI.enc` | `3b383aa8605b471350fa694aa5cd5fde7f093d2288db6e419ab8a08b86c5fce7` / 485,024 | `f784ba814af334e4e5705c168257100afd16f130d3439636984400df2b95b9cd` / 485,024 |
| `libExSLNavi.enc` | `8abdd84554fc5149c59d7a408cad66bac8b304c4ea844e668776b4a8b1af9b0f` / 48,783,584 | `293165b6b03f6d89b4333021089a08b700994c7034a9724ab18ee2b1acd08da4` / 48,849,232 |

US APK SHA-256 `0b99fc50219e7b1a97c972bd03f37ccc4d58a2f3e2a2adb9521c7967589a8a4f`; `libUSBEncdecjni.so` SHA-256 `2e2af9baa9c6f373b40adec0e4923dde0ed8f1d316bdd73dc6ad23499c6de659`. DEX→JNI→Native 정적 연결은 mode 1의 ENC→SO 및 AES-CBC 키 설정 256-bit 인자, 별도 SHA-256·RSA 검증 호출을 보여 준다. 실제 복호화·서명 검증·제조사 OTA 인증 성공은 아니다. mode 4는 다른 기본 경로·ioctl 분기이며 장치 의미 UNKNOWN. Ghidra 자동 `void` 추론은 호출자 반환 레지스터와 달라 원본 시그니처로 확정하지 않는다. ANALYSIS_HOST Ghidra headless에서 함수 7개 의사코드 생성 성공; 자세한 근거는 [10 보고서](STG03_10_REPORT.md).

US·EU 동일 상대경로 파일 176개 중 SHA-256 동일 174개, EU·KR 동일 상대경로 35개 중 해시 동일 17개. 이 수는 당시 각 인벤토리의 대소문자 구분 경로 기준이다. userdata는 다운로드된 비교 펌웨어 내부 이미지이며 실차 데이터가 아니다. 두 해외 이미지의 `packages.xml`에는 `HKMC_SwUpdate` 및 `HKMC_EngineerMode` 경로가 등록돼 있으나 APK 본체를 얻지 못했다. 국내 system·Recovery·업데이트/Engineering 앱·국내 Navi APK 본체는 확보되지 않았다.

## 8. 추론 및 가설
국내 ENC와 US APK의 처리 경로는 파일명·prefix를 통해 관련성이 있을 수 있어 **SUPPORTED_HYPOTHESIS** 유지; US/EU 파일의 해시 동일성은 국내형 실제 코드의 동일성 증거가 아니다. 공개 Tucson 연구의 V126은 해당 연구에서 앱·system을 직접 설명하므로 새 출처가 확인되면 가치가 높다. 기존 Stinger 성공 사례의 정확한 중동 SW는 UNKNOWN이며 성공 사례를 국내차 Root 확률로 환산하지 않는다.

## 9. 미검증 사항 및 재개 조건
[연구 백로그](STG03_RESEARCH_BACKLOG.md)는 LGK·국내 ENC·해외 ZIP·system/Recovery·업데이트/Engineering/국내 Navi APK·mode 4·snapshot·ADB/Root 각각의 근거, 막힌 이유, 필요한 자료, 재개 조건 및 Root/HUD 관련성을 기록한다. 새로운 직접 근거 전 추가 최신 해외 다운로드와 동일 ENC/ZIP/LGK 엔트로피·magic/snapshot 반복 분석은 보류한다. 공개 V126 키 상태는 US에서 한 번 재현 실패했으며 추가 암호 추측을 하지 않는다.

## 10. 위험 및 제약
실차 접근·USB/ADB 연결·설정 변경, 펌웨어 실행·설치·재패키징, 추가 다운로드, 사용자 승인 없는 삭제, 연구자 연락은 하지 않았다. 원본 SD RAW는 eMMC 내장 파티션의 전체 백업·복구 가능성을 증명하지 않는다. 공식 서비스 이용의 비용·진단/업데이트 동작은 대상별로 확인 필요하다. ANALYSIS_HOST 기존 AI 서비스는 변경하지 않았다.

## 11. 완료 조건
STG03 조사 결과, 세 지역 비교, 백로그, 영문 문의 초안, STG04 예비 평가·검증 기준과 Mac 정리 후보를 작성했다. STG03-12 **작업 결과 리뷰 대기**이며 사용자와 ChatGPT의 완료 승인 전 STG03 전체 완료로 표시하지 않는다. STG04 본 작업은 미착수, STG05 이후 미착수. Milestone 1은 기존 기준 충족 전 미달성이다. 기존 문서에서 Milestone 1의 완전한 수용 기준 자체는 확인되지 않아 새 기준을 임의로 확정하지 않는다.

## 12. 다음 작업 제안
[STG04 예비 평가](STG04_PRELIMINARY_ASSESSMENT.md)와 [작업 초안](tasks/STG04.md)의 오프라인 증거 매핑·공식 진단/복구 정보 검토를 리뷰한다. [문의 초안](STG03_10_RESEARCHER_DRAFT.md)의 게시 여부와 EU Mac 사본 삭제 여부는 각각 사용자 판단을 기다린다. 국내 실제 ADB·Root 또는 실차 안전성을 확정하지 않는다.
