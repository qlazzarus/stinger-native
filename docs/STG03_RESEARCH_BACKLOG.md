# STG03 연구 백로그

현재 상태는 [로드맵](../ROADMAP.md)이 기준이며 P0·P1은 [자료 확보 보고서](STG01_CROSS_EVIDENCE_ACQUISITION.md)를 따른다. 아래는 기술별 미해결 질문이다. Root·네이티브 앱을 우선한다. HUD·내비게이션 항목은 순정 기능 보존을 전제로 장기 보조 연구다. 새로운 직접 근거가 없으면 기존 ENC, ZIP, LGK 엔트로피·magic 및 snapshot을 반복 분석하지 않는다. 각 재개는 사용자가 승인한 연구 범위와 단계 경계 내에서 진행한다.

| 항목 / 목표 | 기존 근거 | 미해결 이유 / 필요한 자료 | 재개 조건 | Root / HUD·내비 관련성 |
|---|---|---|---|---|
| 국내 `upgrade.lgk` 로더·형식 | 1,741,294,433 bytes, SHA-256 `7ebbbec95e31492ad84b4e4e575ee78d6b430a21b81373e2bbb28ce73e1b76b1`. **2026-12-04 갱신**: 말미 2,052 B(0x804) 구조 영역 확인 — `size − 0x804`에서 `TER` 매직(`VERIFIED_STATIC`). 트레일러 레이아웃 `PARTIALLY_IDENTIFIED`, 트레일러 전체 평문·키 유도·본문 암호 `UNVERIFIED`. 형식 `UNKNOWN` 유지 | 처리 앱·라이브러리 및 포맷 문서 미확보. 트레일러 **내부 필드 의미**와 **본문 암호**가 여전히 미확인 | 출처·버전이 확인된 국내 업데이트 처리 코드, 또는 **트레일러 필드 레이아웃 명세(값 제외)**. 신규 복호화 구현은 승인 없이 착수하지 않는다 | Root: system 확보 경로 가능성, 미검증 / HUD: 간접 |
| 국내 ENC 실제 처리 | KR·US 공통 32-byte prefix; US/EU 각 두 바이너리는 같은 SHA-256, KR은 다름; US APK의 `.enc`→`.so` 경로 | 국내 APK·호출·키·IV·실제 결과 미확인 | 국내 APK 또는 처리 코드와 파일의 직접 연결 근거 | Root: 현재 간접 / 내비·HUD: 라이브러리 이해에 잠재적 기여 |
| US·EU ZIP 내부 | 두 항목 모두 encrypted+stored, 12-byte overhead; ZipCrypto에 부합. 공개 V126 키 상태 1회는 US에서 재현 실패 | 내부 접근 및 CRC·서명 검증 불가 | 해당 버전의 출처가 확인된 시스템 속성·업데이트 코드·합법적인 공개 자료 등 새 직접 근거 | Root: system/Recovery 확보에 직접적 / HUD: 간접 |
| Android system 및 Recovery | 해외 공개 Tucson V126 연구에는 파일 목록·분석 사례. 현 세 자료에는 독립 본체 미확보 | 해외 ZIP 내부 잠금, 국내 LGK 미확인 | 버전과 출처가 확인된 이미지 또는 안전한 합법적 접근 근거 | Root: 매우 높음 / HUD: 시스템·인터페이스 연구 기반 |
| `HKMC_SwUpdate`·`ImageFileCopy` | 해외 userdata의 `packages.xml` 경로 및 Tucson 연구자 분석 보고 | 등록은 APK 본체가 아니며 실제 코드 미확보 | 출처·버전이 확인된 APK/ODEX와 필요한 framework | Root: 업데이트 구조 파악에 높음 / HUD: 간접 |
| `HKMC_EngineerMode` | 해외 userdata 등록 및 타차종 공개 사례 | 본체·국내 동일성 미확인 | 국내 또는 출처·버전 식별된 APK/ODEX 및 증거 | Root: ADB 관련 가능성 / HUD: 간접 |
| 국내 내비게이션 APK | 국내 독립 `HKMC_Navi_LCN.apk`는 0 bytes, 실제 본체 아님 | 앱·국내 native library 본체 미확보 | 출처·버전 확인된 실제 앱 및 의존성 | Root: 간접 / 내비·HUD: 높음 |
| mode 4 장치 의미 | US native에서 기본 디렉터리 및 `ioctl` 경로 | 장치 경로·드라이버 의미·실행 조건 미확인 | 대응 드라이버 소스·명세 또는 검증된 별도 시스템 자료 | Root: 현재 불명 / HUD: 간접 |
| snapshot 구조 | US 일부 영역 분석·EU sparse header 확인 | 형식 및 역할 미확인 | 문서·파서·다른 검증된 Quick Boot 근거 | Root 및 HUD: 현재 불명·후순위 |
| 실제 국내 ADB·Root | 타 차량 수정 펌웨어 사례, 해외 userdata에 `adb_enabled` 키 이름만 관찰 | 국내 이미지·설정·인증·복구 상태 및 실차 접속 미검증 | 국내에 적용되는 증거, 완전 백업·검증된 복구 및 명시적 후속 실차 승인 | Root: 직접적 / HUD: 실행 기반이 될 수 있으나 보장 없음 |

영문 문의 초안의 작성 당시 기록은 [별도 문서](STG03_10_RESEARCHER_DRAFT.md)에 보존한다. 이후 공식 문의는 [Issue #37](https://github.com/rgerganov/gen5fw/issues/37)에 제출됐다. 공개 성공 사례를 국내차 성공 확률이나 설치 지침으로 사용하지 않는다.

## 과거 연계 기록 (작성 당시 상태)

## STG04 연계 (2026-11-28)

STG03 전체 완료 승인. 국내 LGK·ENC 실제 처리, 해외 ZIP 내부, system·Recovery·핵심 APK, 실제 ADB/Root 및 snapshot은 미해결로 유지한다. 국내 ENC는 SUPPORTED_HYPOTHESIS다. 새로운 직접 근거가 없으면 기존 반복 분석을 재개하지 않는다. [Issue #37](https://github.com/rgerganov/gen5fw/issues/37)은 조회 당시 공개·답변 0개이며 새 게시 없이 응답을 기다리는 동안 독립적인 조사를 계속한다. [STG04 보고서](STG04_REPORT.md).

## STG05 연계 (2026-11-28)

국내 system·Recovery·LGK 및 실차 내장 백업, 부팅 불능 복구와 Root는 미해결이다. ENC는 SUPPORTED_HYPOTHESIS. 직접 근거 없는 반복 연구를보류하며 새 공식 자료·바이너리·연구자 답변 확보 시 재평가한다. [복구 평가](STG05_REPORT.md).
