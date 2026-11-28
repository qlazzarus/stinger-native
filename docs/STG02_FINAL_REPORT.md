# STG02 최종 보고서 — 완료 승인

## 1. 작업 ID
STG02-01~09, 보고일 2026-11-27. 01~06은 사용자와 ChatGPT 완료 승인, 07~09 조사·보고 수행. STG02 전체 완료 및 STG03-01 착수는 승인되었고 STG03-02 이후는 승인 대기다.
## 2. 작업 목적
차량 SD의 안전한 보존 및 동일 버전 메타데이터 비교, 외부 연구의 호환성 확인과 후속 분석 설계.
## 3. 수행한 작업
사용자가 확인한 순정 SD를 승인된 예외 절차로 RAW 수집, 장치와 이미지의 크기·SHA-256을 대조하고 원본을 안전 분리했다. RAW 읽기 전용 이미지에서 전체 파일을 작업 복제본에 추출해 각각 해시·크기를 검증했다. 두 외부 저장소를 복제하여 소스·이력과 기술 문서를 조사하고 도구 설계와 후속 로드맵을 작성했다. 비교 Gen5W 저장소는 README·공개 메타데이터만 살폈다. 펌웨어·외부 도구는 실행하지 않았다.
## 4. 변경 파일
`docs/STG01_RESEARCH.md`, `docs/STG02_FINAL_REPORT.md`, `docs/UPSTREAM_COMPATIBILITY.md`, `docs/ANALYSIS_TOOL_DESIGN.md`, `docs/tasks/STG03.md`, `docs/DECISIONS.md`, `ROADMAP.md`. 외부 복제는 Git 제외 `upstream/`. 이전 단계의 로컬 `manifest/`, `evidence/`, `firmware/`는 Git 제외. 대화의 일본어 문장은 본 한국어 보고서로 정정한다. 문서 내 일본어 문장 검색에서 결과가 없었다.
## 5. 실행한 명령
이번 세션 `git clone` 두 건은 일반 샌드박스에서 DNS 실패(각 종료 128), 네트워크 권한 확장 후 성공(각 0). `git rev-parse`, `git branch`, `git tag`, `git log`, `rg`, `nl`, `sed`, `cat`으로 두 소스 및 이력 조회; `git ls-remote` 및 공개 GitHub API로 비교 저장소와 릴리스·이슈 조회; 웹으로 기술 문서 확인. 외부 코드 실행 없음. 문서 생성 및 검사 명령 0; 일본어 검색은 결과 없음. 일부 읽기 전용 복합 조회는 전체 명령 종료만 기록되었으며 파이프 구성 요소별 코드는 별도 기록되지 않았다. 이전 단계에서도 일부 보조 명령의 종료 코드가 빠진 경미한 절차상 결함이 있었으며 향후 모든 구성 요소의 종료 상태를 기록한다. 수집 명령의 정확한 종료 코드는 미기록이며 0으로 주장하지 않는다.
## 6. 테스트 결과
RAW 31,104,958,464 bytes, SHA-256 `d60f6847ac0af52d7c473ab004d153d5ded69d974acaea888df03cc50a9a232b`, `-r--------`. 장치와 이미지 해시 및 작업 전후 이미지 해시 일치. 파일 458개, 디렉터리 67개, 합계 12,631,547,361 bytes; 이미지 내 파일과 추출본 해시 불일치 0. 최초 인벤토리 형식 설명 인코딩 오류 4건은 항목 재수집·해시 대조로 해결했다. 명령 출력 수집과 작업 내역은 [인벤토리 보고서](STG02_FIRMWARE_INVENTORY.md), 수집 보고서 (`evidence/acquisition_report.md`, 로컬 비공개)에 기록했다.
## 7. 확인된 사실

### Baseline
| 항목 | 결과 | 근거 문자열 |
|---|---|---|
| Model | UNKNOWN | 정확한 `CKCS.S5ALC.KR` 확인되지 않음 |
| SW | MATCH | `swversion/swversion.info`: `CK_20MY.KOR.SOP.061.250114.STD_H` |
| MICOM | UNKNOWN | `CK_20MY.KOR.0.4.531.230209.MICOM` 확인되지 않음 |
| Navigation App | MATCH | `BIN/G40/Navi_Version_New.txt`: `STD5L.KOR.KIA.251021.0fed0ad` |
| Map | MATCH | `DATA/NATION/KOR/MapDataVersion.bin`: `KOR.18.49.69.000.201.0` |
| MON | UNKNOWN | `01.30` 확인되지 않음 |
| 화면 날짜 | UNKNOWN | `2025.05.16` 확인되지 않음 |

MATCH는 문자열에만 적용하며 실차 바이너리 동일성은 증명하지 않는다.

### 주요 파일 및 기존 도구
`upgrade.lgk` 1,741,294,433 bytes는 `.ver`에 기재된 업데이트 파일 후보이나 내부는 UNKNOWN. `BIN/G40/libExSLNavi.enc` 48,783,584 bytes, `libExSLAndroidJNI.enc` 485,024 bytes, `HKMC_Navi_LCN.apk` 0 bytes. ZIP 후보를 찾지 못했으며 독립 `boot.img`, `recovery.img`, `system.ext4`, `lk.rom`, `partition.dat`도 확인되지 않았다. 불투명 LGK 내부에 이들이 없다는 뜻은 아니다.

[gen5fw 고정 커밋](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/gen5.py#L11-L21)은 특정 `encrypt_*` Recovery 파일 집합과 디렉터리 입력을 가정하며 LGK 직접 입력 경로를 확인하지 못했다. `decrypt`도 출력 파일을 생성한다. AES-CBC 및 고정 partition/offset은 해당 도구의 형식에 관한 것으로 LGK에 적용할 증거가 아니다. [iGAS 코드](https://github.com/atawi44/hyundai-igas-firmware-tools/blob/6396e8b8ea512533cf2b6c43587c89fb2a3c4982/hyundai_crack.py#L49-L70)는 `update_package.zip`과 `otacerts.zip` 등 ZIP 구조를 가정하고 Windows 실행 파일·출력 파일을 사용한다. LGK 직접 지원 및 국내형 호환성은 UNKNOWN. 조회한 외부 연구에서 LGK 구조 또는 LGK 추출 오픈소스는 확인되지 않았으나 존재하지 않는다는 증거는 아니다. 세부 소스 위치·의존성·이슈·지역 가정은 [호환성 보고](UPSTREAM_COMPATIBILITY.md)에 있다.

`gen5fw`의 CRC32 읽기와 iGAS ZIP 목록 조회는 참고 가능하나 기존 전체 도구는 쓰기·실행 기능이 섞여 있고, 이전 임시 복사 코드는 오류 처리와 경로 안전성 개선이 필요하다. 신규 도구를 당장 구현하지 않는다. macOS ARM64는 현재 수집·파일 조회 및 향후 이식성 검증, ANALYSIS_HOST Fedora는 승인 후 격리된 Linux 전용 분석의 잠정 후보이며 현재 접속·설정 변경하지 않았다. 실제 플랫폼 호환성과 환경은 미검증이다.
## 8. 추론 및 가설
대형 LGK는 업데이트 파일 후보지만 완전한 Android 시스템이나 Recovery를 포함하는지 모른다. Standard와 Gen5W, 국내형과 해외 샘플을 동등하게 취급할 근거가 없다.
## 9. 미검증 사항
LGK 내부 구조·암호·압축·내용, 동일 버전 전체 시스템 펌웨어 확보 여부, 제조사 서명, Model/MICOM/MON/화면 날짜, 실차 내부 바이너리 동일성, gen5fw 호환성 및 복구 가능성은 UNKNOWN. LGK 지원 오픈소스의 존재 여부도 포괄적으로 증명하지 못했다.
## 10. 위험 및 제약
SD는 초기에 쓰기 가능으로 마운트되었고 물리 LOCK의 강제가 확인되지 않았다. 이 이력을 부정하지 않는다. 예외 승인을 받아 언마운트 상태에서 읽기 전용 수집했다. SHA-256은 복제 무결성이며 제조사 서명은 아니다. 비교 프로젝트의 실차 설치 관련 보고는 이 차량에서의 안전성 근거가 아니다. 원본 SD와 RAW 파일 변경, 펌웨어 생성·재패키징·설치 및 실차 접근은 금지다.
## 11. 완료 조건 충족 여부
STG02의 SD 수집·인벤토리·비교·외부 조사·설계·최종 보고는 수행했고 전체 단계는 사용자 및 ChatGPT의 완료 승인을 받았다. **동일 버전 전체 시스템 펌웨어 확보는 UNKNOWN**이므로 Milestone 1은 미달성이다. 분석 도구는 설계만 했다.
## 12. 다음 작업 제안
[STG03 잠정 명세](tasks/STG03.md)를 리뷰한다. 승인 후 복제본에서 LGK의 비파괴 헤더·형식 식별을 시작하고 결과에 맞춰 기존 도구의 재사용을 평가한다. 복호화·추출 등 후속 작업은 승인 범위를 별도로 확인한다. 실차에 연결하지 않는다.
