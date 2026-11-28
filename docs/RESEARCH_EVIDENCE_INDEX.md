# 연구 증거 인덱스

2026-11-28 문서 정리. 기존 보고만 연결했으며 새 펌웨어 분석이나 해시 재검증은 하지 않았다. VERIFIED_STATIC은 해당 보고서의 정적 관찰을 뜻하며 독립 재검증 또는 실제 실행 성공을 보증하지 않는다. RESEARCHER_REPORTED는 제3자 또는 기존 연구자의 보고, PARTIAL은 범위 제한, HYPOTHESIS는 미검증 설명, UNKNOWN은 미확인, INCORRECT는 정정된 주장, SUPERSEDED는 후속 결과로 대체된 판정이다. 해시는 사본 식별·무결성 비교에 한정하며 제조사 진본 인증이 아니다. 값이 기존 기록에 없거나 이 인덱스에서 확인하지 않은 경우 UNKNOWN으로 남긴다.

| 작업 / 주장 | 수준 | 출처·대상과 버전 | 근거 및 제한 |
|---|---|---|---|
| STG01 보완 B/C·13/FU: 458 파일, 357 선언 경로 크기 불일치 0, 101 미선언; 442 인덱스 차이 Spotlight 16개, CRC32 표본 5건 및 signed 표현 | VERIFIED_STATIC / PARTIAL | 국내 사용자 SD 보존 RAW, baseline은 [BASELINE](BASELINE.md); SD와 내장 시스템 빌드 일치 UNKNOWN. `stinger_sd_original.img`, 31,104,958,464 bytes, SHA-256 `d60f6847ac0af52d7c473ab004d153d5ded69d974acaea888df03cc50a9a232b` | [보완 B](STG01_SUPPLEMENT_2026-11-28_B.md), [C](STG01_SUPPLEMENT_2026-11-28_C.md), [FU](STG03_13_FOLLOWUP_REPORT.md). FAT32 reader `src/stinger_fat32_reader.py`, 파티션 오프셋 4,194,304; 결과 `analysis/stg03-13/inventory_reconcile.json`. 기존 manifest와 전체 직접 해시 비교 미완료. SD는 내장 백업 아님. |
| STG03-11: US Stinger 및 EU Tucson 비교 | VERIFIED_STATIC / PARTIAL | US `CK19.USA.SOP.V140.250506.STD_H`, EU `TLFL.EUR.SOP.V140.251023.STD_M`; 해외 비교본, 파일별 메타데이터는 로컬 manifest | [11](STG03_11_REPORT.md). updater/Engineering 등록은 본체 확보가 아니다. 해당 버전과 실제 분석 APK SW의 동일성은 미입증. |
| STG01: 해외 차량 Root 성공 | RESEARCHER_REPORTED / UNKNOWN | 캐나다 차량, 중동 펌웨어; 성공 당시 정확한 모델·SW 및 선택 이유 UNKNOWN | [교차 연구](STG01_CROSS_PLATFORM_ROOT_RESEARCH.md). 국내 적용 및 독립 재현 미검증. |
| STG03-13: PRNM 24바이트 레코드 단서, ENC 공통 32바이트 헤더, LGK 고엔트로피 | VERIFIED_STATIC / HYPOTHESIS | 국내 SD 및 EU 비교; 개별 파일 전체 해시·크기는 비공개 로컬 인덱스 참조, 여기서는 UNKNOWN | [13](STG03_13_REPORT.md), [FU](STG03_13_FOLLOWUP_REPORT.md), `analysis/stg03-13/`의 `prnm_records.py`, `enc_header.py`, `lgk_entropy.py`와 대응 JSON. 레코드 의미·IV·LGK 형식 UNKNOWN. |
| STG03-13/FU: RSA-2048 공개키 3개, SIGN PKCS#1 v1.5 SHA-256 DigestInfo 복원; 8건 후보 해시 불일치 | VERIFIED_STATIC / PARTIAL | 국내 및 유럽 SIGN, 해외 APK의 라이브러리; 개별 SIGN 크기 256 bytes, 전체 해시 UNKNOWN | [FU](STG03_13_FOLLOWUP_REPORT.md), `analysis/stg03-13/sign_verify_strict.py` 및 JSON. 초기 SIGN 성공 판정은 **INCORRECT**; 실제 서명 성공과 불일치 원인 UNKNOWN. 공개키 자체와 개인키는 다르지만 키 자료는 공개 대상에서 제외. |
| STG03-13/FU: OTP에 AES 키 저장 주장 | HYPOTHESIS / SUPERSEDED | 해외 라이브러리 문자열·심볼 | [FU](STG03_13_FOLLOWUP_REPORT.md); 문자열만으로 실제 호출·저장 증명 불가. |
| STG03-14: ARM/Thumb 디코딩 정정, AES·RSA 및 OTP 관련 구현 | VERIFIED_STATIC / PARTIAL | 해외 US Navi APK 유래 라이브러리, 정확한 SW UNKNOWN, SHA-256 `2e2af9baa9c6f373b40adec0e4923dde0ed8f1d316bdd73dc6ad23499c6de659` | [14](STG03_14_REPORT.md); 실제 호출·복호화 및 OTP 런타임 사용 UNKNOWN. 상세 근거는 로컬에 보존. |
| STG03-15: ENC → SO → SIGN 조건 → 로딩 | VERIFIED_STATIC / PARTIAL | 해외 US Navi APK, 939,572 bytes, SHA-256 `0b99fc50219e7b1a97c972bd03f37ccc4d58a2f3e2a2adb9521c7967589a8a4f`; 정확한 SW UNKNOWN | [15](STG03_15_REPORT.md); 실제 검증 성공·국내 동일성 UNKNOWN. 상세 근거는 로컬에 보존. |
| STG01 NUDL: v1.3.0 manifest-only 오프라인 빌드·mock | VERIFIED_STATIC / PARTIAL | upstream nudl 및 별도 연구 사본, 실제 국내 서버 manifest 미확보 | [오프라인 보고서](STG01_NUDL_OFFLINE_IMPLEMENTATION.md): mock 및 별도 수정 빌드 loopback HTTP; 원래 바이너리 HTTP/TLS·제조사 호환성 UNKNOWN. CLOSED_WITH_LIMITATIONS. |

재현에 필요한 스크립트·결과의 대다수는 Git 제외이며, 하드코딩된 로컬 경로와 독점 입력을 포함할 수 있다. 환경·실행 한계는 [재현성 안내](REPRODUCIBILITY.md)를 참조한다. 새 실행을 지시하는 명령이 아니며 기존 연구 재개 조건과 승인 정책이 우선한다. 제시하지 않은 도구 버전, 파일 크기·전체 SHA-256과 오프셋은 UNKNOWN이며 축약 해시를 전체 해시로 취급하지 않는다.
