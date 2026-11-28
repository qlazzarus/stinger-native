# STG03-03A~C 공개 연구 및 전략 보고서 — 리뷰 대기

## 1. 작업 ID
STG03-03A~C. STG03-02 완료 승인, STG03-04 이후 미착수. Milestone 1 미달성.
## 2. 작업 목적
반복적인 LGK 엔트로피·매직 검색보다 해외 펌웨어의 공개 분석, 업데이트 처리 구조 및 Engineering Mode 연구를 우선하여 안전한 Root·네이티브 앱 연구 방향을 정한다.
## 3. 수행한 작업
기존 고정 커밋 gen5fw·관련 공개 기술문서·이슈·공식 업데이트 가이드 및 최신 모델별 목록을 조회했다. 설치·프로그램 실행·대용량 다운로드·실차 접근·펌웨어 분석이나 변경은 하지 않았다. ENC는 4개 경로이지만 고유 바이너리는 두 종류다.
## 4. 변경 파일
`docs/STG03_03_REPORT.md`, `docs/UPSTREAM_COMPATIBILITY.md`, `docs/tasks/STG03.md`, `docs/DECISIONS.md`, `ROADMAP.md`, `AGENTS.md`. 원본 SD 및 RAW 이미지는 접근하지 않았다.
## 5. 실행한 명령
기존 문서 및 gen5fw 고정 커밋 README·코드에 `cat`, `nl`, `git rev-parse`를 사용해 읽기 전용 확인(조회 명령 종료 0). 웹 검색과 공식·연구자 원문·공개 토론을 확인했다. 외부 실행 파일은 실행하지 않았다.
## 6. 조사 결과: 기존 해외형 연구

| 출처 및 대상 | 확인된 자료 | 자료 확보 가능성·한계 |
|---|---|---|
| [Tucson 2020 유럽 연구](https://xakcop.com/post/hyundai-hack/) | 업데이트 목록에 `TLFL.EUR.SOP.V126.220421.STD_M`; `update_package.zip`, `update.zip`, `otacerts.zip`, `system.ext4`와 별도 GPS·MICOM 관련 파일의 명칭. 연구자는 전체 다운로드 약 23 GB라고 당시 보고. `HKMC_EngineerMode.apk/.odex`, `HKMC_SwUpdate.odex`, `ImageFileCopy.getPassword()`를 자신의 샘플에서 조사. | 공개 글·파일 목록은 지금 무료로 볼 수 있다. 2022년 해당 정확한 바이너리의 현재 공식 제공 여부·원본 SHA-256·별도 독립 출처는 UNKNOWN. 23 GB는 그 당시 전체 패키지 수치이며 현 다운로드 크기가 아니다. |
| [후속 연구](https://xakcop.com/post/hyundai-hack-2/) | 저자는 위 시스템의 서명된 OTA, LK/U-Boot 관련 Recovery, Engineering Mode의 `adb_hide`와 `amossu`를 설명하고 2020 Stinger에서 ADB 접근을 보고. | Tucson 표기 버전을 Stinger에 귀속할 수 없다. 보고된 Stinger의 정확한 SW 버전·국내 동일성·복구 절차는 UNKNOWN. 성공 사례는 수정된 펌웨어 설치를 수반하므로 현재 프로젝트에서 재현하지 않는다. |
| [gen5fw 고정 README](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/README.md) | 2020 Stinger 캐나다 장치에서 중동 펌웨어를 사용했다고 저자들이 보고. ZIP 기반 흐름, Recovery 관련 고정 파일과 `amossu` 설명. | 원본 다운로드의 현재 가용성·정확한 Stinger SW 버전은 UNKNOWN. 다른 지역 펌웨어를 차량에 설치하는 것은 프로젝트에서 금지한다. |
| [gen5fw 토론](https://github.com/rgerganov/gen5fw/discussions/1) | 이용자들은 버전별 패키지 변경, 일부 Engineering Mode·ADB 연결 실패, 지역별 파일 인식 문제를 제보했다. | 개별 사용자 제보이며 동일 차량이나 동일 원인으로 검증된 사례가 아니다. [이슈](https://github.com/rgerganov/gen5fw/issues)와 [릴리스](https://github.com/rgerganov/gen5fw/releases)도 확인했고 기존 조회 시 공개 릴리스는 없었다. |

Tucson 연구의 `HKMC_SwUpdate`/`ImageFileCopy`는 업데이트 처리 코드 **후보**이며 현재 국내 LGK를 처리하는지 미확인. 다른 차량의 커뮤니티 제보에 등장하는 [`upgrade_parser`](https://www.goingelectric.de/forum/viewtopic.php?p=1137330)는 확인할 이름일 뿐 해당 바이너리의 출처·기능·국내 차량 존재가 검증되지 않았다. 확보된 국내 `.ver`에서 LGK와 네 ENC가 별도 항목이라는 점만 확인되며 실행·의존 관계는 모른다. 기존 연구에서 `upgrade.lgk`, 두 `libExSL*.enc`의 재현 가능한 구조 분석 또는 국내 Baseline 대응은 확인하지 못했다.

## 7. Navigation Updater: 확인과 UNKNOWN

[기아 공식 이용 안내](https://update.kia.com/KR/KO/updateGuide/OsC7sO)는 업데이트 데이터를 준비하는 일반 흐름과 세대별 매체를 설명하고, [모델·SW 버전 검색 안내](https://update.kia.com/RU/KO/faqView/1736)는 모델명 또는 SW 버전으로 선택하는 방식을 설명한다. 표준형 5세대와 5W는 별도 항목이다. 실행·다운로드는 하지 않았고 원본 SD를 연결하지 않는다.

| 핵심 질문 | 조사 결과 |
|---|---|
| Updater가 LGK를 직접 생성하는가? | UNKNOWN. 공개 문서에서 확인하지 못함. |
| 서버의 LGK를 그대로 복사하는가? | UNKNOWN. 전송된 파일과 최종 파일을 비교하지 못함. |
| LGK 내부 해석·검증 기능이 있는가? | UNKNOWN. 일반 업데이트 절차 설명은 LGK 내부 검증 근거가 아니다. |
| 목록·LGK·ENC 관계 | 현재 SD 복제본 `.ver` 2·84·86·92·94행에서 각각의 파일명·크기가 별도 기록됨. 처리 순서·호출·무결성 알고리즘 및 내부 의존성은 UNKNOWN. |
| 차종 선택 | 공식 안내에서 모델명/SW 버전 검색 및 차종 선택 확인. 알고리즘·서버 매핑은 UNKNOWN. |
| 같은 SW의 새 지도 패키지 LGK | 가능성만 있으며 동일·변경·미포함 모두 UNKNOWN. 파일 해시 비교가 필요하다. |
| 이전 SW 공식 확보 | 과거 공지의 존재와 현재 해당 바이너리의 선택·다운로드 가능성은 다르다. 현재 이전 버전 바이너리의 공식 제공 여부 UNKNOWN. |

공식 프로그램의 설치·실행, 네트워크 관찰, 독립 출력 경로 설정 및 파일 확보는 구체적 범위·쓰기 대상·저장 공간을 먼저 검토하고 별도 승인을 받아야 한다. 새 대용량 다운로드가 필요하면 크기 미확인이며 네트워크 과금 여부도 사용자 환경에 따라 UNKNOWN. 추가 하드웨어 구매는 전제하지 않는다.

## 8. Engineering Mode 및 안전 조건

Tucson 연구자는 자기 장치에서 Engineering Mode 인증 및 별도 소프트웨어 업데이트 앱을 분석했다. 후속 연구에서 일부 Gen5의 ADB 표시 구성요소와 `amossu`를 기술했지만, 그 2020 Stinger 사례는 펌웨어 수정 후 결과다. 현재 국내 `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`에서 해당 APK·feature·서비스·권한·Root의 존재와 접근 가능성은 UNKNOWN이다.

정정(2026-11-28 STG04): 이전에 기아 정비 문서라고 표기한 [별도 화면 예시](https://static.nhtsa.gov/odi/tsbs/2022/MC-10210122-0001.pdf)는 실제로 미쓰비시 문서다. 기아 또는 국내 Gen5의 근거로 사용하지 않는다. [기아 K900 2019 서비스 문서](https://static.nhtsa.gov/odi/tsbs/2019/MC-10160619-0001.pdf)는 Dealer Mode를 언급하며 화면 표기는 Engineering Mode일 수 있어 명칭의 보편적 구분은 확인되지 않는다. 다른 차종의 정비 절차를 현재 차량에 적용하지 않는다. [gen5fw 공개 토론](https://github.com/rgerganov/gen5fw/discussions/1)에는 업데이트 후 접근이나 ADB 연결에 어려움을 보고한 사례가 있다. 국내와 해외 구성의 차이·변경 시점·패치 여부는 현재 Baseline 기준 UNKNOWN이다.

실차 테스트는 현재 승인되지 않았다. 향후 테스트 전에는 정확한 국내 버전의 소프트웨어 구성과 USB 양쪽 Host/Device·전원 역할, 데이터 및 설정 영향, 복구 경로·백업의 실제 복구 가능성, 사용자의 명시 승인 및 정차 조건이 필요하다. 일반 Host 포트 간 직접 연결을 금지한다. 현재 SD RAW는 AVN 내부 eMMC 전체 백업이 아니며 복구 수단으로 확인되지 않았다.

## 9. 비교 후보 및 우선순위

| 순위 | 후보·지역·플랫폼·버전 | 확보·예상 용량 | 연구 가치 및 동일 LGK 가능성 |
|---|---|---|---|
| 1 | 동일 국내 2020 Stinger `CKCS.S5ALC.KR`, Gen5 Standard. 현재 공지 SW `CK_20MY.KOR.SOP.061.250114.STD_H`, Map `KOR.19.47.71.000.201.0` | [기아 공식 목록](https://update.kia.com/KR/KO/updateNoticeView/software-version). 다른 지도 버전은 확인, 다른 SW 버전 제공 및 크기 UNKNOWN. 기존 SD의 데이터 총량은 약 12.63 GB이나 새 다운로드량 추정치가 아니다. | Baseline 가장 가깝다. SW 문자열이 같으므로 LGK 동일 가능성은 있으나 데이터 없이 UNKNOWN. |
| 2 | 다른 국내 Gen5 Standard: 예 2020 스토닉 `YBCS.S5ALC.KR`, `YB_CUV_20MY.KOR.SOP.061.250114.STD_H` | 같은 공식 목록. LGK 존재·크기·다운로드량 UNKNOWN. | 같은 세대 표기·SW 계열 비교 가치. 공급사·구조·호환성 불명이며 다른 차량 파일이다. |
| 3 | 해외 Gen5 Standard Tucson 2020 유럽 `TLFL.EUR.SOP.V126.220421.STD_M` | [원 저자의 2022 공개 분석](https://xakcop.com/post/hyundai-hack/); 당시 전체 약 23 GB. 과거 정확한 패키지의 현재 공식 제공 및 현재 크기 UNKNOWN. | 업데이트 처리 앱·Recovery·ADB 기능 자료가 풍부하다. 한국 LGK와 동일성은 근거 없음. 저자 글만으로도 0원·최소 저장 공간으로 비교 시작 가능. |
| 4 | Gen5W 비교: 국내 Stinger Meister `CKAS.S5BMC.KR`, `CK_PE.KOR.S5W_M.V039.001.260902` | [공식 목록](https://update.kia.com/KR/KO/updateNoticeView/software-version), 비교 파일·크기 UNKNOWN. | HUD·구조 아이디어 참고만. 세대와 버전이 달라 Standard 적용 불가. |

## 10. 경로별 평가

| 연구 경로 | 근거·가치 / 재사용 | 추가 자료·비용·안전·장애물 | 다음 검증 |
|---|---|---|---|
| 공개 해외 연구와 기존 gen5fw 소스 대조 | 기존 파일 목록·함수명·코드가 가장 구체적이며 재사용 가능; 가치 높음 | 공개 자료 열람은 추가 구매 0원·문서 크기만 사용. 지역/시스템 차이와 정확한 국내 구성 미확인. 비실행 조사로 안전 | 공개 클래스·파일 관계와 국내 메타데이터의 공통점·차이를 문서만으로 비교. |
| 동일 국내 차종 다른 버전 확보 | 차량 Baseline에 가장 가까운 실증 자료 | 이전 SW 가용성·LGK 내용·크기 UNKNOWN; 다운로드·저장 공간 및 비용은 확보 전 확인, 실행·다운로드 별도 승인. 같은 LGK일 수 있음 | 공식 제공 여부와 정확한 패키지·출력 경로 조사 후 승인 요청. |
| 다른 국내 Gen5 Standard | 같은 지역·세대의 구성 비교 | 모델 차이·호환성 UNKNOWN, 파일 용량·비용 UNKNOWN; 비차량 복제본에서만 연구 | 공개 목록·파일명부터 확인, 다운로드는 별도 승인. |
| Updater 구조 | 배포 흐름 이해 가능성 | 내부 구조는 공개 문서에서 UNKNOWN. 설치·실행은 쓰기/네트워크 위험이 있어 명시 승인과 격리 필요 | 공개 공식 설명·배포 구조를 계속 조사하고 구체적 승인 범위 작성. |
| Engineering Mode·ADB 공개 연구 | 접근에 직접적 연구 가치; 해외 사례 존재 | 국내 동일성·복구 수단·USB 역할 UNKNOWN. 실차 접근은 승인 전 금지 | 공개 자료로 버전별 기능 및 안전 전제만 비교. |
| LGK/ENC 추가 바이너리 분석 | 자체 자료와 실제 비교 가능 | 높은 엔트로피는 암호 증거가 아니고 동일 ENC가 2종뿐. 추출·복호화 별도 승인 필요 | 독립 비교 자료와 로더 근거가 생길 때 재평가. |

## 11. 사실·가설·미확인 및 완료 여부
확인된 사실: STG03-02와 현재 조사에서 ENC 4개는 고유 2종이며 LGK 직접 지원 gen5fw 경로가 확인되지 않았다. 공식 최신 목록은 같은 모델·SW 문자열과 다른 지도 버전을 제시한다. 해외 연구자는 다른 차량·지역에서 서명된 OTA와 수정 후 ADB 사례를 보고했다.

추론: 공개 분석의 앱·구성요소 이름을 먼저 교차 조사하는 경로가 추가 저장 공간과 비용이 가장 적다. 이는 국내에서 같은 기능이나 성공을 보장하지 않는다. UNKNOWN: LGK 생성/복사/해석, ENC/LGK 관계, 국내 앱·ADB/Root, 이전 버전 공식 바이너리, 동일 LGK 여부 및 복구 가능성. STG03-03A~C 조사 수행 후 리뷰 대기이며 STG03-04 이후는 미착수.
## 12. 다음 작업 제안
기존 공개 Tucson 자료의 `HKMC_SwUpdate`, `HKMC_EngineerMode`, `adb_hide`, Recovery 단서를 차량과 지역 정보가 붙은 출처 매트릭스로 정교하게 비교하는 저비용 비실행 작업을 우선 검토한다. 공식 Updater 실행·추가 다운로드 또는 복호화·실차 접속은 구체적 범위를 마련하고 별도 승인을 받는다.
