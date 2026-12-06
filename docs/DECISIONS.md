# 결정 기록

- 2026-11-27: 차량 기준값은 사용자 제공 실차 확인값으로 기록하고 SD와의 일치는 미검증으로 둔다.
- 2026-11-27: 공식 다운로드보다 현재 SD 원본 확보를 우선하되 쓰기 가능 마운트 상태에서는 수집하지 않는다.
- 2026-11-27: 세션 범위를 초기화·환경 조사·장치 조회·백업 계획으로 제한한다. RAW 이미지, 전체 복사, 복호화 및 실차 접근은 실행하지 않는다.
- 2026-11-27: STG01은 제공된 1차 조사 결과로 기록하며 소스 독립 검증을 유보한다. 외부 저장소 복제는 이번 세션 범위 밖이다.

- 2026-11-27 후속: 프로젝트 초기화와 STG02-01 승인, STG02-02 조건부 승인, STG02-03 보완 필요, STG02 전체 미승인. 원본 SD 직접 파일 복사를 중단하고 검증된 이미지에서만 추출한다. 장치 수준 차단 미확인 시 OS 보호·언마운트 수집은 별도 사용자 승인 대상이다.
- 2026-11-27: 사용자 및 ChatGPT가 STG02-04 완료를 승인했다. 이미지 생성 명령의 숫자 종료 코드는 기록되지 않았으나 오류·traceback 없이 프롬프트로 복귀했다는 사용자 확인과 원본·이미지 크기 및 SHA-256 일치를 근거로 기존 완료 조건에 대한 예외를 승인했다. 종료 코드 0을 확인한 것으로 간주하지 않는다. 재백업하지 않는다. STG02-05 및 06 착수 승인, 전체 단계 진행 중.

- 2026-11-27: STG02-05 및 06 완료 승인. 06 완료는 비교 수행을 뜻하며 UNKNOWN 항목이 일치한다는 뜻이 아니다. 일부 보조 명령 종료 코드 미기록을 경미한 절차 결함으로 기록하고 이후 명령별 상태를 기록한다. STG02-07~09 착수 승인, 전체 완료와 STG03 착수는 리뷰·사용자 승인 대기.

- 2026-11-27: STG02-01~09 전체 완료 승인. 시스템 펌웨어 전체 확보는 UNKNOWN이고 Milestone 1은 미달성. STG03-01 비파괴 분석만 착수 승인, STG03-02 이후는 리뷰·승인 대기다.

- 2026-11-27: STG03-01 완료 승인 및 STG03-02 착수 승인. STG03-03 이후는 리뷰·사용자 승인 대기. LGK 형식·암호화 및 전체 시스템 펌웨어 확보는 UNKNOWN, Milestone 1 미달성.

- 2026-11-27: STG03-02 완료 승인, STG03-03A~C 공개 조사 승인, 03-04 이후 리뷰 대기. 목표는 안전한 Root 및 네이티브 앱 연구이며 LGK 복호화 자체가 아니다. LGK 반복 단순 분석을 후순위로 두고 해외 공개 구조·Updater·Engineering Mode를 병행한다. ENC 4개는 고유 2종이며 LGK와 동일 처리 방식을 가정하지 않는다.

- 2026-11-27: STG03-03 완료 승인 및 STG03-04A~C 확보 준비 승인. 문서 재조사보다 실제 비교 자료 확보를 우선한다. 설치된 Updater의 실행 및 새 대용량 다운로드는 각각 별도 승인 후, 원본 SD 분리·출력 경로·용량 확인을 전제로 한다. Level 2 이후 실차 검증 미승인; Level 1도 기존 실차 접근 금지에 따른 별도 승인이 필요하다.

- 2026-11-27: STG03-01~04 완료 승인, STG03-05A의 기존 Navigation Updater 실행 및 다운로드 전 확인 승인. 실제 펌웨어 다운로드·자동 프로그램 업데이트·실차 접근은 미승인. Milestone 1 미달성. 원본 SD 완전 분리는 사용자 확인을 받았으며 연결 장치 조회에서 내부 디스크만 표시됐다. 후속 연구는 결과 리뷰 및 별도 승인 후 진행한다.
- 2026-11-27: STG03-05A 국내 Stinger 및 Stonic 용량 화면 확인, 실제 다운로드 미실행. 해외 지역 적용은 자동 로그인 상태 저장 가능성을 이유로 자동 승인 심사에서 거부되어 보류한다. 임시 경로 선택 시험으로 Updater 경로가 `firmware/reference/`로 변경됐고 기존 경로 복원은 확인되지 않았다. 해당 경로를 대상으로 Updater 임시 파일 삭제 기능을 사용하지 않는다.
- 2026-11-27: 사용자가 해외 지역 설정 변경을 승인했으나 재시도 역시 자동 승인 심사가 자동 로그인 정보 저장에 대한 명시적 승인 부재를 이유로 거부했다. 우회하지 않고 해외 조사를 보류한다.
- 2026-11-27: 사용자 추가 승인 후 Updater 미국 지역 변경이 적용됐다. 미국 Map Update Program 약관 화면에서 법적 구속 및 중재·집단소송 포기 문구를 확인했고 동의하지 않은 채 사용자 판단을 기다린다. 다운로드 미실행.
- 2026-11-27: 사용자가 미국 약관에 직접 동의하고 Guest Login한 뒤 미국 2019–21 Stinger Gen5의 필요 공간 45 GB, 데이터 크기 24 GB를 확인했다. 유럽 현대 지역에는 별도 약관이 표시돼 동의 전 사용자 판단을 기다린다. 다운로드 미실행.
- 2026-11-27: 유럽 약관은 사용자가 직접 동의했다. 유럽 Tucson TLe FL Gen5의 GUI 필요 공간 49 GB·데이터 크기 25 GB 확인. 프로젝트는 내장 APFS Data에 있으며 컨테이너 여유 약 55.25 GB. 해외 후보는 잠정 운영 여유 10 GiB를 포함하면 공간 부족; 펌웨어 다운로드는 미승인·미실행. 05A 결과는 리뷰 및 완료 승인 대기다.
- 2026-11-27: 사용자가 STG03-05B-01의 ANALYSIS_HOST 접속과 연구용 백업·검증 및 Updater 임시 경로 복원을 승인했다. Mac 원본 삭제와 비교 펌웨어 다운로드는 미승인이다. ANALYSIS_HOST 연구 저장소는 `LOCAL_ARTIFACT_DIR/`이며 기존 운영 서비스 변경은 범위 밖이다. Updater 경로는 GUI로 `LOCAL_BACKUP_DIR`에 복원했다. 대용량 전송과 검증은 진행 중이다.
- 2026-11-27: STG03-05B-01 ANALYSIS_HOST 연구 저장소에 RAW와 SD 추출본을 복사하고 기준 SHA-256 및 전체 manifest 검증을 통과했다. Mac 원본은 보존하고 추출본 삭제는 별도 승인 전 금지한다. Updater 임시 경로는 `LOCAL_BACKUP_DIR`로 복원됐다. 작업 결과 리뷰 및 단계 완료 승인 대기.
- 2026-11-27: 사용자가 검증된 ANALYSIS_HOST 복사본을 유지한 상태에서 Mac `firmware/working/sd_files/` 삭제를 승인했다. 해당 경로만 삭제했고 Mac RAW는 보존했다. 삭제 후 Mac 가용 공간은 약 63.04 GiB다. 비교 펌웨어 다운로드는 별도 승인 대상이다.
- 2026-11-27: 사용자는 05A 및 05B-01 완료를 승인하고 미국 Stinger 05B-02/03을 승인했다. 실행 전 최종 다운로드 폴더와 기존 자료 비충돌을 확인할 수 없어 사용자의 필수 안전 조건에 따라 다운로드를 시작하지 않았다. 05B-02/03 미완료, 06 미착수.
- 2026-11-27: 사용자가 최종 경로 사전 확인 조건을 해제하고 미국 2019–21 Stinger Gen5 한 종을 다운로드하도록 승인했다. Updater 완료, 2,206개 파일의 Mac manifest 및 ANALYSIS_HOST 전수 크기·SHA-256 검증 통과. 미국 ZIP 및 Android sparse 이미지 후보를 확보했으나 내부 분석·복호화·추출·실차 적용은 수행하지 않았다. 05B-02/03 리뷰 및 완료 승인 대기, 06 미착수, Milestone 1 미달성.
- 2026-11-27: STG03-01~05B 완료 승인 및 06A~D 착수 승인. 미국형 암호화 ZIP 외부 구조·sparse·ENC·APK 정적 분석을 수행했다. gen5fw는 외부 ZIP 이름 일치에 한해 PARTIALLY_COMPATIBLE, 내부 형식은 UNKNOWN. userdata EXT4에서 업데이트·Engineering APK 등록 흔적을 발견했으나 APK 본체는 미확보. 사용자 및 ChatGPT 리뷰 대기, 후속 단계 미승인.
- 2026-11-27: STG03-06A~D 결과 승인, STG03-07A~D 착수 승인. 공개 Tucson V126의 단일 키 상태는 미국 작업 사본에서 헤더·CRC 불일치했으며 추가 암호 추측은 하지 않았다. APK DEX의 AES 관련 JNI 정적 호출 참조를 확인했으나 ENC/LGK 연관은 미검증. system/Recovery 및 업데이트·Engineering 앱 본체는 미확보, 07 결과 리뷰 대기, STG04 미착수.
- 2026-11-28: STG03-07 결과 승인, STG03-08 착수. 기존 도구로 `.enc`→`.so` JNI 및 Native AES 파일 처리 참조를 확인했으며 국내 ENC 관계는 SUPPORTED_HYPOTHESIS로 기록한다. 실제 동작과 LGK는 미검증. Ghidra/JADX 설치는 사용자 승인 전 수행하지 않는다. 08 진행 중, 09와 04 미착수.
- 2026-11-28 후속: 사용자가 Ghidra 12.2와 JADX 1.5.7 설치를 승인했다. 공식 해시 검증 후 설치했고 미국 APK의 두 구체적 ENC 이름·mode 1 처리 및 SIGN 검증 정적 호출을 확인했다. 국내 ENC는 SUPPORTED_HYPOTHESIS, 실동작과 LGK 관계는 미검증이다. Ghidra의 Mac ARM 디컴파일러 부재를 제한으로 기록하고 분석 결과 리뷰를 기다린다. 09와 04 미착수.
- 2026-11-28: STG03-08 완료 승인 및 09 착수. Root·네이티브 앱을 우선하고 직접 근거가 나오기 전 ENC/snapshot 반복 분석을 보류한다. Tucson V126 문서와 TEST 예제만 확보, Stinger 중동 성공 버전과 system/Recovery·시스템 APK 본체는 미확인이다. ANALYSIS_HOST Ghidra 설치 및 추가 대용량 다운로드는 별도 승인 대상이다. 09 결과 리뷰 대기, STG04 미착수.
- 2026-11-28 후속: 사용자가 ANALYSIS_HOST Ghidra 설치·소규모 실행 확인을 승인했다. 공식 ZIP 해시 확인 후 사용자 연구 경로에 설치했으나 서버 Java는 JRE만 있어 Ghidra가 JDK를 요구하며 시작하지 못했다. 기존 Java·AI 서비스 설정은 변경하지 않았고 독립 JDK 설치는 별도 승인 전 보류한다.
- 2026-11-28 후속: 사용자가 ANALYSIS_HOST 독립 Temurin 25 JDK 설치와 Ghidra headless 재시험을 승인했다. 공식 해시 검증 후 사용자 연구 경로에 설치, 기존 라이브러리 사본 7개 함수에 Native 의사코드 생성 성공 및 원본·사본 SHA-256 유지. 실제 펌웨어 실행·복호화는 하지 않았다. 시스템 기본 Java와 AI 서비스 설정은 변경하지 않았다.
- 2026-11-28: STG03-09 완료 승인 및 10 착수. 기존 Native 의사코드·LLVM/DEX를 대조하고 ANALYSIS_HOST headless 자원 사용을 표본 측정했다. 국내 ENC 연관성은 SUPPORTED_HYPOTHESIS, LGK 및 실제 복호화·서명은 미검증; 직접 근거가 없는 동일 라이브러리·ENC·snapshot 반복 분석을 종료한다. 공개 연구자 문의는 초안만 작성하며 다음 다운로드 후보는 공식 EU Tucson TLe FL V140으로 추천한다. 자료 확보는 별도 승인 전 수행하지 않는다. STG04 미착수.
- 2026-11-28: STG03-10 완료 승인, 11 착수. ANALYSIS_HOST을 기본 펌웨어 저장소·정적 분석 서버, Mac을 개발·문서·Updater 환경으로 사용하고 승인된 범위의 공식 다운로드·전송·안전 분석은 반복 승인 없이 수행한다. sudo·전역 패키지·새 시스템 서비스 설치·방화벽 변경과 기존 파일 삭제는 별도 승인 대상이다. 유럽 Tucson은 필요 49 GB·데이터 25 GB이나 Mac 공간 부족 및 기존 네트워크 공유 미확인으로 다운로드 미시작, 미국형 서버 사본 전수 검증 통과. 11 미완료, STG04 미착수.
- 2026-11-28 후속: 사용자가 Mac 미국형 사본을 직접 정리한 후 공식 유럽 Tucson TLe FL V140 다운로드와 ANALYSIS_HOST 전송을 수행했다. 1,452개 파일 전수 SHA-256 검증 오류 0. 유럽 ZIP 내부 암호화로 system/Recovery 및 업데이트·Engineering APK 본체는 미확보; EU·미국 ENC 두 종류는 파일별 SHA-256 동일, 국내형은 다르다. 국내 연관성 SUPPORTED_HYPOTHESIS 유지. 11 결과 리뷰 대기, STG04 미착수.
- 2026-11-28: STG03-01~11 완료 승인, 12 통합 조사 착수 및 STG04 예비 평가 자료 작성만 허용. 신규 직접 근거 없는 최신 해외 추가 다운로드, 동일 ENC/ZIP 반복, LGK 단순 엔트로피·magic 및 snapshot 반복은 보류한다. 국내 적용 가능성·완전 eMMC 백업·복구·Root는 UNKNOWN, 국내 ENC 관계 SUPPORTED_HYPOTHESIS 유지. 12 조사 결과 및 STG03 전체 완료는 리뷰 대기, STG04 본 작업·05 이후 미착수, Milestone 1 미달성. 연구자 문의 초안과 EU Mac 정리 후보는 사용자 지시 전 게시·삭제하지 않는다.

## 2026-11-28 — STG04 국내형 적용 평가

사용자가 STG03 전체 완료와 STG04 착수를 승인했다. STG04A~D 조사 결과를 리뷰 대상으로 제출하며 STG05 이후는 착수하지 않는다. Milestone 1은 미달성이다. 연구자 답변·공식 정보·국내 시스템 바이너리의 읽기 전용 근거를 우선하고 물리 접근은 별도 검토한다. SD RAW는 내장 저장소 백업이나 복구의 증거가 아니다. 기존 STG03-03의 Mitsubishi 문서 제조사 오기를 정정했다. [보고서](STG04_REPORT.md).

## 2026-11-28 — STG05 백업·복구 및 접근 수준

STG04 완료 및 STG05 착수를 사용자 승인했다. STG05 조사는 수행하고 결과 리뷰 대기다. 실차 내장 백업·부팅 불능 복구 미검증, 전체 STG06 실차 시험 NO_GO, L1은 별도 조건부 재평가만 가능하다. [판정](STG06_READINESS_ASSESSMENT.md). STG06 이후 미착수, Milestone 1 미달성.

## 2026-11-28 — STG05 승인 및 STG06 사전 준비

STG05A~E 조사 완료 승인. 실제 복구 수단 확보는 미달성이다. L0 GO, L1 CONDITIONAL_GO, L2~L5 NO_GO를 확정한다. [L1 계획](STG06_L1_OBSERVATION_PLAN.md)의 별도 검토 및 사용자 명시 승인 전 실차 접근 금지. STG06 ADB·Root 본 작업과 STG07 이후 미착수, Milestone 1 미달성. 새 직접 근거가 있으면 [재개 조건](STG06_READINESS_ASSESSMENT.md)을 개별 검토하고 이번 준비 종료 후 자동 추가 조사하지 않는다.

## 2026-11-28 — 현재 방향 및 문서 관리

사용자가 최신 상태와 문서 정비 범위를 지정했다. 현재 상태와 마일스톤은 [로드맵](../ROADMAP.md), 통합 인계는 [인계 문서](STINGER_NATIVE_RESEARCH_HANDOFF.md)를 기준으로 한다. 과거 승인·당시 상태는 위 기록과 보고서에 보존한다. 신규 증거 전 기존 분석과 NUDL 추가 개발을 보류하고 외부 자료를 기다린다. Issue #37 제출과 ChatGPT 모니터링 등록은 사용자 확인에 근거하며 최신 응답·실제 예약 실행은 이번에 확인하지 않았다. 이번 승인은 문서 정비에 한정되고 후속 연구를 승인하지 않는다.

## 2026-11-28 — STG03-13 L0 한시 재개

사용자가 STG03-15 최종 완료를 APPROVED/COMPLETED_WITH_LIMITATIONS로 승인하고 ENC/SIGN·해외 네이티브 연구 종결을 지시했다. 기술 정정: 내부 앱 데이터 저장소 표현, SIGN 기능 종류와 실제 검증 성공 구분, SIGN 8건 불일치 원인 미확정, `System.load()`는 코드상 성공 조건 뒤에 위치, updater/Engineering 직접 연결 근거 미발견, 해외 구조를 국내 사실로 확대 금지. 권한 확인: package `com.mnsoft.navi`, sharedUserId·권한 목록·시스템 앱 선언·UID/GID·SELinux 도메인 근거 없음(UNKNOWN), Manifest 선언과 런타임 권한 구분. 국내 시스템 자료 INCOMPLETE, 외부 WAITING_FOR_EVIDENCE, Root UNVERIFIED/BLOCKED, ENC/LGK UNRESOLVED, M1 미달성, M2 NO_GO, M3 미착수.

- 2026-11-29: 사용자가 [LGE 플랫폼 계보 연구](STG01_LGE_PLATFORM_RESEARCH_REPORT.md)를 `APPROVED / COMPLETED_WITH_LIMITATIONS`로 승인했다. 제조사 원본 `oem_variant_resource.npkg`의 `CAR_LIST` Platform 필드에서 국내 Stinger(`CK`/`CK19`)가 `STD5-LGE`, 유럽 Tucson(`TLFL`)이 `STD5-MOBIS`, `ECN-LGE`는 별도 5개 VehicleCode에 배정됨을 확인했다(증거 수준 `OEM_BINARY_STRING`). 다음 가설은 근거 부족으로 철회한다: ① `ECN-LGE`가 국내 Stinger의 Platform 값이라는 가설, ② 국내 Stinger와 유럽 Tucson이 `ECN-LGE` 공통 플랫폼이라는 가설. `koecn`·`HKMC_Navi_ECN.apk`·`ECN-LGE`·`STD5-LGE`의 정확한 관계는 UNKNOWN으로 유지한다. 국내·유럽 컨테이너에서 추출한 공통 payload는 독립적인 두 증거로 계산하지 않는다. 매핑표 적용 범위·실제 장착 AVN 대응·플랫폼 명칭 공식 정의는 별도 검증 대상이다. 비교 우선순위: P0 국내 Stinger 동일 빌드·K5 JF PE `STD5-LGE`·국내 Engineering APK/ODEX 및 LGE Framework·LG전자 공식 공개 소스 확보 후보, P1 기타 `STD5-LGE` 차량·국내 LGE AVN 포렌식 논문 사례·해외 Stinger Root 성공 사례·Veloster N 및 i30 PD APK 설치 구현. 유럽 Tucson은 차이점 비교 대상으로만 유지하고 추가 분석을 보류한다. 승인 후 추가 로컬 분석은 수행하지 않는다. 실차 ADB·Root `NO_GO`, M1 미달성, M2 `NO_GO`, M3 미착수 유지.


- 2026-12-06: 인계 문서는 APPROVED_WITH_CORRECTIONS. 자체 APK의 국내 순정 AVN 설치·실행을 최우선으로 하고 Root는 필요할 때 검토한다. P0~P3은 ROADMAP, 수행 규칙은 AGENTS.md를 따른다. AM2 빌드는 COMPLETED_REPORTED, AM4 실차 실행은 미달성이다. PC·실차 실행은 미검증이며 APP 설치 연구는 신규 증거 대기다. 확인되지 않은 AM 정의와 QEMU 후속 정정의 승인 상태는 UNKNOWN으로 유지한다.

- 2026-12-06: 인계 문서 APPROVED_WITH_MINOR_CORRECTIONS. 사용자가 AM1~AM6 정의와 상태를 확정했다. AM1 Root 없는 국내 APK 설치 경로 평가 NOT_ACHIEVED, AM2 API 17 최소 APK 제작 COMPLETED_REPORTED, AM3 PC 격리 APK 실행 DEFERRED, AM4 국내 순정 AVN 자체 APK 실행 NOT_ACHIEVED 및 최우선, AM5 OEM Framework 읽기 전용 연동 NOT_STARTED, AM6 순정 HUD 연동 NOT_STARTED. AM3 완료는 AM4 연구의 필수 선행 조건이 아니다. APP06 실차 적용 전 안전성·백업·복구 검증 NOT_ACHIEVED, APP07 국내 실차 APK 설치·실행 검증 NO_GO. 기존 APP 설치 연구 보류는 동일 분석 반복에 한정하며 신규 증거 기반 정적 연구는 AGENTS.md를 따른다. 이전 기록의 미확인 AM 정의는 이 결정으로 확정됐다.
