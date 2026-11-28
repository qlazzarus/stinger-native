# 공개 도구와 재현 범위

공개 도구는 Python 3 표준 라이브러리로 작성됐고 기존 macOS 연구 환경에서 사용됐다. 다른 OS와 Python 버전 전반은 검증되지 않았다. 제조사 이미지, APK, SO 및 SD RAW는 제공되지 않으며 적법하게 별도 확보한 사본이 필요하다. 아래 인터페이스는 차량·물리 SD 접근이나 새로운 연구를 승인하지 않는다. 비신뢰 입력의 모든 악성 사례에 대한 안전성도 입증하지 않았다.

| 도구 | 입력 및 출력 | 제한 |
|---|---|---|
| `src/stinger_fat32_reader.py` | Python API `Fat32Volume(path, partition_offset)`로 일반 이미지의 FAT32 경로·바이트 읽기 | 읽기 전용, `O_NOFOLLOW`; CLI 없음. 파티션 오프셋은 입력별 확인 필요. 전용 독립 테스트 없음. |
| `src/stinger_dex_index.py` | Python API `index_dex(data)`로 DEX bytes의 문자열·타입·메서드 인덱스 반환 | 제한된 정적 분석이며 파일 실행이나 모든 명령 해석이 아님. |
| `src/stinger_sparse_reader.py` | `python3 src/stinger_sparse_reader.py INPUT NEW_OUTPUT`은 sparse 사본을 새 일반 파일로 변환하고 논리 크기 출력 | 최대 출력 2 GiB, 출력이 이미 존재하면 실패. 체크섬은 검증하지 않으며 오류 시 부분 출력이 남을 수 있다. |

합성 입력 기반 독립 테스트는 `python3 -m unittest discover -s tests`로 실행한다. FAT32 전용 테스트는 없다. 역사적 STG03-13 감사의 37개 스크립트는 로컬 비공개 자료다. 그중 무인자 대상 29개에서 28개 성공·1개 시간 초과, 8개는 인자가 필요했다. `compileall`은 문법 검증이지 동작 검증이 아니다. [후속 보고서](STG03_13_FOLLOWUP_REPORT.md).

과거 보고서가 언급하는 다른 스크립트·출력은 역사적 로컬 기록으로, 공개 저장소에 포함되거나 실행 가능하다는 뜻이 아니다. 로컬 증거 및 백업은 Git으로 복원되지 않는다. SHA-256은 보존 사본 식별 수단이며 제조사 진본 인증이 아니다. `PROJECT_ROOT`, `LOCAL_ARTIFACT_DIR`, `LOCAL_BACKUP_DIR`, `UPSTREAM_DIR`, `ANALYSIS_HOST`는 익명화된 환경 표기다. 실제 경로 및 호스트 값이 아니다.
