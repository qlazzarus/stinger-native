# STG03-09A~D 기존 Gen5 연구 자료 확보 — 결과 리뷰 대기

## 1. 작업 ID
STG03-09A~D, 2026-11-28. STG03-01~08 완료 승인, STG03-09 착수. STG04 미착수, Milestone 1 미달성.

## 2. 작업 목적
국내형 순정 AVN의 Root 접근과 네이티브 앱 연구에 유용한 system·Recovery·업데이트/Engineering 앱과 기존 성공 사례의 정확한 버전 및 자료 확보 가능성을 조사한다. ENC와 snapshot 자체는 최종 목표가 아니며 새로운 직접 근거 전까지 반복 분석을 보류한다. 08의 국내 ENC 판정은 SUPPORTED_HYPOTHESIS, 실제 복호화 및 서명 검증은 미수행이다.

## 3. 수행한 작업
연구자의 두 기술 글, gen5fw 및 iGAS 고정 소스·커밋 이력, GitHub Releases·Issues·재귀 파일 트리, 공식 최신 버전 안내를 조사했다. 연구자 공개 HTML 두 개와 gen5fw의 289바이트 테스트 설정을 별도 디렉터리에 확보하고 인벤토리·해시를 작성했다. ANALYSIS_HOST 환경은 SSH 읽기 전용으로 확인했다. 추가 펌웨어 다운로드나 Ghidra 서버 설치·실행은 하지 않았다. 공개 텍스트에서 기술된 실차 조작은 수행하지 않는다.

## 4. 변경 파일
이 보고서, `docs/UPSTREAM_COMPATIBILITY.md`, `docs/tasks/STG03.md`, `docs/DECISIONS.md`, `ROADMAP.md`. 확보물과 출처·파일별 SHA-256 매니페스트는 Git 제외 `analysis/stg03-09-public/manifest.json`. 기존 `upstream/`의 두 고정 저장소는 변경하지 않았다.

## 5. 실행 명령과 도구
`git log`/`rev-parse`, `rg`, `curl --max-filesize 2097152`, `file`, `wc`, `shasum -a 256`, `cmp`, Python 표준 라이브러리 SHA-256, 공개 GitHub API(릴리스·이슈·트리), SSH의 `uname`, `java -version`, `lscpu`, `free`, `df`, `uptime`. 파일 확보 및 비교 성공, 매니페스트 생성 성공. ANALYSIS_HOST 최초 묶음 조회의 마지막 `command -v`는 미설치로 종료 1; 필요한 앞선 측정은 출력됐다. GitHub API 2개 저장소의 릴리스·이슈·트리 조회는 성공했다. 셸 와일드카드 조사 한 건은 zsh no matches로 실패했고 결과 판단에는 사용하지 않았다. 모든 초기 탐색의 개별 종료 코드를 별도로 보존하지는 못했다.

## 6. 테스트 및 확보 자료의 무결성
| 자료 | 바이트 | SHA-256 | 출처·한계 |
|---|---:|---|---|
| `tucson-research.html` | 25,829 | `d19e0821c1997b163afec127665819cab9ae7c34ba29269e1dd263ccd036033e` | [연구자 Tucson 글](https://xakcop.com/post/hyundai-hack/), 2022년 EU V126 분석의 기술 문서 스냅샷 |
| `gen5-followup.html` | 14,672 | `5bac03ba4ef96b44bfd2e1289338ac15e786f75b8fa5004f4a30f0aeea7d879d` | [연구자 후속 글](https://xakcop.com/post/hyundai-hack-2/), Tucson과 2020 Stinger 사례; Stinger 버전 UNKNOWN |
| `build.prop.TEST` | 289 | `10173639d6ad9e8ad2c9b72d80f258ad89a670a04fa077f1d294caf8126c7d6e` | [gen5fw 고정 커밋 예제](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/zip_password_calculator/build.prop.TEST); Tucson EU 식별 문자열을 가진 TEST 텍스트. 실제 펌웨어에서 추출된 원본이거나 특정 V126 바이너리와 동일하다는 증거는 없다 |

셋 모두 제공자 공개 SHA-256은 확인하지 못했다. 위 SHA-256은 확보한 바이트의 재현·변경 탐지용이며 제조사 진본 인증이 아니다. TEST 파일은 기존 `upstream/gen5fw`의 같은 커밋 사본과 바이트 단위로 일치했다. 테스트용 설정의 모델·지역 정보는 참고용이며 국내 설정·차량 식별자와 동일하지 않다. 연구자 HTML의 직접 공개 문서 이외의 비공개 첨부물은 확보하지 않았다.

기존 소규모 연구 파일 `upstream/gen5fw/partition.dat`는 4,096 bytes, SHA-256 `50970bc11dca68ec751a5303e8fa2de57a10b2eb8d8348dde7a00d1455731c59`; 도구 저장소의 자료일 뿐 특정 차량의 원본 파티션 테이블로 확인되지 않았다. `file`의 Matlab 식별은 heuristic 오인식 가능성이 있어 형식 근거로 삼지 않는다. 쓰거나 실행하지 않았다.

## 7. 확인된 사실
### 기존 사례와 후보 목록
| 우선 후보 | 확인된 출처 및 역할 | 확보·식별 상태 |
|---|---|---|
| Tucson 2018–20 EU Gen5 `TLFL.EUR.SOP.V126.220421.STD_M` | [연구자 글](https://xakcop.com/post/hyundai-hack/)은 `.ver`에서 이 버전과 당시 전체 약 23 GB, `update_package.zip` 227,494,562 bytes를 제시한다. 연구자의 시스템 목록에는 `HKMC_EngineerMode.apk` 2,124,079 bytes 및 `.odex` 1,630,136 bytes가 나오고 `HKMC_SwUpdate.odex` 분석 및 `ImageFileCopy`를 기술한다. | 텍스트와 TEST만 확보. APK/ODEX·system·Recovery 바이너리와 제조사 SHA-256 미확보. 실제 APK 존재에 관한 연구자 보고이지 파일 전달이 아니다. 현재 정확한 V126의 공식 제공 여부 UNKNOWN. |
| Stinger 2020 / 캐나다 장치 / 중동 펌웨어 | [gen5fw README](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/README.md)와 [후속 글](https://xakcop.com/post/hyundai-hack-2/)은 중동 펌웨어 설치 및 수정 후 ADB·전체 과정 성공을 보고한다. | 성공에 사용된 중동형 전체 SW 버전·이미지 해시·현재 확보 경로는 UNKNOWN. Tucson V126과 동일한 버전이라고 볼 근거 없음. 실차 재현 금지. |
| `CK19.CAN.0000.V133.221006` | [gen5fw `checksum.py`](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/checksum.py) 주석의 `ro.build.product` 예제. 2023-02-21 이력 이후 관련 코드에 포함됐다. | 예제 문자열이라는 사실만 확인. Stinger 사례의 실차 원래 버전 또는 성공한 중동 펌웨어의 버전이라는 증거는 없다. 파일·해시·공식 과거 패키지 가용성 UNKNOWN. |
| 국내형 그랜저 iGAS `HYUNDAID.KOR.0000.V141.260114` | [iGAS 연구](https://github.com/atawi44/hyundai-igas-firmware-tools/blob/6396e8b8ea512533cf2b6c43587c89fb2a3c4982/FIRMWARE_ANALYSIS.md)는 해당 버전의 `system.ext4` 약 453 MB 추출과 시스템 구성요소를 보고한다. | 공개 저장소에는 보고서·README·스크립트만 있고 시스템 이미지/APK 본체는 확인되지 않는다. 다른 차량이며 국내 Stinger·LGK 호환성 UNKNOWN. 저자 보고는 독립 검증되지 않았다. |
| 국내 Stinger Gen5 Standard 구버전 | [기아 공식 최신 목록](https://update.kia.com/KR/KO/updateNoticeView/software-version)은 `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`를 표시한다. | 이는 최신 목록의 현재 모델 항목으로, 과거 버전 선택 또는 국내 APK 개별 제공을 입증하지 않는다. 국내 APK의 공개 가능한 원본·크기·해시 UNKNOWN. 같은 SW 문자열만으로 기존 LGK 동일성 미확정. |
| 유럽 Tucson 최신 / 다른 국내 Gen5 Standard | 공식 Navigation Updater 경로가 후보이며 과거 05A에서 Tucson TLe FL 및 국내 Stonic을 선택 가능했고 Tucson의 당시 필요 공간은 49 GB였다. | 현재 버전·용량 및 내부 system/APK 포함은 UNKNOWN. 추가 다운로드는 별도 승인 필요. 이전 05A 보고서의 실제 수치를 우선한다. Gen5W는 비교 참고만. |

과거 GUI 값은 [05A 보고서](STG03_05A_REPORT.md)의 관측 시점에 한정된다.

### 공개 파일·소스와 이력
`gen5fw` 고정 HEAD `8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27`의 실제 `gen5.py`, `checksum.py`, TEST 및 `partition.dat`와 이력을 검토했다. 2025-01-08 HEAD 이력은 날짜 변환기 추가이고 TEST는 2023-05-08 커밋의 예제다. GitHub 재귀 트리 17개 항목, 릴리스 0·첨부 0. 공개 이슈와 [discussion #19](https://github.com/rgerganov/gen5fw/discussions/19)는 사용자 별 앱 바이너리 차이 등 사례를 제시하지만 대상의 본체나 동일성을 증명하지 않는다.

iGAS HEAD `6396e8b8ea512533cf2b6c43587c89fb2a3c4982`의 실제 `hyundai_crack.py`, `README.md`, `FIRMWARE_ANALYSIS.md` 및 5개 커밋을 확인했다. 재귀 트리 3개 파일, 릴리스·첨부 0, 공개 이슈 0. 이들 결과는 조회한 기본 브랜치와 Releases/Issues 범위의 관찰이며 다른 저장소·사적 보유 자료의 부재를 뜻하지 않는다. 도구의 복호화·변조 기능은 실행하지 않았다. gen5fw PARTIALLY_COMPATIBLE은 기존 미국 ZIP 외부 항목명 수준이며 실제 복호화 호환성은 UNKNOWN이다.

### 확보 대상별 상태
- Android system 및 Recovery 이미지: 신규 바이너리 미확보. 이름·목록·연구자 보고만 확인.
- `HKMC_SwUpdate.apk`, `HKMC_EngineerMode.apk`, `ImageFileCopy`: 바이너리·코드 본체 신규 미확보. Tucson의 공개 설명은 APK 및 ODEX 분석 보고이고, 기존 미국 userdata 기록은 APK 등록 흔적이다. 등록과 실제 본체를 구분한다.
- 국내 내비게이션 APK: 공개 개별 바이너리의 신뢰할 출처·버전·크기·해시 미확인. 국내 자료 전체의 잠재적 내부 존재도 미확정.
- 새로 확보한 세 자료는 문서·테스트 텍스트이며 실제 시스템 APK나 Recovery가 아니다.

### ANALYSIS_HOST Ghidra 계획 — 설치 전 평가
ANALYSIS_HOST Fedora: AMD BC-250 x86_64, 6코어/12논리 CPU, 기존 `/usr/bin/java` Red Hat OpenJDK 25, RAM 총 7.5 GiB·가용 3.6 GiB, swap 7.5 GiB, 연구 파일시스템 가용 345 GiB, 조회 당시 load 0.00. 값은 시점에 따라 변한다. 기존 명령 경로에서 Ghidra는 발견하지 못했고 제안 경로도 비어 있다.

[공식 Ghidra 12.2](https://github.com/NationalSecurityAgency/ghidra/releases/expanded_assets/Ghidra_12.2_build)는 ZIP 543 MB, SHA-256 `2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67`; 64-bit JDK 25, 설치 바이너리 최소 약 1 GB 및 시스템 RAM 최소 4 GB가 [공식 요구사항](https://github.com/NationalSecurityAgency/ghidra/blob/master/GhidraDocs/GettingStarted.md)이다. Mac에 이미 보유한 동일 공식 ZIP 내부에 Linux x86_64 ELF `decompile`과 `support/analyzeHeadless`가 있어 아키텍처상 실행 가능성이 높다. **ANALYSIS_HOST에서 실행·동적 의존성·Java 호환성은 아직 시험하지 않았다.** Mac ARM Native 디컴파일러 부재는 계속 기록한다.

승인 시 후보는 `LOCAL_ARTIFACT_DIR/tools/ghidra-12.2/`, 프로젝트는 `LOCAL_ARTIFACT_DIR/analysis/`의 신규 경로. 공식 ZIP 전달·해시 검증 후 별도 사용자 경로에만 압축 해제, ZIP 약 543 MB와 압축 해제 908,573,269 bytes 및 프로젝트·임시 파일을 위해 최소 약 2 GiB를 잠정 예산으로 둔다. `nice`와 headless `-max-cpu 1`, JVM heap 상한 예를 들어 1 GiB로 소규모 사본부터 순차 실행하며 실제 Native·JVM·파일 캐시 총 메모리는 별도이고 하드 상한이 아니다. 현재 시스템 가용 3.6 GiB는 4 GB 전체 RAM 요구사항과 비교할 수 있는 안정적 전용 메모리가 아니다. 서비스 부하·사용 가능 메모리를 실행 직전에 재확인하고 부족하면 실행하지 않는다. 새 설치·실제 실행 전 사용자 승인이 필요하다. sudo, 전역 설치 및 AI 운영 설정 변경은 계획하지 않았다.

## 8. 추론 및 가설
연구자 Tucson V126은 구체적 업데이트 앱·ODEX 및 시스템 설명과 직접 연결되므로, 검증 가능한 동일 버전 system·APK 본체를 찾을 경우 연구 가치가 높다. 국내 그랜저 iGAS V141은 국내 Gen5 시스템 정보에 보조 근거를 제공할 수 있으나 Stinger와 같다고 추론할 수 없다. 원저자에게 공개 배포 가능성을 확인하는 것은 대안이지만 사용자를 대신한 외부 연락은 승인되지 않았다.

## 9. 미검증 사항
중동 Stinger 성공 SW 정확한 버전 및 바이너리, 캐나다 V133과 성공 사례의 관계, 과거 버전의 공식 현행 가용성, 연구자 APK/이미지 공유 가능 여부, 국내 APK·ImageFileCopy 본체, 공식 Updater 개별 파일 제공, ANALYSIS_HOST Ghidra 실행·부하 및 서비스 영향. 등록 기록·파일명과 본체 확보 또는 해시 일치는 다르다.

## 10. 위험 및 제약
펌웨어 및 원본 SD 접근·변경, 대용량 다운로드, 실차·CAN, 자동 복호화·패키징은 하지 않았다. ANALYSIS_HOST 서비스 설정을 변경하지 않았고 서비스 정상 동작을 별도 시험하지 않았다. 공개 성공 사례는 다른 장치에서의 주장일 뿐 국내 차량 성공이나 안전성을 보장하지 않는다. 외부 자료는 비신뢰 입력이며 분석 사본만 사용한다.

## 11. 완료 조건 충족 여부
09A~D의 공개 조사·소규모 자료 수집·해시·ANALYSIS_HOST 설치 전 환경 평가를 수행했다. 핵심 system/Recovery와 두 APK 본체, 동일 성공 버전의 정확한 식별은 확보하지 못해 UNKNOWN이다. 사용자·ChatGPT 결과 리뷰 대기이며 STG04는 미착수다.

## 12. 다음 작업 제안
ANALYSIS_HOST 사용자 영역 Ghidra 12.2 설치·소규모 headless 실행 검증을 별도 승인받고, 기존 미국 APK 라이브러리 사본만 분석해 디컴파일 가능성을 검증한다. 별도로 원저자 공개 자료 또는 공식 Updater의 과거 Tucson V126/국내 Gen5 가능성을 확인하되, 특정 대용량 다운로드가 필요해질 때 모델·버전·공간을 제시해 승인받는다. 신뢰 가능한 공개 system/APK가 발견되면 출처·버전·해시와 별도 분석 범위를 먼저 기록한다. 비공개 출처 접근·실차 재현은 제안하지 않는다.

### 사용자 승인 후 ANALYSIS_HOST Ghidra 설치 및 실행 확인

사용자가 Ghidra 12.2의 ANALYSIS_HOST 설치와 기존 라이브러리 사본에 대한 headless 확인을 승인했다. Mac의 공식 ZIP 569,712,708 bytes를 `LOCAL_ARTIFACT_DIR/tools/ghidra-12.2/`로 전송했고 서버 SHA-256이 공식값 `2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67`과 일치했다. 6,823개 ZIP 항목의 절대경로·상위 경로·symlink를 검사한 후 전용 경로에 압축을 풀었다. 공식 Linux x86_64 Native 디컴파일러의 ELF 형식과 `ldd`상 누락 의존성이 없음을 확인했다. 설치 폴더는 ZIP 포함 약 1.4 GiB다.

`LOCAL_ARTIFACT_DIR/analysis/stg03-09-ghidra/`에 기존 `libUSBEncdecjni.so` 사본과 기존 읽기 전용 분석 스크립트를 두고 CPU 1개, JVM 최대 힙 1 GiB, nice 15로 headless 분석을 시도했다. **Ghidra가 JDK 경로를 찾지 못해 시작 전 실패했으므로 분석이나 Native 디컴파일은 수행되지 않았다.** 서버의 기존 Java 25는 JRE이며 `javac` 명령이 없었다. `JAVA_TOOL_OPTIONS`로 Ghidra의 사용자 설정 위치는 독립 작업 디렉터리로 한정했다. 실패 로그는 해당 작업 디렉터리의 `headless.log`. 재료 원본과 사본의 종료 후 SHA-256은 모두 `2e2af9baa9c6f373b40adec0e4923dde0ed8f1d316bdd73dc6ad23499c6de659`. 실패 후 서버 메모리 가용 3.6 GiB·연구 저장소 가용 344 GiB였다. Ghidra 실행 실패의 숫자 종료 코드는 별도로 캡처하지 못했다. 기존 AI 서비스의 설정을 변경하지 않았으며 서비스 기능 자체는 테스트하지 않았다.

Ghidra가 요구하는 JDK의 별도 설치는 아직 승인받지 않았다. 제안: 공식 [Eclipse Temurin 25.0.3+9 Linux x64 JDK](https://github.com/adoptium/temurin25-binaries/releases/expanded_assets/jdk-25.0.3%2B9), tar.gz 135 MB, 공식 SHA-256 `69264a7a211bf5029830d07bc3370f879769d62ebc5b5488e90c9343a2da0e1f`; `LOCAL_ARTIFACT_DIR/tools/temurin-jdk-25.0.3/`의 사용자 영역에 설치. 압축 해제 크기는 아직 UNKNOWN이며 원본 압축과 설치·검증 작업용으로 1 GiB를 잠정 배정한다. Ghidra 명령에만 이 JDK를 지정하며 서버 기본 Java, 전역 패키지와 AI 설정은 변경하지 않는다. JDK 설치와 재시험은 별도 사용자 승인 전 수행하지 않는다.

### 사용자 승인 후 독립 JDK 설치 및 headless 재시험

사용자가 Temurin JDK 설치와 Ghidra 재시험을 승인했다. 공식 Linux x86_64 Temurin 25.0.3+9 tar.gz 141,282,180 bytes의 SHA-256은 `69264a7a211bf5029830d07bc3370f879769d62ebc5b5488e90c9343a2da0e1f`로 공식 배포값과 일치했다. 압축 항목 486개의 경로·링크 및 형식을 검사한 뒤 `LOCAL_ARTIFACT_DIR/tools/temurin-jdk-25.0.3/jdk-25.0.3+9/`에 설치했다. 압축 원본 포함 438 MiB 사용, `java -version`, `javac -version`은 각각 25.0.3을 표시했다. `/usr/bin/java`는 기존 Red Hat Java 25로 유지됐으며 시스템 전역 설치·설정 변경은 하지 않았다.

재시험은 승인된 `libUSBEncdecjni.so` 사본을 입력으로 `JAVA_HOME`과 PATH를 해당 명령에만 지정하고 `GHIDRA_HEADLESS_MAXMEM=1G`, `nice -n 15`, `-max-cpu 1`, 시간 제한 240초를 적용했다. headless 종료 코드 0, import 성공, 스크립트 오류·디컴파일 오류 없음. 7개 대상 JNI·Native 함수 각각에 의사코드 본문 생성이 확인됐다. 의사코드·로그 및 Ghidra 프로젝트는 `LOCAL_ARTIFACT_DIR/analysis/stg03-09-ghidra/`에만 보존한다. 의사코드는 기계어의 해석 결과로 실제 실행이나 동작·복호화·서명 검증을 뜻하지 않는다. 이번 시험에서는 개별 함수의 추가 기능 주장을 하지 않았다.

입력 사본과 ANALYSIS_HOST 기준 파일의 SHA-256은 재시험 전후 모두 `2e2af9baa9c6f373b40adec0e4923dde0ed8f1d316bdd73dc6ad23499c6de659`이었다. 관찰 시 서버 가용 메모리 3.6 GiB, 저장소 343 GiB, 실행 직후 load average 0.53/0.15/0.04; 연속 측정은 아니므로 최대 자원 사용량 및 서비스 영향은 미측정이다. `-max-cpu 1`은 Ghidra 분석 워커 설정이지 전체 프로세스 CPU 강제 제한을 뜻하지 않으며 JVM 힙도 프로세스 전체 메모리 상한이 아니다. 기존 AI 서비스 설정은 변경하지 않았고 서비스 기능 자체도 테스트하지 않았다. STG04는 미착수다.
