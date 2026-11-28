# STG03-04A~C 조사 및 확보 준비 — 리뷰 대기

## 1. 작업 ID
STG03-04A~C (2026-11-27). STG03-01~03 완료 승인, 이 조사는 착수 승인. Milestone 1 미달성.
## 2. 작업 목적
이미 설치된 공식 Navigation Updater 환경, 비교 펌웨어 후보·저장 공간 및 Engineering Mode 안전 계획을 실제 확인 가능한 범위에서 조사한다.
## 3. 수행한 작업
기아·현대 공식 사이트와 앱 메타데이터·코드 서명·Rosetta 영수증·설정 경로·공간을 읽기 전용으로 조회했다. 앱·설치 프로그램은 실행하지 않았고 원본 SD 접근, 대용량 다운로드·ANALYSIS_HOST 접속·실차 접근은 수행하지 않았다.
## 4. 변경 파일
`docs/STG03_04_REPORT.md`, `docs/COMPARISON_FIRMWARE_PLAN.md`, `docs/NAVIGATION_UPDATER_RESEARCH.md`, `docs/ENGINEERING_MODE_SAFETY.md`, `docs/tasks/STG03.md`, `docs/DECISIONS.md`, `ROADMAP.md`, `AGENTS.md`.
## 5. 실행한 명령
`df -k/-h`, `sw_vers`, `uname -m`, `ls`, `find`, `du`, `plutil`, `file`, `codesign`, `pkgutil`, `xattr`, Python 설정 키 조회 및 웹 공식 문서 조회. 최초 앱 번들의 `codesign --verify --deep --strict`는 기본 샌드박스에서 종료 1(Authority unavailable). 권한 확장 후 같은 deep strict 검사 종료 0이며 설치 앱의 서명자는 Hyundai Autoever Corp. 설치 파일 앱의 deep strict 검사도 최초 권한 확장 조회에서 0; 나중 동일 경로 재확인 때 해당 설치 파일이 없어 1. 읽기 전용 검색의 미존재 패턴·디렉터리 조회도 1을 반환했으며 설치나 삭제를 하지 않았다.
## 6. 테스트 결과
설치 앱 실행 파일 x86_64, 버전 261.119.0.217, Apple silicon에서 Rosetta 필요. Rosetta 설치 영수증 및 디렉터리 존재, 앱 실행은 미검증. 앱 서명 전체 무결성 검사 권한 확장 후 통과(0). 설치 ZIP 최초 관찰 194,461,664 bytes, 설치 앱 2.2.6.7, Developer ID Hyundai Autoever Corp. (T3GEGFELBD), 서명 검증 0. 이후 ZIP/설치 앱은 기존 Downloads 경로에서 보이지 않았다; 위치·이유 UNKNOWN. 설치 앱의 출처 URL 및 공식 최신 파일과의 동일성은 미검증이다.
## 7. 확인된 사실
macOS 26.5.2 ARM64, 앱 `/Applications/Navigation Updater.app`, 보조 설치 경로 `LOCAL_ARTIFACT_DIR/Navigation Updater`, 설정 `LOCAL_ARTIFACT_DIR/Updater-settings/nau.ini`. 설정상 `storagefolder=LOCAL_BACKUP_DIR`; 디렉터리는 조회 시 없었다. 그 값이 실제 향후 저장 위치라는 보장은 없다. 설치 관리 로그는 확인했으나 내부 설정·캐시·실행 로그의 실제 사용처는 미확인. [기아 공식 가이드](https://update.kia.com/KR/KO/updateGuide/OsC7sO)는 저장 위치를 선택하는 흐름을 설명하지만 특정 경로와 네트워크 경로 지원은 미확인.

마지막 `df -k` 가용 41,554,700 KiB = 42,552,012,800 bytes(약 39.63 GiB). 이전 RAW·추출본은 그대로 둔다. 가용 용량은 변한다. 비교 자료 실제 다운로드 크기 D, 압축 해제 X, 작업 복사 W, 임시 T 및 결과 R은 UNKNOWN. 필요량은 D+X+W+T+R+운영 여유 10 GiB; 동일 데이터를 중복 계산하지 않는다. 예시 D=X=W=23 GB, T=R=0이면 약 79.74 GB가 필요하므로 현재 가용보다 약 37.19 GB 부족. 23 GB는 기존 해외 사례일 뿐 현재 후보의 예상량이 아니다.

### 비교 후보
| 후보 | 공식 표기 | 상태 |
|---|---|---|
| A 국내 2020 Stinger | `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`, Map `KOR.19.47.71.000.201.0` | 동일 모델·SW 문자열, 다른 지도 버전. LGK 동일 여부·낱개 파일·다운로드 크기 UNKNOWN. 최우선. |
| B 국내 2020 Stonic | `YBCS.S5ALC.KR`, `YB_CUV_20MY.KOR.SOP.061.250114.STD_H`, 같은 지도 버전 | 같은 Gen5 표기, 다른 차종. 패키지 구조·크기 UNKNOWN. |
| C 유럽 Tucson TLe FL | `TLCS.S5AMN.EU`, `TLFL.EUR.SOP.V140.251023.STD_M`, `EUR.19.45.60.021.321.5` | 기존에 연구된 2022 V126 버전과 다름. 정확한 과거 연구본의 현재 공식 가용성 UNKNOWN. |
| D 미국 2020 Stinger | `CKBS.S5AMC.US`, `CK19.USA.SOP.V140.250506.STD_H`, `NAM.19.45.67.021.302.0` | gen5fw 사례의 캐나다 차량·중동 펌웨어와 동일 자료 아님. 그 사례의 정확한 버전·확보 여부 UNKNOWN. |

A/B [기아 국내 목록](https://update.kia.com/KR/KO/updateNoticeView/software-version), C [현대 EU 목록](https://update.hyundai.com/EU/EN/updateNoticeView/software-version), D [기아 미국 목록](https://update.kia.com/US/EN/updateNoticeView/software-version). 전 후보의 실제 제공 파일, LGK·encrypt_* 여부, 낱개 선택 및 크기는 UNKNOWN. 공식 목록만으로 다운로드가 보장되지는 않는다.
## 8. 추론 및 가설
후보 A는 동일 차량에 가장 가까우나 같은 SW 문자열이므로 현재 LGK와 중복될 수도 있다. Updater가 저장 위치를 제공한다는 공식 문서와 로컬 설정은 확인했지만 임의 프로젝트 경로의 지원은 미확인이다. 실제 크기 또는 공간이 부족하면 ANALYSIS_HOST을 보관 후보로 검토하되 여유 공간·접속·전송·쓰기 방식은 아직 UNKNOWN이다.
## 9. 미검증 사항
Updater 실제 실행·자동 업데이트·GUI 모델 선택·정확한 다운로드 용량·임시 및 로그 경로·임의/네트워크 경로 지원, 이전 SW 버전 공식 가용성, LGK 중복·내부 구조, AVN Recovery. 사용자 컴퓨터의 데이터는 그대로 유지한다.
## 10. 위험 및 제약
앱 구동은 설정·로그·네트워크 접근을 수반할 수 있다. GUI가 다운로드·포맷·삭제 또는 자동 업데이트를 시작하려 하면 중단한다. 현재 실차 Level 2 이상은 승인되지 않았고 Level 1도 기존 금지에 따라 별도 승인 필요하다. Engineering Mode 진입과 설정 변경은 구분되지만 단순 관찰도 영향 미검증. SD RAW는 eMMC 복구 수단이 아니다. 자세한 [안전 계획](ENGINEERING_MODE_SAFETY.md)을 따른다.
## 11. 완료 조건 충족 여부
조사와 실행 준비 수행, 사용자 및 ChatGPT 리뷰 대기. 대용량 확보가 가능한 정확한 크기·저장 경로는 실제 GUI 조회 전 UNKNOWN이므로 다운로드를 승인받거나 수행할 구체 조건은 아직 확정되지 않았다.
## 12. 다음 작업 제안
실행 별도 승인 시 원본 SD가 없는 상태로 서명 확인된 Updater를 실행해 국내 `CKCS.S5ALC.KR` 후보의 GUI 화면에서 모델·SW·지도·실제 용량·선택 가능한 저장 경로 및 자동 시작 여부를 확인하되 다운로드 확정 전에 중단한다. 공식 웹 [내 차 맞춤 조회](https://update.kia.com/KR/KO/Main)에서 모델 선택 및 다운로드 버튼은 설치 앱을 실행할 수 있으므로 이 역시 승인 전 누르지 않는다. 저장 위치 후보는 `firmware/reference/kia_ckcs_2026_10/`이며 UI가 지원하는지는 미확인; 현재 설정은 `LOCAL_BACKUP_DIR`다. 후보별 실제 용량·사용 가능 경로와 공간 산식을 제시한 뒤 대용량 다운로드를 별도 승인받는다. 네트워크 경로를 지원하지 않거나 공간이 부족하면 ANALYSIS_HOST은 사용자 승인 후에만 별도 조사한다.
