# STG03-10A~D 연구 결과 정리 및 후속 경로 — 리뷰 대기

## 1. 작업 ID
STG03-10A~D, 2026-11-28. 사용자는 STG03-01~09 완료 및 10 착수를 승인했다. STG03 진행 중, STG04 이후 미착수, Milestone 1 미달성.

## 2. 목적
국내형 순정 AVN의 Root 접근과 네이티브 애플리케이션 연구를 우선한다. 기존 Native 의사코드의 증거를 정리하고 ANALYSIS_HOST 환경을 제한적으로 측정하며, 연구자 문의 초안과 다음 비교 자료 후보를 결정한다. ENC 자체를 독립 장기 목표로 확대하지 않는다.

## 3. 수행한 작업
ANALYSIS_HOST에 보존된 Ghidra 12.2의 함수 7개 의사코드를 재사용해 Mac LLVM Thumb 명령어, STG03-08의 원본 DEX/JADX 결과와 대조했다. 원본 함수명과 Ghidra의 자동 자료형·변수명은 구분했다. 부하와 메모리 점검 후 같은 72,816-byte 미국 라이브러리 사본을 별도 프로젝트에 읽어 headless 자원 샘플링을 실시했다. 영어 문의는 [초안](STG03_10_RESEARCHER_DRAFT.md)만 작성했고 발송·게시하지 않았다. 후보 조사에는 기존 05A·09 자료와 공식 최신 목록을 재사용·확인했다. 펌웨어 실행·복호화·서명 검증 및 신규 도구 설치, 추가 펌웨어 다운로드는 하지 않았다.

## 4. 변경 파일
이 보고서와 `docs/STG03_10_RESEARCHER_DRAFT.md`, `docs/UPSTREAM_COMPATIBILITY.md`, `docs/tasks/STG03.md`, `docs/DECISIONS.md`, `ROADMAP.md`. ANALYSIS_HOST의 독립 `LOCAL_ARTIFACT_DIR/analysis/stg03-10-resource/`에 Ghidra 작업 프로젝트, 원시 로그 및 `metrics.json`을 작성했다. 새 연구 분석기는 만들지 않았고 소형 임시 자원 측정 코드만 사용했다.

## 5. 명령과 도구
Ghidra 12.2/Temurin 25.0.3 headless, 기존 JADX 1.5.7·Apple LLVM 21 Thumb 결과, `ssh`, `sha256sum`, `ps`, `systemctl is-active`, `/proc/meminfo`, `/proc/*/stat`·`status`, load average. `GHIDRA_HEADLESS_MAXMEM=1G`, `nice -n 15`, Ghidra `-max-cpu 1`, timeout 240초. 시험 종료 0, 7개 함수 출력·스크립트 오류 0·디컴파일 오류 0. 이전에 존재하지 않는 `verify-thumb.txt` 조회 명령은 종료 2였으며 즉시 같은 함수에 대해 기존 LLVM을 재실행해 호출을 확인했다. 도구 출력의 의사코드는 원본 C 소스나 실제 동작 증명이 아니다.

## 6. 테스트와 무결성
입력 원본 및 시험에 사용한 사본의 SHA-256은 각각 `2e2af9baa9c6f373b40adec0e4923dde0ed8f1d316bdd73dc6ad23499c6de659`로 기준과 일치했다. 기존 파일의 내용 변경은 발견되지 않았다. 라이브러리 내부 실행 파일은 실행하지 않았다.

## 7. 확인된 사실
### A. Native 함수 7개와 호출 흐름
| 함수 | Ghidra 및 LLVM/DEX에서 확인한 범위 |
|---|---|
| `Java_com_mnsoft_navi_NativeCall_checktccAES128` | DEX 선언 `int checktccAES128(String,String,String,int)`. JNI가 세 문자열을 UTF로 변환·반환하고 mode 4는 첫 문자열로 `_checkTccAES128`, 그 외는 둘째·셋째 문자열로 `_fsDecryptAes`를 호출한다. 반환은 내부 결과 0→0, 비영→-1. Thumb `0x70dc–0x70e6`, `0x7136–0x713e`. |
| `_fsDecryptAes` | 고정 데이터에서 64개 문자를 읽어 32-byte 버퍼로 바꾸고 두 경로와 `fs_decrypt_aes`로 전달한다. 이름·자료형은 추정; 실제 키 값은 보고하지 않는다. Thumb `0x542c–0x5482`. |
| `fs_decrypt_aes` | 첫 경로를 입력, 둘째를 출력으로 열고 4096-byte 단위로 읽어 AES-CBC 처리 후 기록한다. `AES_set_decrypt_key`의 인자는 **256비트**이며 마지막 블록에서 끝 바이트에 따른 길이 조정이 보인다. 이 함수에서 전체 패딩 유효성 검증은 확인되지 않는다. Thumb `0x51a6`, `0x51b6`, `0x51dc–0x51ec`, `0x522e–0x5244`, `0x524c–0x525c`. 파일 크기를 구한 뒤 시작으로 되돌리고 별도 명시적 파일 헤더 건너뛰기 동작은 확인되지 않는다. 이것만으로 모든 호출의 입력 형식을 확정할 수 없다. |
| `_checkTccAES128` | 디렉터리를 읽고 정렬·이름 필터를 거쳐 경로 쌍마다 `check_tcc_AES128`을 부른다. 첫 인자가 null이면 별도의 기본 경로를 사용하는 분기도 의사코드와 Thumb `0x6b00–0x6b04`, `0x6f50`에서 확인된다. 이전 08의 'mode 4 실제 유효 조건 미확인'은 그대로 두되 **null 인자가 곧 처리 불가라는 뜻이 아님**을 명확히 한다. 기본 경로의 의미와 현 차량 존재는 미확인. |
| `check_tcc_AES128` | 입력/출력 파일 및 다른 파일/장치 후보를 열고 버퍼·`ioctl` 호출 및 파일 읽기·쓰기를 한다. Thumb `0x854e`, `0x8650`, `0x867c`, `0x869c–0x876c`, `0x87aa`가 Ghidra 구조를 뒷받침한다. 대상 경로와 ioctl의 장치별 의미, 호환성은 확인되지 않는다. 함수명만으로 알고리즘을 단정하지 않는다. |
| `JNI_OnLoad` | VM 환경 획득, 클래스 조회와 JNI 참조 처리 경로가 보인다. 전역 동적 등록 부재 및 실제 Android 서비스 필수 조건은 이 조사로 확정하지 않는다. |
| `Java_com_mnsoft_navi_NativeCall_verifySign` | 두 문자열을 변환해 `_verirySign`에 전달하고 반환한다. 별도 Thumb `0x54ec–0x55ac`의 `_verirySign`에는 파일 읽기, SHA-256, PEM 공개키 읽기 및 RSA 검증 호출이 있다. Java에서는 `.so`와 `.sign`을 전달하고 반환 1을 요구한다. 이는 해당 파일 쌍의 **정적 검증 경로**이지 제조사 OTA 서명, 전체 펌웨어 또는 실제 파일의 검증 성공이 아니다. |

기존 Java 호출 흐름은 `NaviLoading → libCheckUpdateNew → runAESDecodingNew → checktccAES128(null, .enc 경로, .so 경로, 1)`이며 이후 `runRSAVerifyNew → verifySign(.so, .sign, 1)`이다. Kia 분기의 경로는 `/storage/sdcard1/BIN/G40`, 출력은 `/data/data/com.mnsoft.navi/BIN`으로 DEX/JADX에서 관찰된다. 미국 자료의 두 파일명과 일치하는 **정적 호출 경로**이지 실기기에서 실행된 기록은 아니다.

**자료형 주의:** Ghidra는 `_fsDecryptAes`와 `fs_decrypt_aes`를 `void`로 추론했지만 호출자의 `r0` 결과 처리 및 LLVM `0x526a`의 반환 레지스터 흐름이 보인다. 이를 원래 함수 시그니처로 확정하지 않고 명령어와 호출자 근거를 우선한다. 다른 포인터·구조체 해석도 가설이다.

### 국내 ENC·LGK
국내 ENC 연관성은 **SUPPORTED_HYPOTHESIS 유지**. 미국 APK의 명명된 `.enc`→`.so` 처리 경로와 국내 파일명의 유사성은 정적 근거지만 국내 APK의 동일 코드·파일 형식·실제 처리 결과는 미검증이다. 공통 prefix가 APK의 모든 기존 검색 엔트리에서 발견되지 않은 기존 결과도 유지한다. LGK 처리와 이 JNI 경로를 연결하는 직접 근거는 없다. 새 근거가 나오기 전 동일 Native Library·ENC·snapshot 반복 분석을 종료한다. 실제 복호화, 결과 유효성, RSA 서명 검증은 수행하지 않았다.

### B. ANALYSIS_HOST 자원 측정
| 항목 | 관측값 |
|---|---|
| 분석 경과 / 결과 | 16.04초, 종료 0, 7개 함수 출력, 디컴파일 오류 0 |
| 설정 | JVM 최대 힙 1 GiB, Ghidra 분석 워커 1, nice 15; 전체 프로세스 메모리·CPU 하드 상한은 아님 |
| 샘플링 | 약 0.15초 간격 93회; 짧은 피크는 놓칠 수 있음 |
| JVM RSS 최대 | 465,652 KiB (약 455 MiB) |
| Native `decompile` RSS 최대 | 15,452 KiB (약 15.1 MiB), 17회 관측 |
| 자손 프로세스 RSS 합의 최대 | 493,792 KiB (약 482 MiB); 공유 페이지가 있어 실제 고유 메모리와 다름 |
| 가용 RAM | 전 3,756,632 KiB, 후 3,735,692 KiB, 샘플 최소 3,299,500 KiB |
| 시스템 1분 load | 전 0.039, 샘플 최고 0.622; 1분 평균의 표본이지 순간 CPU 사용률이 아님 |
| Swap 사용 | 전·후 및 샘플 최대 4 KiB |
| AI 관련 상태 | `llama-server` 1, `uvicorn` 3, `caddy` 1개 프로세스가 시험 전후 각각 관찰. 시험 후 `llama-server`, `ANALYSIS_HOST-llm-gate`, `ANALYSIS_HOST-llm-client`, `ANALYSIS_HOST-ai-studio`, `caddy` systemd 상태 `active`. 기능 요청·모델 테스트는 하지 않았으며 active만으로 서비스 정상 응답을 보증하지 않는다. |

Ghidra는 프로젝트 사본의 프로그램을 분석하고 펌웨어 라이브러리 자체는 실행하지 않았다. 측정 결과는 이 작은 입력과 관측 시점에 한정되며 큰 이미지의 자원 예측치는 아니다. 원본·사본 해시는 일치했다.

### C. 기존 연구자 문의
[영문 초안](STG03_10_RESEARCHER_DRAFT.md)은 정확한 Stinger 성공 버전·공식 경로, Tucson V126, LGK, 공개 system/Recovery 및 업데이트·Engineering 앱 자료를 질문한다. 사용자 제공 국내 모델·SW 및 미국/국내 외부 구조 차이만 포함했고 식별번호·계정·내부 주소는 넣지 않았다. **게시·발송하지 않았다.**

### D. 비교 후보와 단일 추천
공식 선택/제공 가능성과 실제 다운로드된 내부 구성은 별도다. 아래 비용은 라이선스·네트워크 요금 미확인, 추가 장비 비용 0원을 잠정 전제로 하며 과거 GUI 수치는 현재 확정치가 아니다. 최종 저장·임시·추출·분석 공간을 별도 검토하고 중복 가산하지 않는다.

| 후보 | 출처·버전·지역 및 연구 근거 | 용량·중복·가치 |
|---|---|---|
| A 기존 Tucson V126 | `TLFL.EUR.SOP.V126.220421.STD_M`, EU Gen5. [저자](https://xakcop.com/post/hyundai-hack/)가 `update_package.zip`, system·Recovery 목록 및 Engineering APK/ODEX와 SwUpdate ODEX를 분석했다고 직접 기술. 공개 system/APK 바이너리·정확한 동일 버전의 현재 공식 제공 여부 UNKNOWN. | 당시 전체 약 23 GB, 외부 ZIP 227,494,562 bytes; 현재 크기·비용 UNKNOWN. 미국 최신과 다른 차종·버전이므로 동일 파일 여부 UNKNOWN. 동일 버전 확보가 확인되면 연구 일치도가 가장 높음. |
| B 공식 현행 Tucson TLe FL | [현대 공식 목록](https://update.hyundai.com/EU/EN/updateNoticeView/software-version)은 `TLFL.EUR.SOP.V140.251023.STD_M`, `TLCS.S5AMN.EU`, EU Gen5를 표시. 05A 당시 Updater에서 선택 가능. 동일 차종의 과거 V126에는 연구자가 system·Recovery 및 두 앱 관련 분석을 보고했으나 **현행 V140의 내부 구성·접근 가능성은 UNKNOWN**. | 05A 당시 필요 49 GB, 데이터 25 GB; 10 GiB 운영 여유 포함 약 59.74 GB + 추가 임시·결과 공간 미상. 최신 수치·요금 UNKNOWN. 미국 파일과 동일성 UNKNOWN. 공식 선택과 공개 연구의 연결성이 비교적 좋음. |
| C 국내 다른 Gen5: 2020 Stonic | [기아 공식 목록](https://update.kia.com/KR/KO/updateNoticeView/software-version) `YBCS.S5ALC.KR`, `YB_CUV_20MY.KOR.SOP.061.250114.STD_H`; 05A 당시 선택 가능. 국내 동일 세대·지역이라는 관련성은 있으나 system/Recovery 또는 두 앱 본체의 제공·내부 접근을 뒷받침하는 해당 패키지의 직접 증거는 없음. | 05A 당시 필요 23 GB, 데이터 13 GB; 10 GiB 여유 포함 약 33.74 GB + 추가 미상. 최신 수치·요금 UNKNOWN. 기존 국내 Stinger와 부분 중복은 가능성일 뿐 해시 미확인. |
| D 공식 국내 Stinger | 공식 `CKCS.S5ALC.KR`, `CK_20MY.KOR.SOP.061.250114.STD_H`, 국내 Gen5. 기준과 SW 문자열이 같아 직접적 차종 관련성은 높지만 다운로드 패키지의 LGK 동일성 및 system/Recovery·앱 확보 근거는 없음. | 05A 통합 차종 화면 필요 23 GB, 데이터 12 GB; 10 GiB 여유 포함 약 33.74 GB + 추가 미상. 당시 GUI가 19MY 문자열로 잘려 20MY와 정확한 연결도 재확인 필요. LGK 중복 가능성만 있고 SHA-256 비교 전 UNKNOWN; 요금 UNKNOWN. |
| E Stinger 성공 사례 중동형 | [gen5fw](https://github.com/rgerganov/gen5fw) 저자의 2020 Stinger 성공 보고와 가장 직접 관련되나 정확한 중동 SW·공식 동일 버전 가용성 UNKNOWN. 성공 사례와 별도로 저자가 system/Recovery·앱 구성 설명을 제공하지만 정확히 어느 바이너리와 일치하는지는 미확인. | 용량·요금·중복 UNKNOWN. 정확한 버전과 신뢰 가능한 출처를 확인하면 우선순위 재평가. |

**다음 다운로드 추천: B, 공식 유럽 Tucson TLe FL Gen5 Standard V140.** 공식 현행 목록과 기존 Updater 선택 확인이 있고 같은 차종 V126의 연구 문서에서 목표 system/Recovery·앱 자료의 구체적 실마리를 제공하기 때문이다. V140에 같은 내부 파일이 있거나 접근 가능하다는 뜻은 아니다. A 또는 E의 정확히 일치하는 바이너리를 신뢰 가능한 출처에서 확보할 수 있다는 새 근거가 먼저 나오면 그때 결정을 재검토한다.

Mac의 이전 최종 가용 약 38 GiB는 과거 B의 49 GB 필요 표시와 운영 여유 10 GiB를 충족하지 못한다. ANALYSIS_HOST은 최근 가용 약 343 GiB이나 Updater가 그 경로를 임시·최종 저장 대상으로 안전하게 사용할 수 있는지는 UNKNOWN이다. 실제 다운로드 전 현재 용량·원본 SD 분리·임시/최종 경로·필요 공간과 기존 자료 비충돌을 다시 확인하고, 필요한 저장 방식과 다운로드는 별도 승인받는다. 어떤 후보도 이번에는 다운로드하지 않았다.

## 8. 추론 및 가설
미국 APK의 파일명·JNI 연결은 국내 ENC를 연구할 단서이지만 국내 AVN에서 해당 코드가 실행된다는 근거가 아니다. mode 4의 장치/파일 `ioctl` 경로는 특정 플랫폼 의존성을 시사하지만 장치와 알고리즘을 확정하지 않는다. Tucson V140은 문서가 풍부한 V126과 동일 차종이어서 다음 비교 자료로 유용할 가능성이 있지만 내부 파일·복호화 가능성은 미검증이다.

## 9. 미검증 사항
국내 앱·Root/네이티브 실행·LGK의 코드 경로, 실제 복호화 및 서명 성공, mode 4 장치 의미, OTA 서명 신뢰, Stinger 성공 중동 버전, V126의 현 공식 제공, V140의 system/Recovery·시스템 앱 본체 및 ANALYSIS_HOST을 Updater 저장소로 사용할 수 있는지. 공개 성공 사례를 국내 차량의 성공으로 해석하지 않는다.

## 10. 위험 및 제약
원본 SD·실차·CAN 접근과 원본 변경, 추가 펌웨어 다운로드, 복호화·펌웨어 실행·재패키징, AI 운영 설정 변경은 하지 않았다. RSS는 공유 메모리 중복과 표본 간 피크 누락이 있고 서비스는 상태만 조사했다. Ghidra 의사코드의 자동 시그니처·자료형은 원래 소스가 아니다.

## 11. 완료 조건
기존 의사코드 7개 검토, 08 결과 보완, 제한적 자원 측정, 문의 초안 및 단일 추천을 수행했다. 미검증 사항을 남긴 **수행 결과 리뷰 대기**이며 단계 완료는 사용자·ChatGPT 승인 이후다. STG04 미착수, Milestone 1 미달성.

## 12. 다음 작업 제안
문의 초안의 내용을 사용자가 검토한다. 게시나 외부 연락은 별도 명시적 지시가 있어야 한다. 선택된 B는 다운로드 전 용량·경로·현재 공식 버전·동일 연구 자료의 신규 가용성을 확인한 뒤 별도 승인을 받는다. 추가 직접 근거 없이 동일 라이브러리, ENC, ZIP 또는 snapshot 반복 분석은 하지 않는다.
