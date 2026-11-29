# Engineering Mode 연구 안전 계획

2026-11-27 현재 Level 2 이후 실차 테스트는 승인되지 않았으며 Level 1도 기존 실차 접근 금지 및 별도 승인 규칙을 따른다. 2026-11-29 사용자가 Level 2 화면 관찰 성공을 보고했지만 이 문서는 실행 지시나 추가 실차 승인이 아니다. 진입 절차·비밀번호·증거 사진은 공개하지 않는다.

| 수준 | 범위 | 현재 상태 |
|---|---|---|
| 0 | 공개 자료 조사 | 승인된 범위에서 수행 가능 |
| 1 | 순정 설정·버전 화면 관찰 | 실차 접근 금지; 추후 별도 승인 필요 |
| 2 | Engineering Mode 화면 관찰 | 사용자 보고 `CONFIRMED_ON_VEHICLE`; 절차는 비공개, 추가 관찰·설정 변경 미승인 |
| 3 | 진단 설정 변경 | 미승인 |
| 4 | USB 및 ADB 연결 | 미승인 |
| 5 | Root 및 시스템 변경 | 미승인; 복구 검증 전 펌웨어 변경 금지 |

해외 Gen5 사례는 국내 CKCS.S5ALC.KR / CK_20MY.KOR.SOP.061.250114.STD_H에서 같은 메뉴·권한·접근이 가능하다는 증거가 아니다. 2026-11-29 사용자 확인 메뉴는 Navigation, Screen Capture, Log, Factory Reset, Telematics Server Setting, DMB EWS Test와 Navigation 하위 GPS/DR/MM, Route, Debug, Config, Version 및 VCRM Standard Log, Hafmma : CopyToNavi, Shortcut Mode, DTC Check, AR View Test, Show Debug Text, Show Debug Menu List, Use ScreenCapture, Show RG Prompt, Show ISLA Data다. 메뉴가 보였다는 사실과 실제 기능·권한·변경 효과는 구분한다. 메뉴 진입과 설정 변경은 다르지만 관찰 중에도 터치·대기·진입 자체로 어떤 변화가 발생할지 검증되지 않았다. 초기화, 재부팅, 순정 기능 및 설정 손상 가능성이 있으며 안전 종료 경로도 UNKNOWN이다. ADB 메뉴는 확인된 메뉴에서 발견되지 않았고(`NOT_FOUND_IN_INSPECTED_MENUS`) 국내 ADB 숨김 정책은 `UNVERIFIED_KR`이다.

Engineering Mode 진입 절차·비밀번호, 커뮤니티 원문, 실차 증거 사진은 민감 자료다. 원본은 Git 저장소 외부의 별도 private 디렉터리를 우선하고, 저장소 내부 보관 시 `private/` 전체를 `.gitignore`에 등록한다. 공개 문서·Issues·커밋 메시지와 외부 AI API·자동 컨텍스트·외부 검색 질의에 전달하지 않는다. `.gitignore`는 접근 통제 자체를 보장하지 않고 기존 추적·커밋 이력은 별도 확인한다. 실제 원본이 로컬에 없으면 임의로 복원하지 않고 사용자 제공 대기로 기록한다.

향후 실차 요청 시 각 수준별 정확한 화면과 동작·위험·승인 범위를 사전에 검토하고 사용자의 별도 승인을 받는다. 정차 상태, 차량 주행 불가 상황 방지, 충분하고 안정적인 전원 조건을 먼저 확인한다. 불명확한 확인창, 자동 변경·재부팅, 예상과 다른 화면, 순정 기능 이상, 전원 이상 시 즉시 중단하고 추가 조작을 보류한다. 원본 상태와 이상을 사용자가 확인할 수 있게 기록하되 VIN 등 민감 정보는 보호한다.

SD RAW는 AVN eMMC의 전체 백업이나 복구 수단이 아니다. 공인 복구 경로·부품·백업의 복구 가능성은 UNKNOWN이며 검증 전 펌웨어 변경을 금지한다. USB 연결 이전에 양쪽 Host/Device 역할·전원 공급과 충돌 위험을 별도 조사한다. 일반 USB Host 간 직접 연결은 금지한다. MICOM·ECU 수정과 임의 CAN 송신은 모든 수준에서 금지한다.
