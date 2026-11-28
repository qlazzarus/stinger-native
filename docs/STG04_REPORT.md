# STG04 국내형 적용 가능성 평가

## 1. 작업 ID
STG04A~D. 조사 결과는 사용자·ChatGPT 리뷰 대기이며 STG05는 미착수다.

## 2. 작업 목적
국내 2020 Kia Stinger 3.3 GT RWD의 기존 Gen5 연구 적용 전제, 진단 경로 및 복구 가능성을 실차 접근 없이 평가한다. 기준은 Model `CKCS.S5ALC.KR`, SW `CK_20MY.KOR.SOP.061.250114.STD_H`, MICOM `CK_20MY.KOR.0.4.531.230209.MICOM`, Navigation `STD5L.KOR.KIA.251021.0fed0ad`, MON `01.30`이다.

## 3. 수행한 작업
STG01~03 보고서와 공개 연구를 대조해 [근거 매트릭스](STG04_EVIDENCE_MATRIX.md), [접근 경로 평가](STG04_ACCESS_PATH_ASSESSMENT.md), [복구 요구사항](STG05_RECOVERY_REQUIREMENTS.md)을 작성했다. 기존 연구자 문의 [Issue #37](https://github.com/rgerganov/gen5fw/issues/37)은 2026-11-28 02:12 UTC 이후 조회 당시 공개 상태이며 답변 0개였다. 게시자와 게시 경위는 추정하지 않는다. 기존 문의 초안은 보존했으며 새 문의·회신을 게시하지 않았다.

## 4. 변경 파일
본 보고서와 위 세 문서, `tasks/STG04.md`, `tasks/STG05.md`, `STG03_RESEARCH_BACKLOG.md`, `UPSTREAM_COMPATIBILITY.md`, `DECISIONS.md`, `ROADMAP.md`, `AGENTS.md`, `STG03_03_REPORT.md`를 갱신했다. 마지막 파일에는 과거 공식 문서의 제조사 오기를 정정했다.

## 5. 실행한 명령
기존 보고서와 로드맵에 대해 `rg`, `cat` 및 파일 목록 조회를 수행하고, 공식·공개 자료와 GitHub 이슈를 읽기 전용으로 조회했다. Markdown 문서와 내부 링크를 검사했다. 차량·SD·펌웨어 실행 파일은 접근하거나 실행하지 않았다.

## 6. 테스트 결과
문서의 상대 경로 링크와 산출물 존재 여부를 확인했다. 신규 분석기 개발이나 펌웨어의 실행·복호화·서명 검증은 수행하지 않았으므로 이에 관한 실행 테스트는 없다.

## 7. 확인된 사실
- STG03 자료에서 국내 LGK와 해외 ZIP은 각각 확보된 주 업데이트 컨테이너의 외부 형식이 다르다. 이는 내부 구성 전체가 다르다는 증명이 아니다.
- 해외 공개 연구의 Stinger 성공 사례는 존재하나 정확한 성공 펌웨어 버전은 미확인이다. `CK19.CAN.0000.V133.221006`은 소스 주석 예제이며 성공 버전으로 확인되지 않았다. 유럽 V140은 연구 대상 V126과 다르다.
- 해외 자료의 userdata·cache는 배포 이미지에 들어 있는 앱 등록 단서다. 실제 차량 상태나 HKMC_SwUpdate·HKMC_EngineerMode APK 본체 확보를 의미하지 않는다. system·Recovery 본체도 미확보다.
- 미국형 gen5fw 판정 `PARTIALLY_COMPATIBLE`은 확인한 외부 컨테이너 수준에 한정되며 복호화 호환성은 미검증이다. 국내 ENC 연관성은 기존 `SUPPORTED_HYPOTHESIS`를 유지한다.
- SD RAW 이중 백업은 확인된 SD 자료의 보존 수단이지 AVN 내장 저장소의 백업이나 부팅 불능 복구 수단이 아니다.
- 과거 [STG03-03 보고서](STG03_03_REPORT.md)가 Kia로 설명한 NHTSA 문서는 Mitsubishi Outlander 문서다. 국내 Kia 적용 근거로 사용할 수 없어 정정했다. 별도 [Kia K900 기술 공지](https://static.nhtsa.gov/odi/tsbs/2019/MC-10160619-0001.pdf)는 메뉴 명칭 및 초기화 기능의 사례이지만 Stinger에 그대로 적용할 수 없다.
- Kia의 [국내 Gen5 UVO 설명](https://ownersmanual.kia.com/ivi/STD_GEN5/AVNT/KOR/Korean/introductionofuvoservice.html)은 차량 진단 서비스를 설명하지만 AVN 저장소 전체 백업이나 Recovery를 증명하지 않는다.

## 8. 추론 및 가설
기존 연구자 답변, 국내형 시스템 바이너리, 공식 서비스 정보의 순서로 추가 근거를 확보하는 것이 비용과 실차 상태 변경을 최소화하는 유력한 경로다. 동세대·동차종 또는 같은 파일명만으로 해외 루팅 절차가 국내 Baseline에 호환된다고 볼 수 없다. ENC 가설은 Root 접근의 입증이 아니다.

## 9. 미검증 사항
국내 Baseline의 실제 Android/Linux 구성, Engineering 및 Dealer 메뉴의 존재·권한·진입 효과, ADB 상태, 업데이트 인증 및 LGK 내부, 내장 저장소 접근, system·Recovery, 공식 서비스 복구 범위, 부팅 불능 복구와 실제 Root 접근은 UNKNOWN이다. 해외 성공 사례의 정확한 SW 버전 및 동일한 연구 자료의 확보 가능성도 미확인이다. 공식 업데이트의 존재는 벽돌 복구 성공의 증거가 아니다.

## 10. 위험 및 제약
메뉴 조회로 보이는 조작도 상태 기록·설정 변경을 일으킬 가능성을 배제할 근거가 없다. 실차 메뉴 진입, USB·ADB 연결, 업데이트 설치 및 설정 변경은 승인 범위 밖이다. UART/eMMC는 분해·장비·전기적 손상 및 내장 데이터 손실 위험이 있어 별도 복구 근거와 승인 전 보류한다. 새 자료 없이 ENC·LGK 단순 스캔·ZIP 암호 추측·snapshot 반복 또는 추가 해외 펌웨어 다운로드를 하지 않는다.

## 11. 완료 조건 충족 여부
STG04A~D의 근거 분류, 진단 및 복구 전제 정리, 여덟 경로 비교와 STG05 완료 기준 제안을 수행했다. 국내형 적용 가능성 및 복구 가능성은 입증되지 않았으며 이를 조사 결과로 남긴다. STG04 단계 완료는 사용자 리뷰 및 승인 대기다. STG00~03은 승인 완료, STG05 이후 미착수, Milestone 1 미달성이다.

## 12. 다음 작업 제안
이슈 답변을 기다리는 동안 공개·공식 자료의 읽기 전용 검토를 우선한다. 별도 승인 후 STG05에서 실제 백업·복구 방법의 증거와 미충족 조건을 조사한다. 실차 작업의 승인이나 실행은 포함하지 않는다. 단계 범위와 판단 기준은 [STG05 초안](tasks/STG05.md)을 따른다.
