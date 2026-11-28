# STG04 국내형 적용 가능성 평가

상태: STG03 전체 완료 승인 후 STG04A~D 조사 수행, 사용자·ChatGPT 리뷰 대기. STG05는 미착수다.

## 목표와 범위
2020 국내 Stinger Baseline과 기존 Gen5 Standard 연구의 전제 조건을 공개 자료 및 기존 STG01~03 결과로만 비교한다. 실차·원본 SD·USB·ADB 접근 및 펌웨어 수정은 포함하지 않는다.

## 수행 및 결과
- A: 플랫폼, 컨테이너, 업데이트 검증, Engineering·ADB·Recovery 및 기존 사례 전제를 [근거 매트릭스](../STG04_EVIDENCE_MATRIX.md)에서 분류했다. 국내 실차의 Root 가능성은 UNKNOWN이다.
- B: 공식 문서의 메뉴 및 진단 사례를 차종·버전별 범위로 구분했다. Stinger 메뉴의 존재·부작용과 정비 복구 능력은 미확인이다.
- C: SD RAW와 내장 저장소·사용자 데이터·system·Recovery 백업을 구분하고 [STG05 복구 요구사항](../STG05_RECOVERY_REQUIREMENTS.md)을 제안했다.
- D: 여덟 접근 경로를 [비교](../STG04_ACCESS_PATH_ASSESSMENT.md)하고 공개 연구자 답변·공식 자료·국내 시스템 바이너리 조사를 우선했다. 벤치/UART/eMMC는 조건 충족과 별도 승인 전 보류다.

[종합 보고서](../STG04_REPORT.md)에 사실·가설·미검증 사항과 출처 정정을 기록했다. 이슈 #37의 답변을 기다리느라 작업을 중단하지 않았다. 리뷰와 사용자 승인 전 완료 확정하지 않는다. Milestone 1은 미달성이다.
