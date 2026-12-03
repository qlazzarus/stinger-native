# STG02 STD5-LGE 공식 OSS 조사 자료 등록 및 신규 증거 평가

신규 작업 ID 없음. 기존 STG01/STG02 보완 범위. 2026-11-29. 상태: `COMPLETED_WITH_LIMITATIONS` 승인 요청.

이 보고서는 Codex가 조사해 사용자가 전달한 ZIP을 기존 `references/std5-lge/` 체계에 등록하고, 제공 자료 내부 일관성과 기존 연구와의 차이를 평가한 것이다. 외부 웹 재조회, 다운로드, 문의, 실차 작업, 기존 승인 문서 수정은 하지 않았다. SHA-256은 전달 무결성 확인용이며 제조사 진본 인증이 아니다.

## 1. 조사 목적 및 제공 자료

목적은 LG전자·기아 공식 OSS 배포 경로 조사 결과를 등록하고, 제품 식별 후보와 실제 소스 패키지 후보를 구분해 연구 가치를 평가하는 것이다.

제공 자료: `STD5-LGE_OSS_RESEARCH_DeepSeek.zip`. Codex 보고 기준 크기 10,445 bytes, SHA-256 `f874ee2a322f234ebc3a06971597e4c35bc6e8a962eaf702f3e13a962c61ce2b`.

## 2. ZIP 무결성 검증

| 항목 | 결과 |
|---|---|
| 실제 크기 | 10,445 bytes |
| 실제 SHA-256 | `f874ee2a322f234ebc3a06971597e4c35bc6e8a962eaf702f3e13a962c61ce2b` |
| Codex 보고 해시 | 일치 |
| 내부 항목 | 9개 일반 파일 |
| CRC/압축 무결성 | 오류 없음 |
| 비정상 경로·상위 참조·심볼릭 링크·실행 파일 | 확인되지 않음 |
| 압축 해제 용량 | 22,148 bytes |
| 기존 자료 충돌 | 없음 |

ZIP 원본은 `references/std5-lge/incoming/STD5-LGE_OSS_RESEARCH_DeepSeek.zip`에 보존했다. 사용자의 기존 다운로드 파일은 삭제·이동하지 않았다.

## 3. 자료 등록 및 분류 결과

압축 해제 자료는 `references/std5-lge/opensource/STD5-LGE_OSS_RESEARCH/`에 등록했다. 디렉터리 최상위에 `OSS_RESEARCH_REPORT.md`, `DeepSeek_전달자료.md`, `source_candidates.json`, `source_candidates.csv`, `manifest.json`, `acquisition_plan.md`가 있고, `official/kia/`, `official/lge/`, `screenshots/`에 각각 README 메모만 있다. 실제 스크린샷·소스 패키지·웹 원문 복제는 없다.

기존 NHTSA PDF, 기존 DeepSeek 공개자료 ZIP, 기존 `manifest.json` 항목은 보존했다. Codex 제공 manifest는 원본 전달자료로 별도 보존하고, 기존 통합 manifest와 구분했다. `.gitignore`의 `references/` 규칙은 유지했다.

### 3.1 manifest 관리 구조

두 manifest는 역할이 다르며 서로 연결된다.

| manifest | 위치 | 역할 |
|---|---|---|
| 통합 manifest | `references/std5-lge/manifest.json` | 저장소 차원의 자료 등록부. ZIP 묶음 1건, OSS 조사 보고서 1건, Codex manifest 1건을 항목으로 기록 |
| Codex 제공 manifest | `references/std5-lge/opensource/STD5-LGE_OSS_RESEARCH/manifest.json` | 번들 내부 인벤토리. 생성 파일 8개 각각의 크기·SHA-256 기록 |

통합 manifest의 세 신규 항목은 개별 파일을 다시 나열하지 않고 번들 단위와 대표 보고서만 등록한다. 번들 내부 8개 파일의 상세 인벤토리는 통합 manifest의 `local_path`가 가리키는 Codex 제공 manifest를 열어 확인한다. 따라서 개별 파일 이중 등록이 없고, 두 계층은 "등록부 → 인벤토리" 관계로 연결된다. 스키마 재설계나 신규 관리 도구는 도입하지 않았으며, 해시 반복 재검증도 하지 않았다.

## 4. 기아 공식 Stinger 모델·SW 목록 교차 확인

Codex 보고서는 기아 공개 SW 목록(`https://update.kia.com/KR/KO/updateNoticeView/li1Ysq`)에서 다음 행을 확인했다고 기록한다.

- Model: `CKCS.S5ALC.KR`
- SW: `CK_20MY.KOR.SOP.061.250114.STD_H`

이는 기존 실차 Baseline과 같은 문자열이다. 분류는 다음과 같다.

| 구분 | 판정 |
|---|---|
| 실차에서 확인한 모델·SW | 기존 Baseline의 사용자 실차 확인값 |
| 기아 공식 목록에서 Codex가 확인한 모델·SW | `PRIMARY_SOURCE_REPORTED_BY_CODEX` |
| 로컬 ZIP에서 DeepSeek가 확인 가능한 범위 | Codex 보고서와 전달자료의 텍스트만 확인 |
| DeepSeek의 공식 웹페이지 직접 검증 | 하지 않음 |

따라서 이번 교차 확인은 **유의미한 Codex 보고 기반 일치**다. 그러나 국내 시스템 펌웨어 확보, 실제 AVN 제조사 제품명, Linux Kernel 소스, 동일 바이너리, 동일 ADB 정책, Root 가능성을 입증하지 않는다. DeepSeek는 원문 웹페이지를 직접 검증하지 않았다.

이번 ZIP은 자체 작성 요약과 메타데이터로만 구성되며 공식 웹 원문 복제나 화면 캡처를 포함하지 않는다. 따라서 기아 공식 SW 목록과 LG/Kia OSS 관련 증거 등급은 `PRIMARY_SOURCE_REPORTED_BY_CODEX`로 유지한다. `PRIMARY_SOURCE_VERIFIED_BY_DEEPSEEK`로 승격하지 않는다.

## 5. K5 JF PE 표준형 Gen5 비교 가치

제공 자료의 버전 표는 다음과 같이 구분한다.

| 대상 | SW | 모델 | 분류 |
|---|---|---|---|
| 스팅어 2019·2020 포함 | `CK_20MY.KOR.SOP.061.250114.STD_H` | `CKCS.S5ALC.KR` | 표준형 5세대 UVO |
| The New K5 2018 | `JF_PE.KOR.SOP.061.250114.STD_H` | `JFDS.S5ALC.KR` | 표준형 5세대 UVO |
| K5 Hybrid | `JF_HEV_PE.KOR.SOP.061.250114.STD_H` | `JFCH.S5ALC.KR` | 표준형 5세대 UVO |
| K5 | `JF.KOR.SOP.049.241120` | `JFAS.S5ALN.KR` | 경제형 5세대 |
| K5 2018 | `JF_18MY.KOR.SOP.049.241120` | `JFCS.S5ALN.KR` | 경제형 5세대 |

### 5.1 K5 모델명 출처별 구분

모델명은 확보 출처가 서로 다르므로 하나의 값으로 합치지 않는다.

| 모델명 | 확보 출처 | 상태 |
|---|---|---|
| `JFES.S5ALC.KR` | 기존 K5 커뮤니티 자료(사용자 제공) | 이번 제공 자료의 공식 목록 표에서 확인되지 않음. 커뮤니티 자료 자체의 오류로 판정하지 않음 |
| `JFDS.S5ALC.KR` | Codex 공식 SW 목록 조사 자료 | 표준형 K5 후보. `PRIMARY_SOURCE_REPORTED_BY_CODEX` |
| `JFCH.S5ALC.KR` | Codex 공식 SW 목록 조사 자료 | K5 하이브리드 후보. `PRIMARY_SOURCE_REPORTED_BY_CODEX` |

`JFES.S5ALC.KR`이 이번 Codex 조사 범위에서 확인되지 않았다는 사실은 커뮤니티 자료의 오류를 의미하지 않는다. 검색 범위·조회 시점·목록 개정 차이일 수 있으며, 세 모델명의 정확한 차이와 지역·연식·트림·하드웨어 대응 관계는 모두 `UNKNOWN`이다. 모델명 문자열의 문자별 의미는 임의로 해석하지 않는다.

향후 공식 OSS 검색에서는 `JFES.S5ALC.KR`, `JFDS.S5ALC.KR`, `JFCH.S5ALC.KR` 세 표기를 모두 검색 대상으로 유지한다.

### 5.2 비교 가치 판단

기존 OEM 매핑 연구에서 `CK`/`CK19`와 `JFPE`는 `STD5-LGE`다. 이번 공식 SW 목록 보고가 그 OEM 매핑표의 Region 값이나 적용 범위 제한을 바꾸지 않는다.

K5 JF PE는 **우선 비교 후보로 적절**하다. 다만 OEM 플랫폼 매핑 문자열, 공식 AVN 세대 분류, 공식 SW 버전, 실차 Engineering Mode 사례, 실제 시스템 구성 요소, ADB 활성화 성공 사례는 서로 다른 증거다. 같은 접미사 `061.250114.STD_H`나 같은 세대 분류만으로 동일 APK, 동일 Framework, 동일 Kernel 또는 동일 Root 정책을 확정하지 않는다. 경제형 049 계열과 표준형 061 계열을 혼동하지 않는다.


## 6. LG전자 공식 OSS 조사 결과

Codex 보고 기준 상태는 다음과 같다.

| 항목 | 상태 |
|---|---|
| LG OSS 공개 배포 경로 | `IDENTIFIED` |
| B2B > Vehicle Component 분류 | Codex 보고에서 확인 |
| 제품별 내부 검색 | `INCOMPLETE` |
| 공식 제품 상세 페이지 | 미확보 |
| LG 공식 소스 패키지 | `NOT_ACQUIRED` |
| LG 다운로드 후보 | `NOT_FOUND_IN_SEARCH_SCOPE` |
| 국내 동일 빌드 Kernel/BSP | `UNKNOWN` |

제공 자료는 LG OSS가 제품별 고지와 패키지를 배포한다는 안내를 요약하지만, 특정 제품의 소스 존재를 입증하지 않는다. 대화형 브라우저 초기화 실패와 검색 결과 미표시는 접근 제한이지 소스 부재의 증명이 아니다.

`opensource@lge.com`은 Codex 보고에 따르면 LG 개인정보 정책에 기재된 연락처다. 소스 코드 요청 전용 주소인지는 `UNVERIFIED`, 실제 소스 요청 절차는 `INCOMPLETE`, 외부 문의는 `NOT_SUBMITTED`다. 기존 승인 문서를 자동 수정하지 않고, 확정된 소스 요청 전용 주소로 표현한 부분이 있다면 별도 정정 제안 대상이다.

## 7. 기아 공식 OSS 조사 결과

| 항목 | 상태 |
|---|---|
| 기아 공식 OSS 공개 페이지 | `IDENTIFIED` (Codex 보고) |
| 차량별 OSS 목록 | `UNVERIFIED / INCOMPLETE` |
| Stinger 관련 소스 패키지 | `NOT_ACQUIRED` |
| STD5-LGE 관련 소스 패키지 | `NOT_ACQUIRED` |
| 공식 다운로드 링크 | `NOT_FOUND_IN_SEARCH_SCOPE` |

공식 페이지가 존재한다는 사실 자체는 국내 Stinger 소스 공개의 증거가 아니다.

## 8. 제품 식별 후보와 실제 소스 후보 구분

제공 `source_candidates.json`과 보고서를 대조한 결과는 다음과 같다.

| 항목 | 수치 |
|---|---:|
| 공식 사이트(호스트 기준) | 3 |
| 제품 식별 후보 | 7 |
| 공식 소스 패키지 후보 | 0 |
| 공식 다운로드 링크 | 0 |
| 국내 Stinger 직접 일치 소스 후보 | 0 |
| 추가 승인 가능한 특정 다운로드 후보 | 0 |

제품 식별 후보 7개는 `LAN5020KKJF`, `IA88431DELE`, `LAN6120EKJF`, `LAN7727AUPD`, `CKCS.S5ALC.KR`, `CKAS.S5ALC.KR`, `JFES.S5ALC.KR`다. 이들은 학술 논문 장비명, 공식 SW 목록의 차량 모델명, 사용자 제공 탐색 표기, 제3자 수리 단서가 섞여 있다. 실제 소스 패키지 후보와 다르다.

`source_candidates.csv`는 헤더만 있고 데이터 행이 없다. `source_candidates.json`도 `source_package_candidates: []`다. 제공 manifest는 자기 자신과 외부 ZIP을 제외한 8개 생성 파일의 크기와 해시를 기록하며, 8개 모두 로컬에서 일치했다. 자기 해시 미기재는 자기참조 회피 설계로 볼 수 있다.

공식 소스 패키지 후보 0개는 이번 검색 범위와 도구 제한 내 결과인 `NOT_FOUND_IN_SEARCH_SCOPE`다. 소스 패키지가 존재하지 않는다는 `ABSENT` 판정이 아니며, 부재의 증명으로 사용하지 않는다.

### 8.1 AVN 제조사 모델명·순정 부품번호 후보 매트릭스

이번 작업에서는 외부 원문을 직접 조회하지 않았다. 아래는 사용자가 전달한 DeepSeek 요약을 `LOCAL_SUMMARY_INSPECTED / NOT_VERIFIED_IN_THIS_RUN`으로 검토한 결과다. 링크는 전달자료에 기재된 URL을 그대로 기록하며, 필드가 없는 경우 `출처 미확인`으로 표시한다.

| 후보 | 전달자료 주장 요지 | 출처 유형 | 검증 범위 | 판정 |
|---|---|---|---|---|
| `96560-J5070FHV` | 2019 Stinger 판매글·판매점, 2020 Stinger Audio system 목록에서 표기. AVN 모델은 UNKNOWN | THIRD_PARTY_REFERENCE | `LOCAL_SUMMARY_INSPECTED / NOT_VERIFIED_IN_THIS_RUN` | 국내 `CKCS.S5ALC.KR` 장착·UVO·호환 동일성 UNVERIFIED. 출처: `https://m.bunjang.co.kr/products/234461205`, `https://m.imim.kr/product/zoom.html?product_no=15990`, `https://korean.parts/p/global/brands/kia/stinger?page=3` |
| `96560-D4AB0WK` | 2018/2019 더 뉴 K5 판매글과 부품 카탈로그 판매자에서 Head Unit Assy-AVN으로 표기 | THIRD_PARTY_REFERENCE | `LOCAL_SUMMARY_INSPECTED / NOT_VERIFIED_IN_THIS_RUN` | 자출/연식 표기 상충, `JFDS`/`JFCH` 대응 UNVERIFIED. 출처: `https://m.imim.kr/product/2018-%EB%8D%94%EB%89%B4k5-avn-%EC%98%A4%EB%94%94%EC%98%A4-96560-d4ab0wk-96560d4ab0wk-no2/17046/category/45/display/1/`, `https://m.bunjang.co.kr/products/207950036`, `https://yoshiparts.com/parts/kia-96560D4AB0WK` |
| `96560-D4BA0WK` | 2018 더 뉴 K5 AVN 무출 표기 | THIRD_PARTY_REFERENCE | `LOCAL_SUMMARY_INSPECTED / NOT_VERIFIED_IN_THIS_RUN` | 동일 판매자 중복 가능, 세대·옵션·`JFDS` 대응 UNVERIFIED. 출처: `https://web.joongna.com/product/175726063` |
| `IAH8502CKNG` / `96560-J5950FHV` | 러시아 수리업체가 Stinger 모델·품번 쌍으로 기재. 유럽 부품상은 지역 접미어 `.AEU1KP`/`.AEU2KP`를 열거 | THIRD_PARTY_REFERENCE | `LOCAL_SUMMARY_INSPECTED / NOT_VERIFIED_IN_THIS_RUN` | Stinger 관련 LG 제품 모델명 후보이나 국내 `CKCS.S5ALC.KR` 대응과 품번 연결 UNKNOWN. 출처: `https://remont-avtomagnitol.ru/programmnyj-remont-vosstanovlenie-proshivki-na-shgu-android-hyundai-i-kia-kompanii-mobis-lg/`, `https://www.onderdelenhuis.nl/apparaten/lg/i/2` |
| `IAH8502CKNG` (몰도바 인증 행) | 국가 인증 목록에 LG Electronics 차량 멀티미디어 모델군으로 열거, 행 상태 `Anulat` | REGULATORY_OFFICIAL_RECORD (잠정) | `LOCAL_SUMMARY_INSPECTED / NOT_VERIFIED_IN_THIS_RUN` | 발행 기관·원문 확인 불충분으로 잠정 분류. `Anulat`는 인증 취소·무효 표기로 기록하나 정확한 행정 의미·취소 사유 미검증. 제품 존재 여부와 인증 유효 여부를 구분. 출처: `https://ro.anrceti.md/files/doc/lista_produselor_oc/Lista%20Web_01.07.2025.pdf` |
| `LAN6120EKJF` / `ARUSKP5` / `96560-D4785WK` | 러시아 수리·판매 페이지가 Optima JF PE RUS, Android 4.2.2, `koecn`, `TCC893X_EVM`, `JDQ39`와 함께 기재 | THIRD_PARTY_REFERENCE | `LOCAL_SUMMARY_INSPECTED / NOT_VERIFIED_IN_THIS_RUN` | 러시아용 `JF_PE_RUS...STD_M` 표기. 국내 JF PE와 동일 제품 추정 금지. 출처: `https://servisnavi.ru/lg-mobis.html`, `https://bazadampov.ru/dampy-shtatnyh-golovnyh-ustrojstv/lan6120ekjf-aruskp5-96560-d4785wk-kia-optima` |
| `LAN7727AUPD` | 러시아 수리 자료의 `MAIN VER1.0` 표기 | THIRD_PARTY_REFERENCE | `LOCAL_SUMMARY_INSPECTED / NOT_VERIFIED_IN_THIS_RUN` | 완성 AVN 모델이 아닌 MAIN 보드 표기로 유지. 출처: `https://servisnavi.ru/lg-mobis.html` |
| NHTSA TSB ELE264 부품번호 | 미국 CK 2018~2020MY 일부 부품과 교체품 번호 | OEM_OFFICIAL_DOCUMENT | `PRIMARY_SOURCE_VERIFIED_BY_DEEPSEEK` (기존 로컬 PDF 검증 등급 유지) | 미국 OEM 근거. 한국 `J5070FHV`/`J5950FHV` 및 특정 제품 모델 확인 아님. 출처: `https://static.nhtsa.gov/odi/tsbs/2022/MC-10224805-0001.pdf` |

후속 외부 연구 대상 후보: `IAH8502CKNG`, `IAH8502CKNG.AEU1KP`, `IAH8502CKNG.AEU2KP`, `96560-J5950FHV`, `96560-J5070FHV`, `96560-D4AB0WK`, `96560-D4BA0WK`, `LAN6120EKJF`, `LAN7727AUPD`. 부품번호 유사성만으로 제품 계보, 지역 차이 또는 호환성을 확정하지 않는다.


## 9. 공식 소스 요청 절차의 확인 범위

공식 LG 문의 경로는 Codex 보고에서 확인됐고, 제공 `acquisition_plan.md`에는 후속 제안으로 기재돼 있다. 그러나 실제 문의·이메일 발송·양식 제출·계정 생성은 하지 않았다. VIN 등 개인정보 제공 여부도 확인되지 않았다. 소스 요청 전용 주소 여부와 비용·기한·필수 정보는 `UNKNOWN`이다.

## 10. 기존 연구 결과와의 차이

- 기존 연구의 `STD5-LGE` OEM metadata 결론은 변경되지 않는다.
- Codex가 보고한 기아 공식 SW 목록의 `CKCS.S5ALC.KR` / `CK_20MY.KOR.SOP.061.250114.STD_H`는 실차 Baseline과 같은 문자열이나, DeepSeek의 공식 페이지 직접 검증은 아니다.
- K5 JF PE의 공식 세대 분류와 SW 버전이 제공 자료에 정리됐으나, 동일 플랫폼·동일 바이너리·동일 ADB 정책은 확정되지 않는다.
- LG/Kia OSS 모두 배포 경로 정보가 늘었을 뿐 실제 소스 패키지는 확보되지 않았다.

## 11. 미검증 사항 및 접근 제한

다음은 미확보 상태를 유지한다.

- MDPI 2023 논문 PDF 원본(기존 HTML 검증만 유지)
- 러시아 LAN6120EKJF 수리 자료 원문
- LAN7727AUPD PCB 식별 자료
- 단국대학교 KSC 2024 연구 원문
- LG 제품별 내부 OSS 검색 결과
- Kia 차량별 OSS 목록
- 국내 동일 빌드 Engineering APK/ODEX/Framework
- 실제 소스 패키지, 파일 크기, 해시, 라이선스

## 12. 후속 연구 우선순위

P0:

- LG Vehicle Component 실제 제품 목록 검색(Codex 또는 사용자 후속)
- 국내 Stinger 실제 LG AVN 제품 모델명 식별
- K5 JF PE 실제 LG AVN 제품 모델명 식별(공식 OSS 검색 시 `JFES.S5ALC.KR`, `JFDS.S5ALC.KR`, `JFCH.S5ALC.KR` 세 표기를 모두 검색 대상으로 유지)
- LG 구형 AVN 소스 제공 정책 확인
- 국내 동일 빌드 Engineering APK/ODEX/Framework 확보
- STD5-LGE Kernel/BSP 확보

P1:

- K5 JF PE ADB/APK 설치 성공 사례
- 다른 STD5-LGE 차량의 공개 소스
- MDPI 논문 PDF 원본
- 러시아 수리 자료 원문
- 단국대 KSC 2024 연구 원문

구체적 소스 패키지 후보가 0개이므로 다운로드 작업을 제안하거나 승인 대상으로 확정하지 않는다.

## 13. 최종 상태

| 항목 | 상태 |
|---|---|
| 외부 자료 등록 | `COMPLETED` |
| ZIP 무결성 검증 | `COMPLETED` |
| Codex 제공 자료 검토 | `COMPLETED_WITH_LIMITATIONS` |
| 기아 공식 Stinger 모델/SW 교차 확인 | `PRIMARY_SOURCE_REPORTED_BY_CODEX / LOCAL_FILE_VERIFIED` |
| LG OSS 공개 배포 경로 | `IDENTIFIED` |
| LG 제품별 OSS 검색 | `INCOMPLETE` |
| Kia 차량별 OSS 목록 | `INCOMPLETE` |
| 공식 소스 패키지 | `NOT_ACQUIRED` |
| 국내 시스템 자료 확보 | `INCOMPLETE` |
| 국내 Root 적용성 | `UNVERIFIED / BLOCKED` |
| 기존 국내 자료 분석 | `PAUSED` |
| 외부 자료 | `WAITING_FOR_EVIDENCE` |
| 실차 ADB/Root | `NO_GO` |
| M1 / M2 / M3 | 미달성 / `NO_GO` / 미착수 |

이번 작업은 자료 등록과 증거 평가가 완료되면 종료한다. 신규 소스 확보나 후속 분석은 사용자 승인 전 시작하지 않는다.
