# 공개 도구와 재현 범위

## Git 제외 연구 자산 동기화

`scripts/research-asset-sync.sh`는 SSH를 통해 Git 제외 연구 자료와 미커밋 파일 사본을 비공개 서버에 보관한다. `push`는 서버 전용 파일을 삭제하지 않고 덮어쓸 이전 파일을 버전 디렉터리에 보존한다. `restore`는 기존 로컬 파일을 덮어쓰지 않으며, `restore-large`는 별도 보존 중인 국내 RAW와 유럽 펌웨어를 복원한다. 세 명령은 기본적으로 미리보기이며 `--apply`를 추가해야 실제 전송한다. 삭제·Git 스테이징 상태나 변경 파일의 양방향 자동 병합 및 동시 편집 충돌 해결은 제공하지 않는다.

서버 주소·SSH 설정과 각 자료의 실제 경로는 Git 제외 `private-research/RESEARCH_ASSET_LOCATIONS.md` 및 `private-research/SYNC_SETUP.md`를 따른다. 다른 PC에는 SSH 접근 권한이 별도로 필요하며 개인 키를 Git이나 동기화 디렉터리에 넣지 않는다. 대용량 원본의 복원 전 여유 공간과 기존 manifest를 확인하고 복원 후 해시를 대조한다. K3의 서버 전용 이미지와 분석 자료도 해당 위치 문서에서 확인한다.

`firmware/working/` 이외의 `firmware/`는 자동 push 대상이 아니다. 새 펌웨어 자료나 기존 원본의 변경은 별도로 보존·검증해야 한다. 복원 시 기존 로컬 파일은 건너뛰므로 양쪽에서 수정된 파일은 별도 비교해야 한다.

대용량 펌웨어, 이미지 및 전체 분석 출력은 BC250을 기본 보관·분석 위치로 사용하고, Mac에는 문서·도구·manifest와 필요한 소형 표본을 유지한다. 서버에서 바로 분석할 때는 기존 검증 증거와 분리된 작업 디렉터리를 사용한다. `restore`는 K3 원본 ZIP을 제외한 동기화 자료를 가져오므로 저장 공간이 부족한 PC에서는 실행 전 미리보기를 확인하고 필요한 파일만 선택해 가져온다. `restore-large`는 국내 RAW와 유럽 펌웨어를 모두 복원하므로 평상시에는 실행하지 않는다. BC250의 단일 사본을 독립 백업으로 간주하지 않으며 원본 및 기존 백업의 제거는 별도 보존 정책을 따른다.

공개 도구는 Python 3 표준 라이브러리로 작성됐고 기존 macOS 연구 환경에서 사용됐다. 다른 OS와 Python 버전 전반은 검증되지 않았다. 제조사 이미지, APK, SO 및 SD RAW는 제공되지 않으며 적법하게 별도 확보한 사본이 필요하다. 아래 인터페이스는 차량·물리 SD 접근이나 새로운 연구를 승인하지 않는다. 비신뢰 입력의 모든 악성 사례에 대한 안전성도 입증하지 않았다.

| 도구 | 입력 및 출력 | 제한 |
|---|---|---|
| `src/stinger_fat32_reader.py` | Python API `Fat32Volume(path, partition_offset)`로 일반 이미지의 FAT32 경로·바이트 읽기 | 읽기 전용, `O_NOFOLLOW`; CLI 없음. 파티션 오프셋은 입력별 확인 필요. 전용 독립 테스트 없음. |
| `src/stinger_dex_index.py` | Python API `index_dex(data)`로 DEX bytes의 문자열·타입·메서드 인덱스 반환 | 제한된 정적 분석이며 파일 실행이나 모든 명령 해석이 아님. |
| `src/stinger_sparse_reader.py` | `python3 src/stinger_sparse_reader.py INPUT NEW_OUTPUT`은 sparse 사본을 새 일반 파일로 변환하고 논리 크기 출력 | 최대 출력 2 GiB, 출력이 이미 존재하면 실패. 체크섬은 검증하지 않으며 오류 시 부분 출력이 남을 수 있다. |

합성 입력 기반 독립 테스트는 `python3 -m unittest discover -s tests`로 실행한다. FAT32 전용 테스트는 없다. 역사적 STG03-13 감사의 37개 스크립트는 로컬 비공개 자료다. 그중 무인자 대상 29개에서 28개 성공·1개 시간 초과, 8개는 인자가 필요했다. `compileall`은 문법 검증이지 동작 검증이 아니다. [후속 보고서](STG03_13_FOLLOWUP_REPORT.md).

과거 보고서가 언급하는 다른 스크립트·출력은 역사적 로컬 기록으로, 공개 저장소에 포함되거나 실행 가능하다는 뜻이 아니다. 로컬 증거 및 백업은 Git으로 복원되지 않는다. SHA-256은 보존 사본 식별 수단이며 제조사 진본 인증이 아니다. `PROJECT_ROOT`, `LOCAL_ARTIFACT_DIR`, `LOCAL_BACKUP_DIR`, `UPSTREAM_DIR`, `ANALYSIS_HOST`는 익명화된 환경 표기다. 실제 경로 및 호스트 값이 아니다.
