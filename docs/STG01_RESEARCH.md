# STG01 기존 연구 기록

아래는 사용자가 전달한 ChatGPT 1차 조사이며 이 저장소에서 소스, 이력, Releases 또는 문서를 독립 검증하지 않았다. 현재 국내형 펌웨어에 대한 호환성이나 복구 가능성을 의미하지 않는다.

2020 Stinger 루팅 성공 사례가 보고되었다고 하나 지역·버전 동일성은 미확인이다. gen5fw는 범용 자동 루팅 도구가 아니라 기존 Gen5 Recovery 펌웨어 처리 연구 도구로 조사되었다. `gen5.py`, `checksum.py`, `partition.dat`, ZIP 보조 도구와 Telechips, Android, LK Bootloader, Recovery, EXT4, Engineering Mode, ADB 및 `amossu`는 후속 확인 대상이다. 기존 파티션 정보와 저장 위치는 현재 차량에 적용하지 않는다.

우선 자료: [gen5fw](https://github.com/rgerganov/gen5fw), [Hyundai hack](https://xakcop.com/post/hyundai-hack/), [Hyundai hack 2](https://xakcop.com/post/hyundai-hack-2/), [hyundai-igas-firmware-tools](https://github.com/atawi44/hyundai-igas-firmware-tools). 비교: NEMESIS (hmg_nemesis), [gen5w-kr](https://github.com/Chunwol/gen5w-kr). 후순위: [carjack](https://github.com/cfraz89/carjack), [AARE](https://github.com/prototux/AARE).

후속 검증에서 README뿐 아니라 소스, 커밋 이력, 태그, Releases, Issues, 의존성과 개발자 문서를 살핀다. Gen5 Standard와 Gen5W를 구분하고 국내·북미·중동 펌웨어 호환성을 각각 평가한다. 외부 도구는 실행 전 소스를 검토하며 생성·재패키징 기능은 실행하지 않는다.

## 2026-11-27 재검증

실제 소스·이력·기술 문서 검토 결과는 [외부 연구 호환성](UPSTREAM_COMPATIBILITY.md)에 기록했다. gen5fw의 다른 지역 Stinger 성공 주장은 확인했으나 국내형 동일성은 미확인이다. LGK의 구조와 직접 지원은 UNKNOWN이다. Gen5W 비교 도구를 Standard에 적용할 근거는 없다. 전체 소스 검토 범위는 두 복제 저장소이며 비교 프로젝트는 README와 메타데이터만 확인했다.

## STG01 보완 연구 현황 — 2026-11-28

**A~C 완료 승인, 보완 조사 전체 부분 완료. 기존 국내 자료 반복 분석 PAUSED, 외부 자료 확보 WAITING_FOR_EVIDENCE.** 기존 STG03·STG04 완료 및 STG05 조사 완료 승인을 유지한다. 실차 ADB·Root는 NO_GO, Milestone 1은 미달성이다. 새 외부 증거 전 추가 분석을 자동 시작하지 않는다.

**확인된 사실:** 국내 `.ver`는 고정 커밋의 Gen5W `parse_ver.py`로 문법 파싱됐고 선언된 357개 경로·크기는 과거 이미지 파일시스템 인벤토리 기록과 일치했다. 전체 이미지 인벤토리는 458개 파일이고 미선언은 101개다. 기록상 최초 인벤토리는 `.ver`가 아닌 이미지 파일시스템 순회로 생성됐으나 당시 생성 코드는 독립 재실행하지 못했다. A~C의 분석 대상과 사본 해시는 각 보고서에 기록된 범위에서 확인됐으며 C에서는 이미지 사본 전체 해시도 작업 직전·직후 일치했다. 물리 SD의 현재 해시는 확인하지 않았다. 상세는 [초기 보완 조사](STG01_SUPPLEMENT_2026-11-28.md), [A](STG01_SUPPLEMENT_2026-11-28_A.md), [B](STG01_SUPPLEMENT_2026-11-28_B.md), [C](STG01_SUPPLEMENT_2026-11-28_C.md).

**CRC 표본:** 기존 결과 (`analysis/stg01-supp-c/results.json`, 로컬 비공개)에서 비어 있지 않은 네 파일의 선언값은 `BidiBrackets-13.0.0.bin` **-241182131**, `DevTraffic.bin` **-2003278363**, `Navi_Version_New.txt` **-1188784427**, `libExSLAndroidJNI.sign` **1087791209**다. 각각의 부호 있는 32비트 표현을 unsigned로 변환한 값이 해당 사본의 전체 파일 표준 CRC32와 일치했다. 음수 선언값 세 개가 포함되며 이 표본 범위에서 signed 32-bit 해석을 뒷받침한다. 다섯 번째 0바이트 APK의 선언값·계산값은 0으로, 경계 사례여서 알고리즘 식별 근거로 제한적이다. 다섯 건 모두의 일치는 전체 357개 파일이나 실제 AVN의 검증 정책·서명 성공으로 일반화할 수 없다.

**미검증 및 병목:** 국내 `upgrade.lgk` 내부와 실제 처리 경로, 국내 ENC 복호화 및 ENC·SIGN 검증 구조, 국내 AVN OS·시스템 구성, Engineering Mode·ADB·Root 접근, 내장 저장소 백업과 부팅 불능 복구는 미확인이다. 미선언 101개 중 OS·파일시스템 메타데이터 후보 99개의 실제 내부 내용과 생성 주체도 미확인이다. `.ver` 문법 호환성은 ENC·펌웨어 전체 또는 실차 호환성을 뜻하지 않는다. SD RAW는 내장 저장소 백업이 아니고 검증된 복구 수단이 없으므로 실차 ADB·Root NO_GO를 유지한다.

**외부 자료:** 국내형 순정 시스템 펌웨어, LGK 처리 코드, 업데이트 처리 프로그램, Navi APK·JNI, ENC·SIGN 처리 자료, 출처가 명확한 국내형 구버전, Gen5 Standard 백업·복구 자료를 우선한다. 동일 모델·지역·버전 자료가 현재 시스템의 직접 근거에 필요하며 다른 버전은 비교·가설 자료다. 구체적 자료·조건과 네 대상별 영문 문의 초안은 [외부 자료 요청서](STG01_SUPPLEMENT_2026-11-28_C_REQUESTS.md)에 있으며 발송하지 않았다.

**재개 순서:** 새 외부 자료 확보 시 ① 출처 ② 차량·지역 ③ 플랫폼·SW 버전 확인 ④ 인벤토리·SHA-256 기록 ⑤ 기존 자료와 중복 확인 ⑥ 해결할 병목 특정 ⑦ PC 오프라인 정적 분석 계획 수립 ⑧ 사용자 리뷰·후속 작업 승인 순서로 진행한다. 자료 확보만으로 실차 NO_GO가 해제되지 않는다. 외부 게시나 연락은 별도 명시 지시가 있어야 한다.

**NUDL 오프라인 연구 종료:** 사용자가 STG01-NUDL-02A-FINAL의 제한적 종료를 승인했다. BUILD_VERIFIED·MOCK_VERIFIED는 YES, HTTP_INTEGRATION_VERIFIED는 PARTIAL, OFFLINE_RESEARCH는 CLOSED_WITH_LIMITATIONS, LIVE_QUERY_READY는 NO, LIVE_QUERY는 WAITING_FOR_AUTHORIZATION이다. 별도 loopback 빌드의 결과와 보존 실행 파일 자체의 미검증 사항, 자료 백업 및 재개 조건은 [NUDL 오프라인 보고서](STG01_NUDL_OFFLINE_IMPLEMENTATION.md)의 최종 절에 기록한다. 기존 PAUSED·WAITING_FOR_EVIDENCE 및 실차 NO_GO는 유지한다.

**Gen5 Root 외부 증거 대기:** STG01-CROSS-01·02는 APPROVED이고 신규 시스템 자료 확보는 INCOMPLETE다. [Issue #37](https://github.com/rgerganov/gen5fw/issues/37)은 프로젝트 사용자가 ChatGPT의 도움으로 직접 작성한 공식 외부 연구 문의이며 SUBMITTED / WAITING_FOR_RESPONSE다. 중동 펌웨어 사용 이유·Root 필수 여부와 성공 버전은 미확인이다. 상세 질문·P0/P1·외부 답변 처리 및 재개 조건은 [자료 확보 보고서](STG01_CROSS_EVIDENCE_ACQUISITION.md) 최종 절을 따른다. ChatGPT Issue #37 모니터링은 REGISTERED (USER_CONFIRMED)다. Issue #37은 SUBMITTED / WAITING_FOR_RESPONSE, 외부 자료 확보는 WAITING_FOR_EVIDENCE, 기존 국내 자료 분석은 PAUSED, 국내 Root 적용성은 UNVERIFIED/BLOCKED, 실차 ADB·Root는 NO_GO를 유지한다.
