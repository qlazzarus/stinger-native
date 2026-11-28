# STG03-14 — 해외 Gen5 네이티브 처리 구조 정적 분석

> APPROVED / COMPLETED_WITH_LIMITATIONS. 이 공개 요약은 불필요한 구현 상세를 줄인 것이다. Detailed supporting evidence is retained locally and is not distributed with this repository. 공개 범위 조정은 연구 결과의 철회가 아니다.

해외 US Navi APK에서 추출된 네이티브 라이브러리의 정적 분석을 기존 기록에서 검토했다. 정확한 US SW 버전은 UNKNOWN이며, 해당 자료를 국내형에 대입하지 않는다. 분석 대상 라이브러리의 기록된 SHA-256은 `2e2af9baa9c6f373b40adec0e4923dde0ed8f1d316bdd73dc6ad23499c6de659`이다. 해시는 자료 식별에 사용하며 제조사 진본을 보증하지 않는다.

기존 전체 디스어셈블에서 ARM과 Thumb 모드를 혼용하여 잘못된 명령이 생성된 원인을 식별했고, 검증된 Thumb 함수 구간을 별도로 정적 분석했다. AES 파일 복호화 구현, 파일 기반 키 로드 구현, 하드웨어 cipher 접근 구현, SHA-256 및 RSA 서명 검증 구현이 식별됐다. 실제 실행과 처리 성공은 검증하지 않았다.

OTP 관련 구현이 식별됐으나 분석 범위에서 직접 호출 참조는 확인되지 않았다. **실제 런타임 사용 여부는 UNKNOWN**이다. 과거 완료 조건의 ‘OTP 미사용 확인’이라는 표현은 잘못되었으며 이 문장으로 정정한다. ‘OTP에 AES 키가 저장된다’는 이전 가설도 입증되지 않았다.

[STG03-13 후속](STG03_13_FOLLOWUP_REPORT.md)에서 SIGN 8건의 후보 해시가 일치하지 않았고, [STG03-15](STG03_15_REPORT.md)는 해외 앱에서 복호화된 SO가 검증 대상인 정적 흐름을 확인했다. 이는 실제 암호학적 검증 성공을 뜻하지 않는다. 국내 ENC/LGK 처리는 UNRESOLVED, 해외와 국내 구조 동일성은 UNVERIFIED, 국내 Root 적용성은 UNVERIFIED/BLOCKED다. 실제 차량 접근과 펌웨어 실행은 하지 않았다.
