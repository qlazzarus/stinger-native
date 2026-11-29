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
