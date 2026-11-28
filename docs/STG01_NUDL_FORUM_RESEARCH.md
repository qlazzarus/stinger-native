# STG01 외부 자료 확보 경로 — nudl 및 Stinger Forum

## 1. 작업 ID
STG01 외부 자료 경로 조사, 2026-11-28 KST. 새 연구 단계 착수나 기존 단계 상태 변경이 아니다. 국내 기존 자료 반복 분석 PAUSED, 외부 증거 WAITING_FOR_EVIDENCE; 실차 ADB·Root NO_GO, Milestone 1 미달성 유지. 결과는 사용자 리뷰 대기다.

## 2. 작업 목적
공개 소스·포럼·제조사 메타데이터로 국내 Gen5 Standard 펌웨어 확보 가능성과 연구 가치를 평가한다. 다운로드·실차 접근을 위한 승인이 아니다.

## 3. 수행한 작업
기존 프로젝트 문서에서 `nudl`·포럼 관련 선행 기록을 검색하고 공개 저장소 README, Rust 소스 일부, 릴리스·이슈, 포럼 및 기아 공식 목록을 읽었다. 공개 웹에서만 조사했으며 코드를 실행하거나 소스·펌웨어를 로컬에 복제하지 않았다. 자동차·물리 SD·기존 이미지에 접근하지 않았고 로그인·문의·게시도 하지 않았다.

## 4. 변경 파일
본 보고서만 추가했다. 단계 상태·기존 보고서를 변경하지 않았다.

## 5. 명령 및 도구
로컬 `rg`로 기존 문서의 `nudl`, 저장소 이름과 포럼 ID 등을 검색하고 공개 웹의 페이지·검색을 읽기 전용으로 조회했다. GitHub source 고정 커밋 페이지와 일부 포럼 페이지는 조회 도구에서 cache miss 또는 403이어서 우회하지 않았다. 다운로드·컴파일·실행·서버 API 호출은 하지 않았다.

## 6. 테스트 결과
실제 `nudl list`, 파일 메타데이터 API, 대상 파일 다운로드·복호화·무결성 검사는 하지 않았다. 따라서 현재 서버 목록에서의 모델 및 파일 구성은 재현하지 못했다. 이 결과는 소스와 게시물의 정적 검토다.

## 7. 확인된 사실

### nudl 기능 및 한계
- **CONFIRMED — 조사 범위**: 기존 `docs/`·로드맵 검색에서 `nudl` 선행 분석 기록은 발견하지 못했다. [저장소](https://github.com/chenxiaolong/nudl)는 비공식 Navigation Updater 클라이언트이며 GPL-3.0-only다. 공개 웹상 최신 릴리스 [1.3.0](https://github.com/chenxiaolong/nudl/releases)은 커밋 `2a0e31a0e562941e23fcd4b7f94f9907c0ac776f`를 표시한다. 소스는 웹의 `master` 파일을 읽었으므로 아래 소스 분석이 해당 고정 커밋과 바이트 단위로 일치한다고 주장하지 않는다. 전체 이력·이슈 전수 검토는 아니다.
- **CONFIRMED — KR 지역 지원과 한계**: [README](https://github.com/chenxiaolong/nudl)는 `KR`을 지원 지역으로 열거하고, [이슈 #8](https://github.com/chenxiaolong/nudl/issues/8)의 2025년 작성자 기록은 당시 KR Kia·Hyundai·Genesis API 응답을 언급한다. 이는 클라이언트/과거 서버 응답에 대한 근거이지 2026-11-28 `CKCS.S5ALC.KR`에 대한 `nudl` 실동작이나 `061` 응답의 직접 검증이 아니다.
- **CONFIRMED — 기아 공식 대상 표기**: [기아 공식 최신 버전 목록](https://update.kia.com/KR/KO/updateNoticeView/li1Ysq)은 2026.10 항목에서 `CKCS.S5ALC.KR`를 **표준형 5세대 UVO**, SW `CK_20MY.KOR.SOP.061.250114.STD_H`, 지도 `KOR.19.47.71.000.201.0`으로 표시한다. SW 문자열은 Baseline과 같고 지도 문자열은 기존 Baseline `KOR.18.49.69.000.201.0`과 다르다. 이 목록만으로 파일별 해시·누락 시스템 이미지·패키지 전체의 동일성은 알 수 없다. 5W는 공식 목록에서 별도 플랫폼이다.
- **CONFIRMED — 목록과 버전 선택**: [README](https://github.com/chenxiaolong/nudl) 및 [`main.rs`의 Selector·list](https://github.com/chenxiaolong/nudl/blob/master/src/main.rs)는 브랜드·지역의 차종 목록을 서버에서 받고 모델 ID·이름·제공된 버전으로 걸러 표시한다. `-v`는 현재 응답의 버전을 매칭해 동형 차종을 구분하는 선택자다. [`client.rs`의 `get_cars`](https://github.com/chenxiaolong/nudl/blob/master/src/client.rs)는 최신 목록을 대상으로 하고 이전 펌웨어는 NU 서비스에서 제공하지 않는다고 주석에 명시한다. 현재 응답에 없는 임의 과거 버전을 불러오는 기능이나 아카이브는 확인하지 못했다. 서버의 모든 공식 경로에 구버전이 존재하지 않는다는 포괄적 증명은 아니다.
- **CONFIRMED — 파일 목록의 중요한 제약**: [`get_firmware_info`](https://github.com/chenxiaolong/nudl/blob/master/src/client.rs)는 선택된 차량의 `/car/download/<code>` 메타데이터에서 파일 목록을 받는다. [`model.rs`](https://github.com/chenxiaolong/nudl/blob/master/src/model.rs)는 그 응답의 파일명·크기·CRC 및 분할 정보를 모델링한다. 그러나 조사한 [`main.rs`의 `download_subcommand`](https://github.com/chenxiaolong/nudl/blob/master/src/main.rs)는 파일명·크기·CRC를 출력한 뒤 출력 경로를 만들고 바로 다운로드를 계속한다. `list`는 차종·버전 목록이며 별도의 안전한 파일 목록 전용 CLI는 확인하지 못했다. 목록만 보려고 `download`를 실행하거나 중간 중단에 의존하지 않았다. 메타데이터만 조회하려면 정식 인터페이스·권한·부작용을 검토한 별도 방식이 필요하다.
- **CONFIRMED — 쓰기·무결성**: [`download.rs`](https://github.com/chenxiaolong/nudl/blob/master/src/download.rs)는 `.ver`를 생성하고 다운로드·후처리·일부 파일 제거 경로를 포함한다. 원본 SD나 기존 자료 디렉터리를 출력으로 쓰면 안 된다. [`verify.rs`](https://github.com/chenxiaolong/nudl/blob/master/src/verify.rs)는 `.ver`의 크기와 파일 전체 CRC32를 검증한다. CRC는 전송 오류 탐지이지 제조사 서명·진위 증명이 아니다. README의 릴리스 디지털 서명 검증 안내는 **nudl 프로그램 배포물**에 관한 것이며 차량 펌웨어의 OEM 서명 검증 성공과 구분한다. TLS 검증 무시 옵션이 코드에 있으나 사용하지 않았다.
- **CONFIRMED — 이슈**: [이슈 #28](https://github.com/chenxiaolong/nudl/issues/28)은 오래된 0.1.1·0.1.2 빌드가 라이선스 의존성 문제로 제거됐음을 작성자가 설명한다. [이슈 #44](https://github.com/chenxiaolong/nudl/issues/44)는 다운로드 연결 관련 보고다. 어느 쪽도 대상 차량의 파일 제공이나 복구를 증명하지 않는다.

### 포럼 근거 구분
- **CONFIRMED — 사용자 보유 주장**: [Grump의 2024-04-13 글 #5](https://stingerforum.org/threads/older-software-versions-stinger-gt-2018.29222/)은 캐나다 `CK19.CAN.SOP.V133.221006.STD_H`와 2.11GB DAUDIOPLUS 폴더를 보관한다고 한다. 실제 파일·현재 보유·출처·해시·내부 시스템/Recovery 구성은 확인되지 않았다. 캐나다 자료는 국내 대상의 비교 후보일 뿐 실차 적용 대상이 아니다. 이는 기존 `CK19.CAN.0000.V133.221006` 코드 주석 예제와 서로 다른 문자열이며, **어느 쪽도 이전 연구자의 Stinger Root 성공 버전으로 입증하지 않는다**.
- **CONFIRMED — 사용자 경험 한정**: [2026 포럼 글](https://stingerforum.org/threads/cant-update-firmware.31187/)에서 JSolo가 nudl을 제안하고 다른 작성자가 사용했다고 응답했다. 해당 보고는 국내 CKCS의 지원·시스템 APK 확보 성공 근거가 아니다.
- **CONFIRMED — 해외 단일 작성자 보고**: [2019 포럼 3쪽 #42](https://stingerforum.org/threads/access-to-engineering-mode.12372/page-3)에서 호주 2019 GT 작성자가 Android Settings, All Applications, `autotool?`으로 추정한 표시명, 두 Engineering Mode 아이콘 및 USB 로그 표시 관련 기능을 서술한다. `autotool?`은 불확실한 사용자 표시명이지 검증된 Android 패키지명·앱 ID가 아니다. 이전·이후 글은 업데이트 후 진입이 달라졌다고 보고하지만 정확한 지역별 코드·SW와 국내 동일성은 미확인이다. 기존 US/EU userdata 기록의 `com.hkmc.system.app.engineering`, `HKMC_EngineerMode.apk`는 별도 해외 샘플의 등록 흔적이며 이 포럼 아이콘의 정체나 국내 앱 본체를 증명하지 않는다.
- **BLOCKED / 기존 결과**: 요청된 [6쪽](https://stingerforum.org/threads/access-to-engineering-mode.12372/page-6)은 조회 시 403으로 직접 읽지 못해 내용을 확인하지 못했다. [2025 SW 글](https://stingerforum.org/threads/engineering-mode-on-2025-software.31173/)도 이번 직접 조회는 403이나 기존 [STG01 보완 보고](STG01_SUPPLEMENT_2026-11-28.md)에서 한국 수입 2018 차량의 실패 사례와 자동 생성 답변을 기록했다. Scorpion_OS의 Community AI Helper 답변은 독립 재현된 연구 결과로 취급하지 않는다. 현재 차량에서 재시도하거나 메뉴를 열지 않았다.

## 8. 추론 및 가설
**INFERRED**: `nudl`은 공식 Updater의 공개 최신 자료를 별도 CLI로 조회·보존하는 잠재적 경로다. 기아 공식 목록의 동일 AVN SW와 더 새로운 지도 버전을 볼 때 자료가 이미 보유한 SD와 완전히 같다고도 다르다고도 할 수 없다. 파일 메타데이터·해시 비교 전 LGK 또는 system/Recovery·APK 확보 가능성은 UNKNOWN이다. 도구 자체가 LGK 복호화나 복구 수단을 제공한다는 증거는 없다.

**INFERRED**: Grump의 버전 식별 캐나다 보관 주장은 구버전 비교 자료의 연락 후보이지만, 이용 가능성·출처·내부 구성 미확인으로 현 병목의 해결책이 아니다. 2.11GB는 그 작성자가 말한 특정 폴더 크기이지 전체 다운로드 크기나 국내 패키지 예측치가 아니다.

## 9. 미검증 사항
현재 `nudl list -r KR` 응답에서 대상 모델 식별 및 `061` 제공, 파일별 메타데이터 접근 가능성과 목록, 다운로드 용량·임시 저장 공간, 공식 제공 패키지의 LGK 해시·system/Recovery·업데이트/Engineering/Navi APK, 구버전 공식 제공, Grump 자료의 접근·무결성, 포럼 6쪽 및 국내 Engineering 기능은 미검증이다. 다운로드 전 파일 구성·공간을 확인할 별도 안전한 메타데이터 경로가 필요하다.

## 10. 위험 및 제약
기존 작업에서 국내 Stinger Updater의 GUI에 표시된 데이터 약 12 GB, 필요 공간 약 23 GB는 **과거 관측치**다([STG03-10](STG03_10_REPORT.md)); 2026.10 현재 자료의 정확한 크기·임시 공간·파일 구성이 아니다. Mac은 Updater 필요량 외 10 GiB, ANALYSIS_HOST은 가용 100 GiB 이상 및 작업별 여유 확인이 필요하다. 사용자 승인 없는 대용량 다운로드 금지. 코드는 파일 생성·삭제를 포함하며 TLS 비활성화·인증·서버 제한 우회를 하지 않는다. 기존 자료 반복 분석, 차량·물리 SD 접근, 설치·설정 변경, 문의·게시 없음.

## 11. 완료 조건 충족 여부
KR의 도구 수준 지원과 공식 모델 표기, 소스의 최신 목록 제한과 다운로드 경로, 포럼 사례 및 현재 연구 병목의 관계를 확인했다. **대상 모델의 nudl 실시간 목록·파일별 메타데이터와 구버전·시스템 구성의 실제 확보는 미검증**이다. 공개 소스 검토 결과이지 국내 시스템 펌웨어 확보 완료가 아니다. 기존 PAUSED / WAITING_FOR_EVIDENCE 및 실차 NO_GO를 유지한다.

## 12. 다음 작업 제안
1. 공개적으로 허용된 모델 목록만 조회할 방법을 검토하고, 프로그램 신뢰성과 실행 환경을 먼저 검증한다. 대상이 목록에 있더라도 `download`는 실행하지 않는다. 파일 목록 전용 정식 기능이나 허용된 읽기 전용 메타데이터 인터페이스를 확인한다. 인증 우회·서버 제한 우회는 금지다.
2. 국내 자료의 정확한 버전·파일 목록·크기·중복 여부와 목표 APK/system/Recovery 존재 가능성을 확인한 뒤에만, 별도 연구 경로·임시 및 최종 공간·예상 비용·기존 SD와의 차이 및 기대 효과를 사용자에게 제시한다. 대용량 다운로드는 그 구체적 계획에 대한 사용자 승인 전 시작하지 않는다.
3. Grump의 보관 자료는 사용자가 출처·해시·공유 가능성·정확한 폴더 구성을 확인할 수 있는 문의 후보로만 둔다. 사용자 명시 지시 없는 연락·게시 금지. 원격 자료를 확보해도 국내 실차에 적용하지 않는다.
