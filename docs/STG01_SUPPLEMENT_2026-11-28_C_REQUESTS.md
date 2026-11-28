# 국내 Gen5 Standard 외부 자료 요청서 및 연구 재개 조건

작성 2026-11-28. **내부 초안이며 게시·발송하지 않았다.** 기준은 국내 2020 Stinger `CKCS.S5ALC.KR`, SW `CK_20MY.KOR.SOP.061.250114.STD_H`, Navi `STD5L.KOR.KIA.251021.0fed0ad`. SD와 내장 시스템의 실제 동일성은 미확인이다. 공개 문의에 VIN·계정·개인 데이터·전체 파일 목록과 미검토 해시를 넣지 않는다.

## 자료 요구사항과 확인 기준

공통 절차: 법적·공식적으로 이용할 수 있는 출처와 제공 주체, 취득 날짜, 모델·지역·플랫폼·SW 및 빌드 대응을 기록한다. 다운로드나 복제는 독립 연구 경로에 하고 크기와 SHA-256을 산출·기록한다. 제공처의 해시·서명이 있으면 별도 검증하고, 서명 신뢰 체인·출처 여부와 단순 해시 일치를 구분한다. 외부 파일은 신뢰하지 않는 입력으로 복제본에서 정적 분석하며 실행·차량 설치·재패키징은 하지 않는다.

| 우선순위·필요 자료 | 대상 및 일치 조건 | 비교 대체와 해결할 병목 / 확보 후 검증 |
|---|---|---|
| 1. LGK 처리 소스·포맷 설명 | 한국 Gen5 Standard, 위 061 SW에 대응하는 `upgrade.lgk` 처리 코드·문서 | 동일 버전은 현재 처리 규칙을 주장할 때 필요; 다른 국내 버전은 가설·코드 계보에만 사용. 형식·입력 경계·암호·서명 검사 파악. 먼저 출처·버전·해시와 함수/입력 대응을 확인한다. |
| 2. 업데이트 처리 바이너리·framework | 위 국내 SW의 stock `HKMC_SwUpdate` 또는 실제 updater 및 의존 라이브러리 | 다른 버전은 비교용. LGK 호출자·검증 정책·권한 경로를 APK/DEX/ELF 정적 분석하고 소스/바이너리 및 버전 관계를 별도 검증한다. |
| 3. 순정 Navi APK | 위 국내 Navi·SW 조합의 실제 APK/DEX/ODEX와 필요한 framework | 다른 국내 버전 또는 해외 Gen5는 구조 비교만 가능. 로드 경로·파일명·버전 분기·권한을 분석한다. 서명 메타데이터 존재와 유효성·제조사 신뢰를 구분한다. |
| 4. 관련 JNI 라이브러리 | 위 APK에 실제 포함되거나 짝이 맞는 국내 native 라이브러리 | 다른 버전의 라이브러리는 차이 비교만 가능. ELF ABI·함수 참조·APK 호출 관계·AES 설정과 입출력 영역을 정적으로 비교한다. |
| 5. ENC·SIGN 처리 코드 또는 검증 가능한 대응 자료 | 동일 국내 버전의 원본 ENC·SIGN 및 코드, 출처가 입증된 대응 평문 또는 검증 설명 | 다른 버전의 자료는 형식 가설만 제시. 해시·버전·파일 관계 확인 후 구조·입력 범위·서명 체인을 검토한다. 알려진 평문이나 CRC만으로 제조사 인증을 주장하지 않는다. |
| 6. 국내 구버전 순정 시스템 펌웨어 | 같은 차종·지역·Gen5 Standard의 공식 또는 정당하게 제공된 버전 식별 원본 | 같은 061이 아니므로 직접 대체 불가; 코드 차이·구버전 자료의 존재 확인용. 대상·해시·제조사 출처 확인 후 오프라인 분석만 한다. 실차 적용하지 않는다. |
| 7. 백업·복구 문서, system/boot/recovery 등 | 국내 CKCS와 같은 하드웨어·SW·저장장치의 공식 서비스 정보 및 정당한 이미지 | 다른 버전은 비교·질문 근거. 실제 복구 확정에는 정확한 하드웨어·버전·범위와 동등 환경에서 별도 승인하의 복구 검증이 필요하다. 이미지 크기·파티션·해시·인증·공식 출처를 정적으로 확인한다. |

## 커뮤니티별 영문 문의 초안

**KIA/Hyundai Android Modd Telegram — draft only**

> I am doing offline research on a Korean 2020 Stinger, Gen5 Standard, software `CK_20MY.KOR.SOP.061.250114.STD_H`. Does anyone know a public, authorized source for the Korean `upgrade.lgk` parser or stock update components, with the exact supported version and provenance? References to format or signature verification documentation would be especially helpful. I am not seeking installation instructions or private data.

**Gen5W Android Discord — draft only**

> For offline comparison, is there documented evidence connecting Gen5W `sw_backup` encrypted navigation libraries to Korean Gen5 Standard `.enc`/`.sign` files? Version-identified source or format documentation describing the input boundaries and verification steps would help. I do not assume the platforms are compatible and will not install a package.

**rgerganov/gen5fw GitHub — draft only**

> Thank you for the Gen5 research. Is there a public, authorized reference for the Korean Standard `upgrade.lgk` format or its updater on `CK_20MY.KOR.SOP.061.250114.STD_H`? Also, is the exact region and firmware version for the reported Stinger result documented? A version-identified stock system/Recovery or update-app reference would help offline comparison. I am not applying another region's firmware.

이 초안은 기존 [Issue #37](https://github.com/rgerganov/gen5fw/issues/37)의 질문과 상당 부분 겹친다. 자동 중복 게시하지 않는다. 기존 답변을 확인하고 필요한 경우에만 별도 명시 지시로 후속 문의한다.

**국내형 AVN 연구자 — draft only**

> I am studying a Korean 2020 Stinger Gen5 Standard offline. Are there authorized, version-identified sources for its stock navigation APK/JNI, updater or service documentation, especially for `CK_20MY.KOR.SOP.061.250114.STD_H`? I am interested in `upgrade.lgk`, `.enc`/`.sign` handling, and documented internal-storage backup/recovery requirements. Please identify model, region, version and provenance; no personal data or installation instructions are needed.

## 연구 재개 조건 및 우선순위

| 순위·작업 | 상태 | 재개 조건 및 최초 작업 |
|---|---|---|
| 1. 신규 자료 출처·해시·버전 검증 | WAITING_FOR_EVIDENCE | 위 1~7 중 새로운 정당한 자료 도착. 제공자·파일·버전·크기·해시 및 서명/공식 출처를 독립 기록한다. |
| 2. LGK 처리 경로 정적 분석 | WAITING_FOR_EVIDENCE | 대상과 관련된 파서/소스/바이너리 또는 구체적 재현 가능한 형식 증거 확보. 함수·입력 범위·서명 검증을 먼저 추적한다. |
| 3. 국내 ENC·SIGN 비교 | WAITING_FOR_EVIDENCE | 버전 식별된 국내 JNI 또는 포맷·대응 자료 확보. 동일 포맷 및 신뢰할 수 있는 검증 기준을 먼저 정의한다. |
| 4. 구버전·해외 비교 | WAITING_FOR_EVIDENCE | 정확한 공식 구버전 또는 실제 성공 버전이 출처·해시와 함께 확인될 때만 수집 가치를 평가한다. |
| 5. 공식 복구 절차·이미지 확인 | WAITING_FOR_EVIDENCE | 동일 제품·버전의 서비스 문서 또는 공식 자료. 오프라인으로 저장소 범위·인증·누락 조건부터 검토한다. |
| 실차와 동일한 백업·복구의 입증 | BLOCKED | 대상 하드웨어, 내장 저장소·신뢰 체인, 동등한 복구 환경과 검증된 절차 부재. 조사 자료 확보만으로 통과하지 않는다. |
| 기존 보존 문서·문의 초안 검토 | READY | 현재 자료만으로 검토 가능. 단 이번 작업 후 새 기술 근거 없는 반복 분석은 보류한다. |
| 실차 Engineering·ADB·Root 및 쓰기 | NO_GO | 기존 STG05/06 안전·복구 조건, 독립 검증 및 구체적 사용자 승인 전 불가. 신규 자료 또는 STG01 보완 조사 완료가 자동 승인하지 않는다. |

STG01 보완 조사의 완료 판단은 사용자·ChatGPT 리뷰 항목이며 실차 Root 가능성과 독립적이다. 새로운 직접 기술 근거가 없으면 기존 국내 자료의 반복 분석을 중단한다.
