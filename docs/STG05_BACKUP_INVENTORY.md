# STG05 기존 백업 자산

2026-11-28 문서와 Mac 파일 메타데이터 기준. 이번 작업에서 SD·차량·ANALYSIS_HOST 파일을 다시 읽거나 RAW 전체를 재해시하지 않았다. ANALYSIS_HOST 상태는 과거 검증 기록이며 현재 독립 재확인은 아니다.

| 자산 | 위치와 이전 검증 | 범위 및 한계 |
|---|---|---|
| 국내 SD RAW Mac | `firmware/original/stinger_sd_original.img`; 이번 `stat` 31,104,958,464 bytes, 권한 400. 기존 SHA-256 `d60f6847ac0af52d7c473ab004d153d5ded69d974acaea888df03cc50a9a232b` | SD 장치의 수집 시점 바이트 복제본. 현재 해시 미재검증, 제조사 서명 아님. |
| 국내 SD RAW ANALYSIS_HOST | `LOCAL_ARTIFACT_DIR/original/stinger_sd_original.img`; [STG03 최종](STG03_FINAL_REPORT.md) 기록상 같은 크기·해시·권한 400 | 별도 호스트의 사본. 이번 접속·해시 확인 없음; 물리 저장장치 독립성 및 현재 상태는 이전 기록 범위만. |
| 국내 SD 추출본 | `LOCAL_ARTIFACT_DIR/working/sd_files/`; 기록상 파일 458개, 디렉터리 67개, 파일 합 12,631,547,361 bytes | 당시 전수 크기·SHA 비교 완료; Mac 추출본은 이전 승인 절차에서 삭제. 실차 사용자 데이터 또는 내장 영역 아님. |
| manifest·분석 결과 | 프로젝트 기록 및 ANALYSIS_HOST 연구 경로 | 파일별 비교 증거; 백업 대상의 완전한 기능 복구 자체는 증명하지 않음. |
| 실차 내장 저장소·userdata | 없음 | 실제 내장 영역, 사용자 설정·계정·지도 사용 이력 등의 백업 없음. 해외 펌웨어 userdata는 실차 백업이 아님. |
| 국내 system·Recovery·bootloader | 해당 이미지/백업 없음 | 국내 버전 일치 여부, 서명·장치 결합, 복구 도구와 복원 가능성 UNKNOWN. |

[STG02 최종](STG02_FINAL_REPORT.md)과 [파일 인벤토리](STG02_FIRMWARE_INVENTORY.md)에 원본과 RAW 해시 일치 및 읽기 전용 이미지 분석 기록이 있다. 원본 SD는 최초 쓰기 가능 마운트된 이력이 있고 장치 수준 쓰기 차단은 확인되지 않았다. 이후 사용자 승인 예외 절차로 언마운트 상태 읽기 전용 수집했다. 따라서 최초 연결 이전의 원본 상태를 보증할 수 없다.

RAW는 MBR, FAT32 단일 파티션으로 기록됐다: 오프셋 4,194,304 bytes, 파티션 크기 31,100,764,160 bytes. 복제본으로 당시 SD 파티션과 파일을 분석하거나 향후 별도 승인된 매체에 복구 가능성을 검토할 기반은 있으나, **실제 카드 작성·부팅·차량 호환 복원은 검증하지 않았다**. 하드웨어 결합, 매체 크기, SD 손상 이후의 사용자 데이터, 내부 저장소는 RAW만으로 복원된다고 주장할 수 없다.
