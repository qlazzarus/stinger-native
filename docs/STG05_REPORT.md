# STG05 백업·복구 가능성 평가

## 1. 작업 ID
STG05A~E. 조사 결과는 사용자·ChatGPT 리뷰 대기. STG06 이후 미착수, Milestone 1 미달성.

## 2. 작업 목적
국내 Stinger `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`, `CK_20MY.KOR.0.4.531.230209.MICOM`의 백업 범위·공식 복구 근거와 향후 접근 수준을 실차 접촉 없이 평가한다.

## 3. 수행한 작업
기존 STG02~04 검증 기록과 Mac RAW 파일 메타데이터, Kia 공식 자료를 읽기 전용 조사했다. [백업 인벤토리](STG05_BACKUP_INVENTORY.md), [장애별 복구 매트릭스](STG05_RECOVERY_MATRIX.md), [접근 수준별 조건](STG05_ACCESS_SAFETY_LEVELS.md), [STG06 준비 평가](STG06_READINESS_ASSESSMENT.md)를 작성했다. 서비스센터나 연구자에 연락하지 않았다. 기존 Issue #37 재조회는 선택사항으로, 이번 조사에서 새로 조회하지 않았다.

## 4. 변경 파일
본 보고서와 위 네 문서, `tasks/STG05.md`, `tasks/STG06.md`, `SAFETY.md`, `DECISIONS.md`, `STG03_RESEARCH_BACKLOG.md`, `ROADMAP.md`, `AGENTS.md`를 갱신했다. 과거 STG05 요구사항 문서는 작성 당시 초안으로 보존한다.

## 5. 실행한 명령
`cat`, `rg`, `ls -l`로 기존 보고서·파일 메타데이터를 조회하고 공식 웹 문서를 열었다. 문서 링크와 필수 산출물을 검사했다. SD나 실차 접근, ANALYSIS_HOST 재해시, 다운로드·도구 설치·삭제는 하지 않았다.

## 6. 테스트 결과
요청된 문서 존재와 상대 링크, 매트릭스의 장애 유형 및 L0~L5 상태를 점검했다. 복원·부팅 테스트나 손상 유발은 하지 않았다.

## 7. 확인된 사실
국내 SD RAW는 Mac과 ANALYSIS_HOST 사본의 이전 검증 기록상 각 31,104,958,464 bytes, SHA-256 `d60f6847ac0af52d7c473ab004d153d5ded69d974acaea888df03cc50a9a232b`이다. 이번에는 Mac 크기·권한만 확인했다. MBR과 FAT32의 당시 구조가 기록돼 있다. 원본은 최초 쓰기 가능으로 마운트된 이력이 있으며 장치 수준 쓰기 차단 미확인 상태에서 승인된 예외 절차로 수집했다. SD 이미지는 내장 저장소 전체 백업이 아니다.

[기아 공식 버전 목록](https://update.kia.com/KR/KO/updateNoticeView/software-version)은 정확한 모델과 SW를 명시한다. 2026-11-28 조회 당시 지도 목록은 Baseline 지도와 다르며, 설치·업데이트를 제안하거나 수행한 것은 아니다. [국내 표준형 Gen5 일반 설정 설명서](https://ownersmanual.kia.com/ivi/STD_GEN5/AVNT/KOR/Korean/general.html)는 일반 SD 업데이트, 전원 차단 시 데이터 손실 가능성 및 설정 기본값 초기화를 기술한다. 해당 차종·SW의 부팅 불능 복구 성공이나 내장 백업을 증명하지 않는다.

2026-12-04 보정(로그 근거 추가): 국내 실차 Kernel Log의 cmdline에 `bootparts=0x7800000@0x0(hib),0x8800000@0x7800000(swp)`(hib 120 MiB / swp 136 MiB / 합 256 MiB), `sys.quickboot.force.disable=1`, `wrs_ss_sbdev=/dev/block/mmcblk0p11`이 확인된다(`LOG_REFERENCE`). 이는 **부팅 경로에 하이버네이션 예약 영역과 스냅샷 파티션이 관여한다는 사실**을 보여 줄 뿐, **복구 수단의 존재나 성공을 뜻하지 않는다**. 실제 예약 이행·스냅샷 사용량·여유 공간·강제 비활성 효과는 `UNVERIFIED`이며 [장애별 복구 매트릭스](STG05_RECOVERY_MATRIX.md)에 별도 행으로 등재했다. 부팅 이후 실행되는 스크립트 기반 우회는 부팅 불능 상태에서 작동하지 않으므로 **독립 물리 복구 수단으로 인정하지 않는다**.

## 8. 추론 및 가설
이중 RAW는 당시 SD 데이터 복원을 연구할 출발점이다. 실제 대체 매체의 호환·복원 성공 및 내장 저장소 복구는 별도 증거가 필요하다. 추가 장비 없는 공식 자료 검토와 기존 연구자 답변 확인이 가장 적은 시스템 영향으로 정보를 추가할 경로다. 국내 ENC는 SUPPORTED_HYPOTHESIS를 유지한다.

## 9. 미검증 사항
실차 내장 저장소 및 사용자 데이터 백업, 국내 system·Recovery·bootloader, 부팅 불능 복구·공식 센터의 소프트웨어 복원이나 교체·재설정 조건, 실제 Root 및 ADB 연결 영향은 UNKNOWN이다. 공식 업데이트의 존재는 부팅 불능 복구를 의미하지 않는다. 이번 조회는 새로운 복구 성공 사례나 내장 백업 수단을 확보하지 못했다.

## 10. 위험 및 제약
일반 화면 조작도 기록·통신 등 상태 변화를 완전히 배제할 수 없다. Engineering Mode 진입 자체의 부작용은 미확인이다. SD 포맷 및 원본 쓰기, 실차·USB·ADB 접근, 물리 UART/eMMC, 시스템 변경 및 펌웨어 재패키징을 하지 않았다. 공식 FAQ의 포맷 설명은 프로젝트 금지 범위여서 실행하지 않았다.

## 11. 완료 조건 충족 여부
STG05A~E의 조사와 매트릭스·수준별 조건·후속 단계 초안을 작성했다. **실제 복구 수단 확보와 복구 성공 검증은 미달성**이다. 전체 STG06 실차 ADB·Root 시험은 NO_GO; L0 GO, L1 CONDITIONAL_GO, L2~L5 NO_GO를 제안한다. GO는 작업 승인과 다르며 L1도 별도 검토·명시 승인 전 수행하지 않는다.

## 12. 다음 작업 제안
STG05를 리뷰한 후 [STG06 초안](tasks/STG06.md)의 오프라인 근거 조사 또는 구체적 L1 계획을 별도 심사한다. 추가 장비 없는 문서 검토가 가능하며, L2 이상은 각각의 안전·복구 근거가 확보되기 전 보류한다. 연구자·센터에 자동으로 문의하지 않는다.
