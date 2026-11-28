# STG01-CROSS-01 — Gen5 / Gen5W 플랫폼 및 Root 비교

## 1. 작업 ID·범위

STG01-CROSS-01, 2026-11-28 KST. 사용자가 PC 정적 연구 결과의 완료를 승인했다 (APPROVED). 기존 STG02~06, STG01 보완 A~C, NUDL 및 해외 펌웨어 보고서를 먼저 확인하고 새 질문에 필요한 공개 소스와 기존 증거를 대조했다. 기존 SD·ENC·LGK를 반복 스캔하거나 펌웨어·차량을 실행·변경하지 않았다. NUDL CLOSED_WITH_LIMITATIONS, 국내 자료 반복 분석 PAUSED, 외부 자료 WAITING_FOR_EVIDENCE, 실차 ADB·Root NO_GO, Milestone 1 미달성을 유지한다. STG03·04 및 STG05 조사 승인도 그대로다.

`CONFIRMED`는 출처 내용 또는 지정된 파일에 대한 관찰이 확인됨을 뜻하며, 외부 연구자의 실차 주장을 독립 재현했다는 뜻이 아니다. `INFERRED`는 근거 기반 추론, `UNVERIFIED`는 아직 판단 불가, `BLOCKED`는 필수 근거 부족, `NOT_APPLICABLE`은 명시 지원 범위 밖이다. 별도 명시가 없으면 국내 기준차에 대한 적용 여부는 UNKNOWN이다. 표: 플랫폼 (`analysis/stg01-cross-01/platform_comparison.tsv`, 로컬 비공개), Root 전제 (`analysis/stg01-cross-01/root_prerequisites.tsv`, 로컬 비공개), 공통 구성요소 (`analysis/stg01-cross-01/shared_components.tsv`, 로컬 비공개), 근거 색인 (`analysis/stg01-cross-01/evidence_index.tsv`, 로컬 비공개). `analysis/`는 Git 제외 대상이다.

## 2. 플랫폼 비교와 근거 수준

| 대상 | 확인된 근거 | 국내 차량에 옮길 수 없는 제한 |
|---|---|---|
| 유럽 Tucson 2020 Gen5 | 저자는 TCC893X, Linux 3.1.10, Android 계열, LK/U-Boot와 recovery를 기술했고 분석 펌웨어는 `TLFL.EUR.SOP.V126.220421.STD_M`이다. [1차 연구](https://xakcop.com/post/hyundai-hack/), [후속 연구](https://xakcop.com/post/hyundai-hack-2/). | 특정 해외 시험 사례다. RAM·저장소 용량·Secure Boot·국내 동일성은 미확인. |
| 해외 2020 Stinger | 연구자 글은 협력자의 차량에서 다른 지역 펌웨어 사용 후 ADB 및 전체 Root 과정 성공을 보고한다. | 차량/지역과 정확한 성공 SW·원본 해시·독립 재현 로그는 미확보. Tucson V126이나 CAN V133을 성공 버전으로 대입하지 않는다. [STG03-09](STG03_09_REPORT.md). |
| 국내 CKCS Gen5 | 기준 SW 및 내비·지도는 사용자 baseline. 국내 LGK·ENC, `.ver`·이미지 인벤토리와 한정 CRC만 확인했다. | 실제 SoC·CPU ABI·RAM·내장 저장소·Android/Linux·커널·bootloader·Secure Boot·파티션·Recovery·파일시스템·ADB·무선/USB 및 Engineering은 미확인. SD 파일 형식은 OS 식별 근거가 아니다. [A](STG01_SUPPLEMENT_2026-11-28_A.md), [C](STG01_SUPPLEMENT_2026-11-28_C.md). |
| Android Gen5W S5W_M | NEMESIS 연구자는 특정 EV6·260507에서 TCC803x/Android 4.4.2와 OTA agent 동작을 보고한다. [DSP 연구](https://raw.githubusercontent.com/xwtk/hmg_nemesis/main/01-DSP-OTA-troubleShooter.md). 실제 [native Makefile](https://raw.githubusercontent.com/xwtk/hmg_nemesis/main/NEMESIS%20Source/native/Makefile)은 armv7a Android API 19를 지정한다. | Makefile은 해당 산출물의 빌드 타깃이며 모든 Gen5W 또는 국내 차량의 CPU 판별이 아니다. RAM·실제 커널·부트 보안은 이 자료만으로 확정 불가. |
| Linux 계열 Gen5W | [cantcs 연구](https://github.com/cantcs/HKG_Gen5W_ReverseEngineer)는 Gen5W에 Android와 Linux 계열이 있다고 구분하고, 자신의 본문은 Android 사례임을 명시한다. NEMESIS는 S5W_L을 지원 대상에서 제외한다. | S5W_L 전 기기의 하드웨어·커널·지원기능을 일반화하지 않는다. |

**판정:** Gen5W를 화면과 Wi-Fi만 바꾼 동일 플랫폼으로 볼 근거는 없다. 적어도 문서화된 예시에서 SoC 세대, OTA 구성, Android/Linux 계열과 지원 대상의 차이가 존재한다. 다만 사례별 대상과 증거가 달라 두 세대 전체가 언제나 완전히 다른 SoC·OS라는 주장도 할 수 없다. RAM·내장 용량, Secure Boot, Wi-Fi·USB 포트 구성 및 순정 CarPlay/Android Auto의 국내 구현은 UNKNOWN이다. 이름이 비슷한 Recovery나 Linux 커널을 같은 바이너리로 취급하지 않는다.

## 3. 해외 Gen5 Root 사례의 구조

[원 저자](https://xakcop.com/post/hyundai-hack-2/)는 Tucson 연구에서 서명 검증을 관찰하고 별도의 부트·Recovery 처리 경로 및 시스템 구성 조사에 이르렀다. Engineering Mode의 ADB 관련 기능 표시 정책을 확인한 다음, **변경된 시스템 이미지를 쓰는 실차 작업**을 통해 협력자의 해외 2020 Stinger에서 ADB 연결을 보고했다. 이후 stock firmware 내 setuid `amossu`와 전체 Root 체인을 저자가 성공했다고 기술한다. 저자의 차량과 실제 Stinger 검증 협력자는 다르다. **ADB 연결과 권한 상승은 별개 단계**이며, 전체 Root 성공은 저자의 보고이지 우리가 원본 파일·로그로 독립 재현한 사실은 아니다. 국내 차량에서는 두 단계 모두 UNKNOWN이다.

전제는 해당 버전의 복구/부트 처리, 파일 검증 및 이미지 호환성, Android 앱·기능 설정, USB ADB 동작 및 인증, `amossu` 본체·소유자·setuid mode·마운트/SELinux 제약이다. 이름만으로 유효 권한을 알 수 없다. 정식 OTA 서명과 별도의 recovery 처리 경로를 혼동하지 않는다. 원본 [고정 gen5.py](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/gen5.py)는 이미지 이름·offset과 암호화 컨테이너 처리를 기술하는 코드이며, 범용 Root 도구나 국내 LGK 지원의 증거가 아니다. 이미지 생성·수정·설치 및 실차 절차는 수행하지 않았다. 내장 저장소를 포함하는 검증된 백업·복구가 없으므로 재현은 NO_GO다.

## 4. NEMESIS: 최초 특권과 이후 실행을 분리

공개 [S5W_M 지원 범위](https://github.com/xwtk/hmg_nemesis)는 특정 Android Gen5W에 한정되며 S5W_L을 제외한다. [DSP 경로 기술 문서](https://raw.githubusercontent.com/xwtk/hmg_nemesis/main/01-DSP-OTA-troubleShooter.md)는 특정 EV6/260507의 `otaagentd` 처리 순서에서 보조 실행이 서명 자료 검증보다 앞섰고 해당 자식이 uid 0이었다고 작성자가 보고한다. 이는 최초 권한 경계에 대한 사례이지 모든 버전의 서명 검증 부재가 아니다.

별도의 [실제 USB 경로 소스](https://raw.githubusercontent.com/xwtk/hmg_nemesis/main/USB%20package%20path/make_nemesis_installer.py)는 특정 순정 추출기 동작, Android 앱 설치, 제조사 서비스와 init 설정을 가정한 초기 실행 및 별도 바이너리·앱 배치를 나타낸다. 이는 소스의 의도 및 작성자 설명이며 순정 추출기·서비스 본체를 여기서 독립 분석한 결과는 아니다. [native Makefile](https://raw.githubusercontent.com/xwtk/hmg_nemesis/main/NEMESIS%20Source/native/Makefile)은 Android NDK, armv7a API19 및 zlib를 참조한다. [실행 환경 문서](https://raw.githubusercontent.com/xwtk/hmg_nemesis/main/03-Debugging-Execution-Interface.md)는 설치 후 manager APK, native CLI, watchdog, 서비스 관리자 및 privileged socket을 분리한다. 설치 이후 privileged channel의 기능을 최초 Root 획득 근거로 간주하지 않는다.

연구에 재사용할 것은 **권한 경계, 실행 순서와 서명 확인 시점, 앱/서비스·init 간 호출 관계를 대조하는 질문**이다. 바이너리·APK·패키지나 특정 서비스를 국내 Gen5에 이식할 근거는 없다. Wi-Fi는 설치 후 기능에 관한 것이며 초기 Root 진입의 일반 조건으로 확인되지 않았다. 위 NEMESIS `main` 링크는 웹에서 실제 파일을 읽었으나 **이번 조회의 정확한 HEAD commit을 독립적으로 고정하지 못했다**. 가변 소스이므로 이전 보고서의 `1467e54...`에 현재 소스 내용을 귀속하지 않는다. 소스 전체·모든 이슈를 감사한 것도 아니다. `cantcs/tc-write-misc.c`는 misc 블록 장치를 쓰는 실제 C 코드이나 실행하지 않았고 국내 장치 경로 증거가 아니다.

## 5. 공통 구성요소와 국내 적용성

- 국내 `.ver`와 고정 Gen5W parser의 구문·357개 경로/크기 및 CRC 표본은 기존 A~C 근거다. 업데이트 **목록 문법의 유사성**이며 시스템 업데이트 구조나 취약성의 공유가 아니다.
- EU V140 기록에 `com.hkmc.system.app.engineering` / `HKMC_EngineerMode.apk`와 `com.hkmc.system.app.swupdate` / `HKMC_SwUpdate.apk`가 등록돼 있지만 APK 본체는 확보되지 않았다. Gen5W의 서비스 이름과 같은 접두사가 있더라도 코드·권한·서명·버전의 동일성은 UNKNOWN이다. [STG03-11](STG03_11_REPORT.md).
- 기존 미국형 JNI의 정적 호출 체인은 내비 파일의 AES-256 설정과 `.so`/`.sign` RSA 확인 경로를 보여 준다. Gen5W 도구의 AES-128 처리와 대상·계층이 같은지는 UNKNOWN이다. 양쪽 모두 OTA·LGK 전체 검증과 별개다. [STG03-10](STG03_10_REPORT.md), [보완 A](STG01_SUPPLEMENT_2026-11-28_A.md).
- 기존 EU·US의 대응 ENC 두 파일은 각각 SHA-256 동일, 국내 대응물은 각각 다르다. 이는 파일 바이트 비교일 뿐 평문·라이브러리 기능 차이·Root 가능성을 증명하지 않는다. [STG03-11](STG03_11_REPORT.md).
- `amossu`, `adbd`, OTA/update agent, Recovery, 제조사 JNI, Engineering APK/ODEX 및 `init` 관련 국내 본체·권한은 미확보/UNKNOWN이다. 국내 순정 CarPlay와 Android Auto 서비스도 구체적 구현 증거가 없다. NEMESIS의 KOR 문자열은 지원 모델·국내 Standard 취약성의 증거가 아니다.

국내 적용성은 전부 **UNVERIFIED 또는 BLOCKED**다. NEMESIS 전체 포팅은 이 범위에서 NOT_APPLICABLE이며 국내 기술적 불가능 판정은 아니다. PC 정적 분석은 관련 파일을 확보하면 가능하지만 실차 적용은 검증된 복구 및 별도 승인 전 NO_GO다.

## 6. 전체 시스템 펌웨어 없이 필요한 최소 자료

| 우선 | 자료 / 대상 | 질문과 최소 정적 분석 | 동일 버전·대체 / 확보 경로 |
|---|---|---|---|
| 1 | 국내 CKCS `CK_20MY.KOR.SOP.061.250114.STD_H`의 **순정 업데이트 처리 바이너리와 Engineering APK 및 대응 ODEX**; 단일 빌드 출처·권한 메타데이터 | 제품별 업데이트 경로·호출 관계·검증 순서, Engineering/ADB 기능·export/permission을 APK manifest·DEX·ELF import/string으로 확인. LGK 처리 경로의 존재를 먼저 식별. | 정확한 버전이 현 차량 직접 판정에 필요. 국내 구버전·타차량은 비교로 대체 가능하나 동일성 미확정. 소유자가 이미 보유한 합법적 시스템 덤프 또는 공식 서비스·공개 자료에서 제공받는다. 전체 이미지 필수 아님. |
| 2 | 같은 빌드 `build.prop`, `init*.rc`, USB/ADB 설정, 파일 소유자·mode·SELinux/mount 정보 | OS·ABI·build fingerprint, 시작 서비스와 권한 경계, adbd·USB gadget 여부를 읽기 전용 대조. | 동일 버전 우선; 다른 버전은 변화 추정만 가능. 공식 소스/서비스 자료·기존 합법적 덤프. 민감한 식별자는 제거. |
| 3 | `amossu` 또는 동등 권한 도구 본체와 owner/mode, SELinux 및 mount 정책 | 파일 존재·ELF ABI·symbol·실행 권한 전제 확인; 단순 존재는 Root 보장이 아님. | 동일 버전·권한 정보가 직접 판단에 필요; 다른 버전은 후보 식별용. 원본 SHA-256·출처와 함께 요청. |
| 4 | 국내 LGK 처리기, 관련 라이브러리, ENC·SIGN 대응 APK/JNI 또는 개발 문서 | 포맷 경계, 서명 검증 및 호출 관계를 정적 추적. 기존 미국형과 비교하되 압축·암호화·실행 여부는 별도 판단. | 동일 빌드 우선; 다른 지역/버전은 구조 비교만. 공식 릴리스·제공 가능한 파일 개별 확보. |
| 5 | 동일 하드웨어의 partition table·recovery image·정상 백업/복원 절차 | 내장 저장소 범위·복원 가능성·검증 절차 평가. 판독에만 필요한 최소 자료와 재해 설치용 완전 백업은 구분. | 실제 안전성에는 정확한 장치·버전과 검증 환경이 필요하며 다른 기기 자료는 대체 불가. 공식 서비스 문서 또는 기존 합법적 백업. |
| 6 | 출처가 확인된 국내 구버전 system의 개별 대응 파일과 비민감 로그 | 패치·구조 변화 및 호출 관계 차이 비교. 로그는 모델·버전·시점과 함께 개인정보 제거. | 동일 버전 없을 때 후보 발굴에 유용하나 현재 취약성·복구를 증명하지 못한다. |

APK/ODEX는 프레임워크 의존성 때문에 대응 framework 파일이 추가로 필요할 수 있다. 전체 system 펌웨어 없이 접근 **가능성 평가**는 가능하지만 개별 자료 획득은 작동하는 체인이나 안전한 실차 Root의 승인과 무관하다. 확보 시 출처·차량/지역·빌드·수집 방식·파일 크기와 SHA-256, mode/owner·정책을 별도로 확인하고 격리 사본에서만 정적 검토한다.

## 7. 열 가지 질문에 대한 직접 답

1. **차이:** 특정 사례에서는 SoC 세대와 OTA 구조 및 Android/Linux 계열 차이가 있다. 전 제품 공통 사양과 국내 SoC/OS는 미확인이다.
2. **Gen5 방식 전제:** 해외 특정 버전의 복구·이미지 경로, Engineering 기능·ADB 및 stock setuid `amossu`와 권한 정책에 의존한다.
3. **2020 해외 Stinger:** 협력자 차량의 ADB와 전체 Root 과정 모두 저자 성공 보고. 정확한 버전·증거물은 미확보, 독립 재현은 없다.
4. **NEMESIS 재활용:** 초기 실행과 이후 서비스 분리, OTA 검증 전후 호출 순서, init·특권 경계의 정적 비교 질문. 바이너리 이식 근거는 없다.
5. **국내 판단 병목:** 정확한 시스템·업데이트 실행 코드, 권한 설정 및 검증된 내장 저장소 복구 근거 부재다.
6. **전체 펌웨어 없이 가능:** 출처·빌드가 확인된 개별 APK/ODEX, updater와 init/권한 메타데이터로 정적 비교 가능하다.
7. **먼저 받을 것:** 동일 국내 버전의 updater 본체와 Engineering APK/ODEX, 가능한 범위의 build 식별 및 권한 메타데이터다. 둘 중 하나만 확보해도 해당 경로부터 분석할 수 있다.
8. **새 분석 경로:** NEMESIS 실제 소스와 문서에서 업데이트 검증 순서와 init/서비스 권한 경계를 별도로 비교할 구체적 식별자를 추가했다. 국내에 동일 취약점이 있다는 신규 증거는 없다.
9. **현재 자료의 가치:** 이미 분석된 미국 JNI 및 EU 패키지 등록을 비교 기준으로 쓰는 가치가 있다. 국내 실행 코드가 없어 같은 자료만 반복 스캔해 국내 Root를 판정할 실익은 낮다.
10. **다음 한 작업:** 동일 SW 국내 순정 updater·Engineering APK/ODEX의 합법적 제공 가능 여부와 출처·버전을 확인하는 외부 자료 확보를 준비한다. 게시·메시지 발송은 사용자 명시 지시 후에만 한다.

## 8. 재현·한계·완료 상태

기존 문서/산출물은 `rg` 및 `cat`, 로컬 upstream은 `git rev-parse HEAD`, `gen5.py`와 iGAS 분석 보고서는 텍스트 정적 조회했다. 웹에서 원 저자 기사, 고정 gen5fw 소스, NEMESIS의 공개 `main` 소스·Makefile·문서, cantcs C 코드 및 비교 저장소를 조회했다. 공개 소스는 실행하지 않았다. 표 형식은 Python 표준 `csv`로 열 수를 검사했다. 신규 펌웨어 다운로드, 서버 배포 API, 외부 게시, 차량/SD/ECU/CAN 접근 없음. 업스트림 `gen5fw` commit은 `8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27`, iGAS는 `6396e8b8ea512533cf2b6c43587c89fb2a3c4982`; 전체 repo 감사가 아니다. NEMESIS는 일부 실소스와 개발자 설명을 검토했으나 현재 웹 `main`의 정확한 commit, 순정 제조사 프로그램 본체, 모든 특정 차종·release/issue를 확보하지 못했다.

요청된 비교·전제·최소 자료와 다음 우선순위를 정리했으나 RAM/저장소/Secure Boot/국내 OS 등은 근거 부족으로 UNKNOWN이며 국내 적용 판정은 미완료다. 공개 연구자 실차 성공은 보고로 분리하고 프로젝트 작업의 완료가 실차 검증 또는 기존 승인 상태의 변경을 의미하지 않는다.
