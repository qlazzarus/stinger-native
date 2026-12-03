# STG01 STD5-LGE 외부 신규 증거 검증 보고서

신규 작업 ID 없음. 기존 STG01 보완 범위. 2026-11-29. 상태: `APPROVED / COMPLETED_WITH_LIMITATIONS` 승인 요청.

이 보고서는 사용자 제공 ZIP과 로컬 PDFKit 검증 결과만 기록한다. 기존 승인 완료 문서인 `docs/STG01_LGE_PLATFORM_RESEARCH_REPORT.md`는 수정하지 않는다. 원본 PDF·ZIP·인증정보·개인 경로·민감 정보는 포함하지 않는다. SHA-256은 로컬 파일 동일성 확인용이며 제조사 진본 인증이 아니다.

## 1. 외부 자료 관리 구조

저장소 기준 `references/std5-lge/` 아래에 다음 디렉터리를 만들었다.

| 디렉터리 | 용도 |
|---|---|
| `academic/` | 학술 논문, 학위논문, 학술 발표자료 |
| `official/` | 제조사 공식 문서, NHTSA TSB, 정비 자료 |
| `repair/` | 제3자 수리 자료 및 하드웨어 공개 정보 |
| `opensource/` | 공식 공개 소스, GPL 고지, Kernel/BSP 자료 |
| `incoming/` | 검증 전 외부 제공 자료 및 원본 묶음 |

ZIP 원본은 `incoming/`에 보존했다. 기존 사용자 다운로드 파일은 삭제하거나 이동하지 않았다. 자료 등록 절차와 검증 상태 정의는 같은 디렉터리의 `README.md`에 기록했다.

## 2. ZIP 및 PDF 인벤토리

ZIP 원본 두 사본(작업 디렉터리와 사용자 다운로드 위치)의 크기와 SHA-256이 일치했다.

| 항목 | 크기(bytes) | SHA-256 |
|---|---:|---|
| `DeepSeek_공개자료.zip` | 957,137 | `503da20d68ef09db9091948bd5cde8594ec97b9743937d8a1762851f2460bdb9` |
| `DeepSeek_전달자료.md` | 6,475 | `a380fe99a7d29cc6c1a8bdde10134637a1f30f7fc386f7117161cb4d97b053ad` |
| `nhtsa2017.pdf` | 621,051 | `192275215a0dd7a832af1065dd25500d927a54bfd2f7fae7ee0dd1fb55a1c890` |
| `nhtsa2022.pdf` | 396,861 | `6ab8de043dc16cf96fbc947deda765bfdd37daddfe020c5195b0b3a960a26ff4` |

압축 해제 전 점검에서 내부 항목은 3개, 해제 용량은 1,024,387 bytes였다. 절대 경로·상위 디렉터리 참조·심볼릭 링크·예상치 못한 실행 파일은 확인되지 않았고 `unzip -t`는 오류 없음을 보고했다. 기존 파일을 덮어쓰지 않았다. Codex/DeepSeek 전달자료에 기재된 3개 해시는 실제 추출 파일과 모두 일치했다.

## 3. 출처와 형식

| 자료 | 출처 URL | 로컬 형식 확인 | 분류 |
|---|---|---|---|
| NHTSA 2017 PS506 | `https://static.nhtsa.gov/odi/tsbs/2017/MC-10116107-9999.pdf` | PDF 1.5, 6쪽 | `OEM_OFFICIAL_DOCUMENT / NHTSA_PUBLIC_COPY` |
| NHTSA 2022 ELE264 | `https://static.nhtsa.gov/odi/tsbs/2022/MC-10224805-0001.pdf` | PDF 1.7, 3쪽 | `OEM_OFFICIAL_DOCUMENT / NHTSA_PUBLIC_COPY` |
| DeepSeek 전달자료 | 사용자 제공 ZIP 내부 | UTF-8 텍스트 | `RESEARCHER_REPORTED / THIRD_PARTY_SUMMARY` |

PDF 확장자만 신뢰하지 않고 `file`과 `%PDF` 헤더로 형식을 확인했다. 텍스트 추출과 페이지 렌더링은 기존 macOS PDFKit을 임시 Swift 스크립트로 호출해 수행했고, 신규 패키지 설치나 외부 이미지 분석 서비스 전송은 없었다. 임시 스크립트와 임시 이미지는 저장소 밖에 생성 후 정리했다.

## 4. NHTSA 2017 PS506 검증

문서: 2017년 6월, `PS506`, `USB AND AUX INOPERATIVE ON UVO eSERVICES (UVO 3.0)`. 대상은 2017MY Niro (DE) with UVO eServices (UVO 3.0)다.

### 4.1 본문 텍스트로 확인한 범위

- 1쪽: 제목, 문서번호, 발행월, 대상 차량, USB/AUX 점검 목적
- 2쪽: Multi-Media Interface Tester(MIT)를 이용한 AUX·USB 점검
- 3~5쪽: SYSTEM INFO → STORAGE → VARIANT CODING → 공장 초기화 흐름. 구체적인 화면 터치 위치는 공개 보고서에 옮기지 않는다.
- 6쪽: 재점검, 실패 시 audio unit 교체

### 4.2 이미지 직접 확인 결과

3~5쪽을 로컬 PDFKit으로 이미지 렌더링해 직접 확인했다. 본문 텍스트와 스크린샷 내부 문자를 구분한다.

| 확인 대상 | 이미지 증거 | 증거 위치 |
|---|---|---|
| Version Information | 확인되지 않음. `System Info`, `S/W Info` 문자열은 별도로 보임 | 3쪽 `System Info` 화면, 4쪽 `S/W Info` 영역 |
| Diagnosis | 영문 명칭은 보이지 않음. 한국어 `진단정보`가 유사 위치에 보임 | 4쪽 Engineering Mode 화면 |
| USB Copy | 확인 | 4쪽 Engineering Mode 화면 |
| Variant Coding | 확인 | 4쪽 Engineering Mode 화면, 본문 4쪽 단계 6 |
| Module Info | 확인 | 4쪽 Engineering Mode 화면 |
| Care | 확인 | 4쪽 Engineering Mode 화면 |

4쪽 이미지에서 `Engineering Mode` 화면과 `USB Copy`, `진단정보`, `Variant Coding`, `Module Info`, `Care` 문자를 확인했다. 5쪽은 Variant 관련 화면이다. 구체적인 인증값, 화면 터치 위치, 실차 설정 절차는 이 보고서에 옮기지 않는다.

`Version Information`과 영문 `Diagnosis`가 보이지 않는다는 것은 이미지에서 확인되지 않았다는 뜻이지, 해당 시스템 전체에 없다는 뜻이 아니다. ChatGPT 기존 보고에 전체 메뉴가 나열돼 있었다면 이 원문_IMAGE 증거로 범위를 정정한다.

## 5. NHTSA 2022 ELE264 검증

문서: 2022년 10월, `ELE264`, `AVN HEAD UNIT REPLACEMENT FOR INTERMITTENT NO SOUND`.

- 1쪽: 2018~2020MY Stinger (CK), 생산기간 2017-10-01 ~ 2019-05-31, 간헐적 무음 증상으로 AVN 헤드유닛 교체
- 2쪽: 증상 확인 후 해당 정비 매뉴얼의 AVN 헤드유닛 교체 절차 참조
- 3쪽: 기존 부품번호 5건과 신규 `FF` 접미 부품번호 5건

| 기존 부품번호 | 신규 부품번호 |
|---|---|
| `96560-J5750FHV` | `96560-J5750FHVFF` |
| `96560-J5760FHV` | `96560-J5760FHVFF` |
| `96560-J5761FHV` | `96560-J5761FHVFF` |
| `96560-J5762FHV` | `96560-J5762FHVFF` |
| `96560-J5763FHV` | `96560-J5763FHVFF` |

북미 문서의 부품번호다. 국내 사용자 차량의 실제 장착 부품번호, 공급사, AVN 하드웨어 모델, `STD5-LGE` 직접 연결은 확인되지 않았다.

## 6. ChatGPT 기존 조사와의 일치 및 차이

- ELE264의 문서번호, 발행월, 대상 차량·연식, 생산기간, 5개 부품번호는 기존 ChatGPT 검증과 일치했다.
- PS506의 경우 기존에는 지정 메뉴가 폭넓게 언급됐으나, 로컬 원문 이미지에서는 `USB Copy`, `Variant Coding`, `Module Info`, `Care`와 한국어 `진단정보`만 직접 확인됐다. `Version Information`과 영문 `Diagnosis`는 이미지에서 확인되지 않았다. 원문 이미지를 우선한다.
- 두 문서 모두 `STD5-LGE` 표기를 직접 제시하지 않는다.

## 7. 국내 Stinger 및 STD5-LGE 적용성 평가

| 항목 | 판정 |
|---|---|
| ELE264가 북미 Stinger CK를 대상으로 한다 | `OEM_OFFICIAL_DOCUMENT` / 확인 |
| ELE264 부품번호를 국내 장착 부품으로 확정 | 불가 |
| PS506 메뉴와 국내 Stinger Engineering Mode의 동일 구현 | 불가, 메뉴 유사성만 존재 |
| Niro DE 2017의 공정 초기화 절차를 국내 Stinger에 적용 | 금지, 해당 문서 대상 아님 |
| 두 TSB가 `STD5-LGE`를 입증 | 불가, 표기 없음 |
| 기존 `STD5-LGE` OEM metadata 결론 | 변경 없음 |

메뉴 명칭 유사성, 동일 SoC 계열 또는 동일 build product만으로 동일 APK, 동일 Framework 또는 동일 ADB 정책을 확정하지 않는다.

## 8. 미확보 자료와 접근 제한

| 자료 | 상태 |
|---|---|
| MDPI 2023 논문 PDF | 미확보. 기존 ChatGPT HTML 원문 검증 기록 유지 |
| 단국대 KSC 2024 실제 논문 | 미확보. 지정 URL이 HTML 뉴스 페이지로 응답 |
| 러시아 수리 페이지 자료 | 미확보. 유료 구매·판매자 연락 금지 |
| LG/Kia 공식 OSS 메타데이터 | 미조회. 제조사 사이트 직접 접근은 별도 승인 |
| Kia 국내 SW 목록 | 미조회. 제조사 서버 직접 접근은 별도 승인 |

codex 보고를 DeepSeek 독립 검증으로 간주하지 않는다.

## 9. Git 및 기존 연구 상태

`.gitignore`에 `/references/` 규칙을 추가했고 `git check-ignore`로 실제 제외를 확인했다. `git ls-files -- references/` 출력은 0개였다. 추적 파일이 발견되면 자동 제거하지 않고 보고하는 정책을 유지했으나 해당 사례는 없었다.

기존 연구 상태는 변경되지 않았다. M1 미달성, M2 `NO_GO`, M3 미착수. 실차 접근, ADB/Root/Recovery/Factory Test, 펌웨어 수정·설치, commit/push는 수행하지 않았다.

## 10. 2026-12-03 공개 자료 보완 및 후속 검색

신규 작업 ID 없음. 선행 외부 조사 판정은 사용자가 `APPROVED_WITH_LIMITATIONS — EXTERNAL_EVIDENCE_DISCOVERY_COMPLETED`로 승인했다. 아래는 2026-12-03 공개 본문 열람에 한정하며 기존 기록을 대체하지 않는다. 인증 목록과 판매·수리 자료는 별개의 증거 수준이다. 동일 판매 사이트의 페이지들은 독립 교차 검증으로 계산하지 않는다.

| 분류 / 출처 | 확인한 내용과 범위 | 제한 |
|---|---|---|
| `EXISTING_EVIDENCE_STRENGTHENED` / [몰도바 인증 목록 152쪽](https://ro.anrceti.md/files/doc/lista_produselor_oc/Lista%20Web_01.07.2025.pdf#page=152) | 2020-05-08 행 `A6751-20`에 LG Electronics, HyundaiKia 모델 `IAH8502CKNG`, `IAH8503CKNG`, `IAH7102CKNG` 등 기재. 상태 `Anulat`, 종료일 2023-05-08. 기존 잠정 기록을 원문 행으로 보강. | 공식 공개 목록의 제품군 기록이지 국내 Stinger 장착 또는 인증 현재 효력 증거가 아니다. `Anulat`의 사유 미확인. |
| `NEW_EVIDENCE / COMPARISON_ONLY` / [인증 목록 LAN6120EKJF](https://ro.anrceti.md/files/doc/lista_produselor_oc/Lista%20Web_01.05.2025.pdf#page=43) | `CET7812-23` 행에 LG·HyundaiKia `LAN6120EKJF`, HW/SW 1.0, 2023-03-16~2028-03-16 및 `Valid` 기재. | 목록의 상태와 인증 표기 버전은 실제 차량 SW 빌드나 현재 효력 확인이 아니다. |
| `NEW_EVIDENCE / COMPARISON_ONLY` / [Ceed JD 판매 본문](https://bazadampov.ru/dampy-shtatnyh-golovnyh-ustrojstv/lan6002ekjd-kia-ceed-aeu1k-kia-ceed-jd) | 판매자 SeNa, 게시일 미확인. `LAN6002EKJD`, `LAN6000KKPS`, `koecn`, `TCC893X_EVM`, Android 4.2.2/JDQ39, 2022-05-19 빌드 표기 및 덤프 검증 주장. 본문만 열람, 파일 미확보. | 제3자 주장; 파일 진위·권리·검증 재현성·지역 및 국내 동일성 UNKNOWN. 기존 Optima 판매 페이지와 같은 사이트로 독립 검증 아님. |
| `NEW_EVIDENCE / COMPARISON_ONLY` / [Stinger 수리업체](https://meisterhand-service.de/radio-cd-navigation-infotainment/reparatur-defekter-kia-stinger-navigationssysteme/) | Meisterhand Service, 게시일 미확인. `IAH8503CKNG`와 `96560-J5470FHV`, `96560-J5451FHV`를 LG Stinger 모델로 표기, OS 복구 서비스 주장. | 수리 과정·성공·국내 실물 품번과 대응 미검증. |
| `NEW_EVIDENCE / COMPARISON_ONLY` / [NetBSD Cortex-A9 주변장치 글](https://qiita.com/yamori813/items/6e05f2cc425a793fcacc) | yamori813, 2025-03-13 게시·03-26 갱신. SCU/GIC/PL310과 주변장치 주소 취득을 설명하고 TCC893X의 문제를 다른 SoC와 비교. | TCC893X 부팅 성공이나 QEMU 구현 아님. BC250 초기 관측의 향후 비교 후보일 뿐. |
| `NEW_EVIDENCE / COMPARISON_ONLY` / [인증 목록 LAN6002EKJD](https://ro.anrceti.md/files/doc/lista_produselor_oc/Lista%20Web_01.07.2025.pdf#page=44) | `CET7868-23` 행에 LG Electronics HyundaiKia `LAN6002EKJD` 등과 HW/SW 1.0, 2023-04-27~2028-04-27 및 `Valid` 기재. | 제품 식별을 보강하나 `koecn`, 차종, 해당 차량 빌드 및 국내 동일성은 기재하지 않는다. 현재 인증 효력 별도 미확인. |
| `NEW_EVIDENCE / COMPARISON_ONLY` / [기기 목록 사본](https://www.fortressofsolitude.co.za/wp-content/uploads/2016/01/Google-Play-Supported-Devices-Sheet-1.pdf#page=63) | 제3자 호스팅 목록에 `Hyundai / CAR AVN SYSTEM / koecn / TCC893X_EVM` 행. 게시·원본 작성 시점과 원본 출처 검증 불가. [kristate/krackinfo의 ANDROID_H.md](https://github.com/kristate/krackinfo/blob/master/ANDROID_H.md)에도 동일 조합과 2017-10-19 날짜 열이 있다. 저장소 README와 해당 표 행 열람. | 동일 원본 계보 가능성을 배제할 수 없어 두 목록을 독립 증거로 계산하지 않음. 저장소 commit 미확인, Issues·Releases·fork 상세 접근 실패. LG 제조사, 차종·지역·SW 버전 및 바이너리 동일성은 이 행으로 확인 불가. 보안 취약성 여부 근거 아님. |

후속 검색은 `koecn`, `LGE/koecn/koecn`, `TCC893X_EVM`, `LAN6002EKJD`, `LAN6000KKPS`, `LAN6120EKJF`, `IAH8502CKNG`, `IAH8503CKNG`, `96560-J5470FHV`, `96560-J5451FHV`와 kernel, framework, backup, recovery, open source 등을 조합한 공개 웹·GitHub 검색에 한정했다. IONIQ EV 포럼은 정상 원문 접근 실패로 `NOT_ACCESSIBLE`; 검색 요약은 증거로 승격하지 않았다. 기존 C457 및 cvetaevvitaliy SDK는 신규 성과가 아니다.

연구 질문 판정: 여러 제품에서 `koecn` 사용은 실차 로그와 제3자 표기상 `SUPPORTED_HYPOTHESIS`이나 공식 공통 플랫폼 정의는 `UNKNOWN`; LGE 소프트웨어 계보 문서, 기존 두 소스에 없는 관련 개발 자료, 합법 공개 OEM 시스템 구성/검증 가능한 동일 빌드 백업·복구 연구는 이번 범위에서 각각 `NOT_FOUND_IN_SEARCH_SCOPE`. 국내 Stinger 적용성·바이너리 동일성 `UNVERIFIED`. M1 `NOT_ACHIEVED`, 실차 ADB/Root `NO_GO` 유지. 다운로드·구매·제조사 서버 직접 접근·접근 제한 우회·추가 분석 및 실행은 하지 않았다.
