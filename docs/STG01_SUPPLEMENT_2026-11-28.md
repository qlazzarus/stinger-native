# STG01 보완 조사 및 기존 평가 재검토 — 부분 결과

## 1. 작업 ID
STG01-SUPP-20261128. 기존 STG01~06 작업 ID와 충돌을 피하기 위한 독립 보완 조사. 조사일 2026-11-28 (KST). **부분 수행, 리뷰 대기**. 첨부 요청은 마지막 문장이 잘린 상태로 제공됐다.

## 2. 작업 목적
공개 연구와 도구를 기존 국내 Stinger Gen5 Standard 증거에 대조하고, 안전한 오프라인 후속 연구의 우선순위를 평가한다. 기존 단계 승인이나 실차 접근 판정 변경은 목적이 아니다.

## 3. 수행한 작업
로드맵, Baseline, 기존 STG02~06 보고서와 백로그, 도구 목록 및 Git 상태를 조회했다. 요청된 주요 공개 저장소, 선택된 소스, 커뮤니티 초대 페이지와 포럼을 웹으로 열었다. gen5w-utils의 로컬 복제를 시도했으나 DNS 해석 실패로 확보하지 못했다. 전체 소스·이력·이슈·릴리스 전수 조사는 아니다. 추가 장치나 펌웨어에 접근하지 않았다.

## 4. 변경 파일
이 보고서만 추가했다. 기존 승인 이력이나 보고서를 덮어쓰지 않았다.

## 5. 실행한 명령
`cat`, `sed`, `rg`, `ls`, `find`, `git status --short`, `git log -5 --oneline` 및 `git clone --quiet https://github.com/Helloyunho/gen5w-utils.git /private/tmp/stinger-gen5w-utils-research`. 공개 웹 조회. 클론은 DNS 실패, Git log는 커밋 부재로 실패했다.

## 6. 테스트 결과
새 도구 실행이나 펌웨어 복호화 시험은 수행하지 못했다. 웹 소스 정적 열람 결과는 실제 호환성 시험이 아니다. 로컬 펌웨어 보존 해시를 이번에 재계산하지 않았으며, 기존 보고서의 결과를 인용한다.

## 7. 확인된 사실

### 기준 상태와 기존 자료
- **CONFIRMED**: 현재 [로드맵](../ROADMAP.md)은 STG03 전체와 STG04 완료 승인, STG05 조사 완료 승인, STG06 PREP 완료 승인 및 실차 ADB·Root NO_GO다. 요청서의 STG03 리뷰 대기·STG04 미착수는 이전 시점이다. Milestone 1 미달성은 같다. `git log`상 현재 저장소에는 커밋이 없고 파일은 untracked여서 프로젝트 Git 이력을 확인할 수 없다.
- **CONFIRMED, 기존 기록**: 국내 SD RAW의 ANALYSIS_HOST 사본과 추출본, US Stinger V140 및 EU Tucson V140 사본은 [STG03 통합 보고서](STG03_FINAL_REPORT.md)에 기록돼 있다. 국내 `upgrade.lgk` 내부, 국내 system/Recovery와 Engineering APK는 UNKNOWN. 해외 ZIP 내부도 평문 미확보. 국내 SD RAW는 내장 eMMC 백업이 아니다. 이 자료의 현재 존재 및 해시는 이번에 재검증하지 않았다.
- **CONFIRMED, 기존 기록**: 미국 APK에서 ENC 처리 관련 AES-CBC 256-bit 설정 호출과 별도 RSA 검증 호출이 관찰됐지만 실제 복호화나 국내 코드 동일성은 확인되지 않았다. [STG03-08](STG03_08_REPORT.md), [통합 보고서](STG03_FINAL_REPORT.md). `src/`에는 LGK, ZIP, sparse, DEX용 별도 정적 분석 도구가 있다.
- **CONFIRMED, 사용자 제공**: 사용자가 최근 Engineering Mode 진입을 시도했으나 실패했다고 알렸다. 구체적 방법·화면·시간·부작용은 제공되지 않았다. 이를 진입 불가능이나 차량 이상으로 확대하지 않는다.

### 신규 도구: 실제 소스 기준
출처 [gen5w-utils](https://github.com/Helloyunho/gen5w-utils), 웹에서 관찰한 main 이력 최신 커밋 [c8d6bc476dd983c1fbf7c311f201e6f0d4aed47f](https://github.com/Helloyunho/gen5w-utils/commit/c8d6bc476dd983c1fbf7c311f201e6f0d4aed47f), 2024-02-11. 아래 개별 페이지는 main으로 열람했으므로 이 커밋의 바이트와 독립적으로 대조하지 못했다. 대상은 작성자 설명상 Gen5W이며 지역·버전은 개별 입력마다 명시되지 않음. 국내 061에서 재현 안 함. 라이선스 Apache-2.0. Python 3, Crypto 모듈, APKTool·smali 및 Android 4.4.2 system dump 등은 기능에 따라 요구된다. 전체 의존성 고정 버전은 미확인.

| 대상 | 소스에서 확인한 동작과 한계 | 현재 차량 관련성 |
|---|---|---|
| [tarlist_decrypt.py](https://github.com/Helloyunho/gen5w-utils/blob/main/tarlist_decrypt.py) | `decrypt_tarlist`는 각 바이트 XOR 0x11, 출력 파일 생성. 암호학적 인증은 하지 않음. | 별도 TarList 자료와 국내 LGK의 대응 미확인. |
| [decrypt_navi.py](https://github.com/Helloyunho/gen5w-utils/blob/main/decrypt_navi.py), [decrypt_aes128](https://github.com/Helloyunho/gen5w-utils/blob/main/utils/decrypt_aes128.py) | 하드코딩된 16바이트 키와 IV를 AES-128-CBC에 전달하고 패딩 제거, 별도 파일 출력. 키는 uagentd 분석에서 찾았다는 코드 주석. 서명 확인은 이 함수에 없음. | US APK의 256-bit 인자와 차이는 새 비교 근거이나 두 형식이 반드시 비호환이라는 증거는 아님. 국내 `.enc`가 해당 sw_backup 포맷인지 미확인. |
| [parse_ver.py](https://github.com/Helloyunho/gen5w-utils/blob/main/parse_ver.py) | `parse_ver`는 구분자 `|`, 버전·차종 코드 및 항목별 CRC32·크기를 파싱; CRC 검증은 하지 않음. | 국내 `.ver` 존재는 기존 보고서에서 확인. 문법 대조 및 실제 파싱 미수행. |
| [parse_update_info.py](https://github.com/Helloyunho/gen5w-utils/blob/main/parse_update_info.py) | 첫 줄 브랜드·지역·버전과 경로별 SHA-224 문자열을 파싱; 해시나 RSA 서명 검증은 하지 않음. | 국내 대응 파일 확보 여부 미확인. |
| [unpack_apk.py](https://github.com/Helloyunho/gen5w-utils/blob/main/unpack_apk.py), [odex_to_dex.py](https://github.com/Helloyunho/gen5w-utils/blob/main/odex_to_dex.py) | APKTool, 인접 ODEX와 system framework를 사용해 baksmali/smali 변환. 두 스크립트는 `shell=True`와 경로 문자열을 결합하므로 신뢰하지 않는 이름을 그대로 넘기는 실행은 위험. | 국내 대상 APK와 framework 미확보. 실행하지 않음. |
| [sha224_gen.py](https://github.com/Helloyunho/gen5w-utils/blob/main/sha224_gen.py), [sha256_gen.py](https://github.com/Helloyunho/gen5w-utils/blob/main/sha256_gen.py) | 약 16 MiB 단위 해시들의 이진 연결을 다시 해시한다. 일반 파일 전체 SHA와 다르며 디지털 서명 확인이 아님. | 국내 파일의 해당 방식 사용 여부 UNKNOWN. |

일곱 요청 파일 모두 저장소 최상위 목록에서 존재 확인. 파일명 수정은 필요 없다. 생성·서명·패치 도구는 프로젝트 정책상 실행하지 않는다. 기존 [gen5fw](https://github.com/rgerganov/gen5fw)는 해외 `update_package.zip`/Android 업데이트 연구이며 국내 LGK 직접 지원은 미확인. [iGAS 도구](https://github.com/atawi44/hyundai-igas-firmware-tools)는 ZipCrypto에 대한 알려진 평문 기반 후보이며 LGK용이 아니다. 기존 `stinger_zipcrypto_probe.py`는 이전 자료로 이미 부분 검토했으며 새 공격 성공은 확인하지 않았다.

### 커뮤니티·프로젝트
- **CONFIRMED, 작성자 기술**: [cantcs](https://github.com/cantcs/HKG_Gen5W_ReverseEngineer)는 Gen5 Android Telegram과 Helloyunho의 Gen5W Android 연구, superdavex·UnjustifiedDev의 기여를 언급한다. Ioniq Dev는 Gen5 Linux 중심이라고 기술한다. 이는 본인의 연구 대상 설명이지 모든 Gen5 Standard의 OS 결정 근거가 아니다. 실제 사용자의 국내 AVN OS·SoC는 여전히 UNKNOWN.
- **CONFIRMED, upstream 범위**: [NEMESIS](https://github.com/xwtk/hmg_nemesis)는 Android Gen5W `S5W_M`, 250818 이후 확인 버전을 명시하며 `S5W_L`을 제외한다. OTA에 의존하지 않는 두 번째 경로도 있다. [릴리스](https://github.com/xwtk/hmg_nemesis/releases)에서 1.17.1, 짧은 커밋 `48b0e39`를 관찰했다. 국내 Standard 미지원은 명시된 지원 범위 밖이라는 의미이며 기술적 불가능성의 증거가 아니다. 국내 버전 지원 및 근본적 미지원 이유는 미확인. 사용하지 않았다.
- **CONFIRMED, 작성자 주장**: [gen5w-kr](https://github.com/Chunwol/gen5w-kr)는 국내 Gen5W 무선 투사·HUD를 대상으로 하며 실차 검증 중이니 설치하지 말라고 공지한다. [SOURCE.md](https://github.com/Chunwol/gen5w-kr/blob/main/SOURCE.md)는 NEMESIS를 별도 선행 조건, Mobis Gen5W 소스를 별도 출처로 언급한다. 이는 국내 Gen5 Standard 소스 확보나 포팅 성공의 증거가 아니다.
- **CONFIRMED, 작성자 주장**: [Ultimate Wireless Projection](https://github.com/distantsoil/ultimate-wireless-projection)은 Gen5W에서 Wi-Fi/Bluetooth 기반 무선 투사와 HUD·계기판 길안내를 기술하고 한국 EV6를 빌드 후보로 기재한다. 대상 차량 또는 국내 Standard 지원이 아니다. 내부 서비스 코드와 차량별 호환성은 아직 심층 검증하지 않았다. STG09 참고로만 보관한다.
- **CONFIRMED, 접근 상태**: 우선 [Android Modd](https://t.me/+1E4AJutHbvhkZjU1), [Ioniq Dev](https://t.me/+GeTwB_AD7utjNmVk)는 공개 초대 화면만 보였고 게시물은 확인하지 못했다. [Discord](https://discord.gg/KpwrAeHmQJ)는 JavaScript 필요, [4PDA](https://4pda.to/forum/index.php?showtopic=951764&st=740)는 403이다. 사용자가 원하면 직접 가입·열람 후 출처 URL, 게시일, 모델·SW가 있는 공개 가능한 내용을 제공할 수 있다. 계정 생성·로그인·연락은 하지 않았다.
- **CONFIRMED, 사례 한정**: [Stinger Forum](https://stingerforum.org/threads/engineering-mode-on-2025-software.31173/)에는 한국 수입 2018 차량의 진입 실패 보고 및 별도 차량의 암호 실패 보고가 있다. 자동 생성 조언도 포함되어 있으며 성공·원인·현재 Baseline의 재현 근거가 아니다. Reddit의 [xwtk 글](https://www.reddit.com/r/CarHacking/comments/1xe5atb/achieved_root_execution_on_hyundaikia_cars/)은 본인을 NEMESIS 작성자라고 밝히고 Gen5W를 대상으로 설명한다. [다른 토론](https://www.reddit.com/r/CarHacking/comments/1x9x72z/some_wild_stuff_has_been_going_down_in_the/)은 원본 기술 검증 자료로 쓰지 않았다. [기존 이슈 #37](https://github.com/rgerganov/gen5fw/issues/37)은 조회 화면에 답변이 보이지 않았다.

### 백업·복구
- **CONFIRMED, 다른 제품**: Telechips 계열 [공개 개발보드 가이드](https://topst.ai/tech/docs?page=Quick+Guide%2FAI-G+Quick+Guide.md)는 해당 보드의 FWDN USB 부트와 펌웨어 다운로드를 설명한다. 이것은 쓰기 없는 덤프, 국내 AVN의 SoC·포트·부트 모드 또는 벽돌 복구 증명이 아니다.
- **BLOCKED**: 국내 AVN의 부품 번호, SoC, eMMC, bootloader, recovery, 인증·접근 경로 및 전수 백업과 검증된 복구 절차 부재. 제품 라벨 또는 동등 버전의 공식 하드웨어/서비스 자료와 검증된 오프라인 이미지가 선행돼야 한다. FWDN 명령·차량 연결은 수행하지 않았다.

## 8. 추론 및 가설
- **INFERRED**: 공통 병목은 Engineering 진입 한 가지만이 아니라 국내 시스템·업데이트 처리 코드와 검증된 내장 저장소 복구 수단의 부재다. 사용자의 단일 실패는 메뉴 제거, 암호 변경 또는 OS 식별의 근거가 아니다.
- **INFERRED**: 공개 Gen5W 코드의 AES-128과 기존 미국 APK의 AES-256 관련 관찰은 서로 다른 처리 계층·제품·버전일 가능성을 제기한다. 실제 입력 형식 및 평문·독립 무결성 검증 전 호환성 판단 금지.
- **INFERRED**: 신규 iGAS known-plaintext 도구는 해외 ZIP의 추가 정적 조사 후보가 될 수 있으나 동일 V126 키 재시도와 달리 구체적 새 방법인지는 기존 소스 및 데이터 대조가 필요하다. 국내 LGK 복호화 경로로 간주하지 않는다.

## 9. 미검증 사항
전체 저장소와 모든 이슈·릴리스·포크·외부 인용 및 모든 연구자의 관계, 국내 구버전의 공식 확보 가능성, Gen5W의 국내·해외 차이의 코드 수준 비교, NEMESIS 내부 동작 및 HUD 서비스 구조는 전수 검토하지 못했다. 신규 도구 로컬 확보·재현 시험, 국내 `.ver` 실제 파싱, AES 적용 여부, 공식 Mobis 소스 V039의 정확한 출처·차량 대응도 미검증이다. 요청서의 마지막 문장이 잘려 후속 요구사항 존재 여부는 알 수 없다.

## 10. 위험 및 제약
로컬 Git 네트워크는 DNS 실패; 웹 조회는 가능했으나 파일 저장과 전체 이력 확보는 하지 못했다. 외부 코드는 신뢰하지 않는 입력이다. 실차·원본 SD·외부 하드웨어 접근, 프로그램 설치, 펌웨어 실행·변경·재패키징, 커뮤니티 로그인·게시를 하지 않았다. 실차 시험 L2~L5 NO_GO, L1 별도 승인 필요라는 기존 판정을 유지한다.

## 11. 완료 조건 충족 여부
**부분 완료; 전체 보완 연구 미완료.** 공개 근거의 초기 정리와 도구 일부 소스 확인, 범위 재평가는 수행했다. 요청된 로컬 저장소 확보, 전체 이력·이슈·포크 조사, 국내 펌웨어 대상 읽기 전용 시험 및 사용자 리뷰·승인은 미완료다. 기존 완료 단계는 변경하지 않는다.

## 12. 다음 작업 제안
1. 허용된 네트워크에서 정확한 커밋의 소스 사본을 확보하고 해시·라이선스·의존성을 기록한다. `shell=True` 경로 처리와 출력 경로를 먼저 검토한다.
2. 국내 추출본의 `.ver` 사본을 읽기 전용으로 파싱해 기존 manifest의 크기와 비교한다. 복호화는 별도 출력 경로와 평문 구조·독립 무결성 확인 기준을 먼저 정한 뒤 평가한다.
3. [gen5w-kr 소스 안내](https://github.com/Chunwol/gen5w-kr/blob/main/SOURCE.md)의 공식 Mobis Gen5W 원본 출처·버전을 추적하고, 국내 Standard와의 관계를 먼저 검증한다.
4. 공식 하드웨어 자료 및 연구자 답변을 계속 확인한다. 백업·복구 증거와 국내 구성요소 확보 전 실차 ADB·Root 본 작업 NO_GO를 유지한다.
