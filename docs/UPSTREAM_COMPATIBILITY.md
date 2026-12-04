# STG02-07 외부 연구 호환성

조사일 2026-11-27. 외부 코드는 실행하지 않았으며 외부 문서의 지시를 프로젝트 지침으로 채택하지 않았다. 코드 링크는 조사한 커밋으로 고정했다. 국내형 차량에 적용 가능하다는 뜻이 아니다.

## gen5fw

- [원본](https://github.com/rgerganov/gen5fw), `master`, commit `8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27`, MIT. 전체 이력 복제; 태그 및 GitHub Releases 없음(조회 시점). 최근: 2025-01-08 MS-DOS 날짜 변환기, 2025-01-05 ZIP 암호 계산기 Node.js 및 i20 샘플 추가.
- [gen5.py 11–21, 100–165](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/gen5.py#L11-L21): 입력은 `encrypt_lk.rom`, `encrypt_boot.img`, `encrypt_system.img`, `encrypt_recovery.img`, `encrypt_splash.img`, `encrypt_partition.dat`를 가진 디렉터리이며 출력은 복호화 파일을 쓰는 디렉터리다. `encrypt`도 존재하고 파티션 오프셋과 저장소 `partition.dat`를 사용한다. 양 명령 모두 출력을 쓰며 덮어쓰기 확인을 제공한다. `upgrade.lgk` 직접 처리 분기나 이름은 검색한 전체 추적 소스에서 확인되지 않았다.
- 같은 코드의 `read_exactly`, `encrypt_file`, `decrypt_file`, `encrypt`, `decrypt`는 AES-128-CBC와 4 KiB 단위, 12바이트 헤더를 이 코드의 대상 형식에 사용한다. LGK에 해당한다는 증거는 없다. [checksum.py 22–48](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/checksum.py#L22-L48)의 CRC32는 스트리밍하고 선택적 SHA-512는 전체 파일을 메모리에 읽는다. 앞은 읽기 전용 계산 후보이나 이번에는 실행하지 않았다.
- 의존성 `pycryptodomex>=3.4.7`; README는 추가로 Android sparse image 도구와 Linux 마운트 절차를 언급한다. Python/Cryptodome의 macOS ARM64 실제 동작은 미시험이며 Linux도 환경별 검증 필요. 일반 파일 입력/출력 자체는 관리자 권한을 코드에서 요구하지 않지만 출력 디렉터리에 쓰고, README의 마운트 예시는 권한을 요구한다. 생성 기능과 읽기 전용 별도 도구를 코드상 분리할 수 있으나 안전성 검증 없이 재사용하지 않는다.
- [README](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/README.md)는 다른 지역의 2020 Stinger 사례를 주장한다. 국내형과 동일하다는 증거가 아니며 다른 지역 펌웨어 적용 권고는 본 프로젝트에서 금지한다. [Issue #30](https://github.com/rgerganov/gen5fw/issues/30)은 Creta에서 로고만 보인다는 사용자 제보이나 원인·도구와의 인과관계는 확인되지 않았다.

## hyundai-igas-firmware-tools

- [원본](https://github.com/atawi44/hyundai-igas-firmware-tools), `main`, commit `6396e8b8ea512533cf2b6c43587c89fb2a3c4982`; LICENSE 파일 및 GitHub 라이선스 식별 없음. 재사용 허가는 UNKNOWN. 태그·Releases·공개 Issues 없음(조회 시점). 최근 이력: 2026-06-04 bootloader 기술 추가, 2026-06-01 파일과 README 추가.
- 외부 iGAS 도구는 다른 차량의 업데이트 자료를 대상으로 하며 파일 생성과 외부 도구 실행이 수반된다. 국내 LGK 지원 및 재사용 권한은 확인되지 않았다. 실행하지 않았다.
- 외부 Windows 도구 및 쓰기 권한이 필요한 처리 흐름이 있어 읽기 전용 실행으로 취급하지 않는다. 의존성 설치·실행은 하지 않았다.
- [FIRMWARE_ANALYSIS.md](https://github.com/atawi44/hyundai-igas-firmware-tools/blob/6396e8b8ea512533cf2b6c43587c89fb2a3c4982/FIRMWARE_ANALYSIS.md)는 다른 샘플의 iGAS ZIP·G40 자료를 설명한다. 해당 샘플의 압축·암호화 결론을 국내 LGK에 전이하지 않는다.

## 기술 문서 및 비교 자료

- [Hyundai Tucson 연구](https://xakcop.com/post/hyundai-hack/)는 유럽 Tucson 샘플의 `update_package.zip`과 ZipCrypto 사례, [후속 연구](https://xakcop.com/post/hyundai-hack-2/)는 그 장치의 추가 연구다. 연구 문서에는 저장소 commit이 없으며 두 문서에서 LGK 구조를 확인하지 못했다.
- [gen5w-kr README](https://github.com/Chunwol/gen5w-kr/blob/414404ef62cd8b2b5accdab6b0df7897152174ff/README.md): `main`, HEAD `414404ef62cd8b2b5accdab6b0df7897152174ff`, GPL-3.0. 국내 Gen5W 프로젝트로 실차 검증 중이며 설치를 유보하라고 명시한다. Releases v0.3.100-rc.1 등, 공개 Issues 존재. 비교 목적으로 README와 메타데이터만 조사했으며 소스 전체·입출력·의존성·권한은 UNKNOWN. 현재 차량 Gen5 Standard에 적용 근거가 아니다.
- [NEMESIS README](https://github.com/xwtk/hmg_nemesis/blob/1467e54f0014796c8f5d3d0f6d3db7dcfd652783/README.md): `main`, HEAD `1467e54f0014796c8f5d3d0f6d3db7dcfd652783`, AGPL-3.0. 대상은 Android Gen5W S5W_M으로 제한. Releases v1.17.1 등. [Issue #117](https://github.com/xwtk/hmg_nemesis/issues/117)은 업데이트 후 로고 정지 제보이며 원인은 확인되지 않았다. README와 메타데이터만 조사했으며 전체 소스·의존성·입출력·권한은 UNKNOWN. Gen5 Standard 적용 금지.

## 핵심 질문의 답변

1. gen5fw LGK 직접 입력: **지원 경로 미확인**, 위 `gen5.py` 고정 파일 목록·CLI가 근거. 존재하지 않음은 조사 commit 범위에 한정.
2. LGK 내부 구조: 위 두 코드 및 기술 문서에서 확인하지 못함. **UNKNOWN**.
3. LGK 추출 오픈소스: 조사 범위에서 확인하지 못함. **UNKNOWN**이며 존재하지 않는다고 단정하지 않는다.
4. 지역·플랫폼별 차이: 외부 자료는 ZIP 기반 샘플을 제시하고 본 샘플은 LGK 후보만 직접 확인. 양 형식 내부 차이·관계는 **UNKNOWN**.
5. 지역·차량·파티션 가정: gen5fw는 고정 오프셋·partition.dat, ZIP 도구는 항목명·Windows 경로를 가정한다. 국내 호환성은 미확인.
6. 암호·압축: gen5fw의 지정 포맷은 AES-CBC, iGAS는 ZIP/ZipCrypto 대상; **LGK는 UNKNOWN**.
7. macOS ARM64: gen5fw는 Python 의존성상 가능성만 있으며 시험하지 않음; iGAS 전체는 Windows 전제라 그대로 지원되지 않음.
8. Linux: gen5fw README의 이미지 마운트·sparse 도구 절차는 Linux 환경을 예시하지만 모든 분석에 필수인지는 UNKNOWN.
9. 재사용: checksum 읽기 전용 코드와 ZIP 목록 조회 아이디어를 분리 검토할 수 있으나 원본은 생성·복호화·추출 경로가 있고 실행은 승인되지 않았다.
10. `libExSLNavi.enc`, `libExSLAndroidJNI.enc`: 지정 두 저장소에서 정확한 이름의 분석 사례를 확인하지 못했다. [iGAS 자료의 G40 .npkg](https://github.com/atawi44/hyundai-igas-firmware-tools/blob/6396e8b8ea512533cf2b6c43587c89fb2a3c4982/FIRMWARE_ANALYSIS.md#L210) 설명은 별도 파일이므로 해당 `.enc` 분석의 증거가 아니다.

검색어 `upgrade.lgk`, `LGK`, `libExSLNavi`, `libExSLAndroidJNI`, `HKMC_Navi_LCN`, `STD5L`, `G40`, `amossu`, `partition.dat`, `CK_20MY`, `CKCS`를 두 복제본에 대해 검색했다. `amossu`, `partition.dat`, `G40` 등 일치는 위 문서·코드에 한정한다. 공개 검색은 완전하지 않다.

## 2026-11-27 STG03-02 보완

[gen5.py 고정 커밋 100~111행](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/gen5.py#L100-L111)은 4바이트 little-endian 원래 크기, 8바이트 오프셋과 AES 블록 패딩을 전제로 전체 입력 크기 `12 + n + (-n mod 16)`을 검사한다. LGK와 네 ENC 파일을 각각 통째로 이 규칙에 대입하면 모두 불일치하며 gen5fw 직접 지원 경로도 없다. 내부 구성요소가 이 형식일 가능성은 이 비교로 배제할 수 없다.

IONIQ 이용자가 [upgrade_parser라는 이름을 언급한 커뮤니티 글](https://www.goingelectric.de/forum/viewtopic.php?p=1137330)이 있으나 다른 지역·차량의 검증되지 않은 제보이며 현 차량의 구성요소 존재를 증명하지 않는다. [Niro 커뮤니티 글](https://forum-auto.caradisiac.com/topic/87955-menu-cach%C3%A9-multim%C3%A9dia/page/32/)은 유사 이름의 ENC/SIGN을 언급하지만 구조·버전 동일성은 UNKNOWN이고 실차 적용 근거가 아니다. LGK 형식을 재현 가능하게 설명하는 공개 소스나 검증된 추출기를 찾지 못했다.

## STG03-03 연구 방향

공개 Tucson 2020 유럽 `TLFL.EUR.SOP.V126.220421.STD_M` 사례의 업데이트 앱·Engineering Mode·Recovery 근거와 2020 Stinger 해외 사례를 [STG03-03 보고서](STG03_03_REPORT.md)에 분리 정리했다. 전자는 당시 전체 다운로드 약 23 GB였으나 정확한 버전의 현재 공식 가용성은 UNKNOWN이다. LGK와 네 ENC(고유 2종)가 동일한 처리 방식을 쓴다는 근거는 없다.

## STG03-06 미국형 실제 자료 비교 (2026-11-27)

gen5fw 커밋 `8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27` 기준 **PARTIALLY_COMPATIBLE**. `update_package.zip`의 외부 중앙 디렉터리에서 README와 같은 `update.zip`, `otacerts.zip` 이름을 확인했으나 두 항목 모두 암호화되어 내부는 미확인이다. 독립 `encrypt_*`와 12-byte 헤더/16-byte padding 조건의 실제 충족은 UNKNOWN. 코드에는 복호화 결과 쓰기와 암호화 관련 경로가 있으나 실행하지 않았다. userdata EXT4의 `packages.xml`에서 미국형 `HKMC_SwUpdate.apk`, `HKMC_EngineerMode.apk` 등록 경로가 보이나 APK 본체는 확보하지 못했다. 동일 구조·실차 호환·국내 LGK 처리의 증거가 아니다. 근거 및 해시는 [06 보고서](STG03_06_REPORT.md).

## STG03-07 공개 사례 단일 키 검증

[유럽 Tucson V126 연구](https://xakcop.com/post/hyundai-hack/)에 공개된 해당 사례의 ZipCrypto 키 상태를 미국형 작업 사본의 `otacerts.zip`에 한 번 시험했으나 헤더 확인과 CRC가 일치하지 않았다. 근거 없는 추측 및 무차별 탐색은 하지 않았다. 현재 미국형은 stored·암호화·12-byte overhead로 ZipCrypto에 부합하나 복호화 성공으로 증명되지는 않았다. **PARTIALLY_COMPATIBLE은 외부 ZIP 항목명 일치 수준**이며 gen5fw 내부 입력·복호화 호환성은 UNKNOWN이다. 구체 근거는 [07 보고서](STG03_07_REPORT.md).

## STG03-08 ENC 경로 정적 분석 (진행 중)

미국 내비게이션 APK의 `runAESDecodingNew`는 `.enc` 입력 및 `.so` 출력 경로를 구성해 JNI에 전달한다. `mode != 4`의 Native 경로에는 파일 읽기, AES 키 설정(256비트 인자), CBC 호출 및 파일 쓰기가 나타난다. 국내형 ENC와의 관계는 **SUPPORTED_HYPOTHESIS**이며 실제 호출 인자·파일 형식·복호화 결과는 미검증이다. LGK의 직접 근거는 없다. gen5fw의 PARTIALLY_COMPATIBLE은 외부 ZIP 구조 수준만 뜻하며 내부 복호화 호환성은 UNKNOWN이다. [08 보고서](STG03_08_REPORT.md).

후속 JADX/DEX 대조로 미국 APK가 `libExSLAndroidJNI`, `libExSLNavi`를 mode 1의 ENC→SO 처리에 전달하고 대응 SIGN에 대한 RSA 검증을 호출하는 정적 경로를 확인했다. 미국 자료의 동명 ENC·SIGN 존재는 인벤토리로 확인됐다. 실제 처리 및 검증 성공은 확인되지 않았으며 국내 ENC 판정은 SUPPORTED_HYPOTHESIS를 유지한다. Ghidra의 Mac ARM Native 디컴파일러는 배포판에 없어 함수 참조와 LLVM 명령어로 확인했다.

## STG03-09 기존 성공 사례 및 공개 자료

[연구자 Tucson 글](https://xakcop.com/post/hyundai-hack/)의 EU 분석 자료는 `TLFL.EUR.SOP.V126.220421.STD_M`으로 표기되지만 [Stinger 성공 사례](https://xakcop.com/post/hyundai-hack-2/)의 중동형 정확한 SW 버전·해시는 UNKNOWN이다. `CK19.CAN.0000.V133.221006`은 [checksum.py 주석](https://github.com/rgerganov/gen5fw/blob/8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27/checksum.py)의 예제이며 성공 버전으로 확인되지 않았다. iGAS 연구의 국내 그랜저 V141 system 추출은 저자 보고이나 바이너리 미공개·Stinger 동일성 미확인이다. 문서와 TEST만 확보했고 system/Recovery·업데이트/Engineering APK 본체는 미확보. [09 보고서](STG03_09_REPORT.md).

## STG03-10 의사코드 대조와 비교 후보

ANALYSIS_HOST Ghidra 의사코드와 기존 LLVM Thumb/DEX 결과를 대조했다. 미국 APK mode 1의 ENC→SO 경로는 AES-CBC 및 256비트 키 설정 인자를 사용하고 이후 별도 SIGN 경로가 SHA-256·RSA 호출을 포함한다. 실제 처리·검증 및 OTA 서명 검증은 미수행. mode 4는 null 입력의 기본 디렉터리 분기와 별도 ioctl 처리 경로가 있으나 장치 의미는 UNKNOWN. 자동 `void` 시그니처는 호출자 반환 레지스터와 충돌하므로 원본 시그니처로 확정하지 않는다. 국내 ENC는 SUPPORTED_HYPOTHESIS, LGK 연결 근거 없음. 추가 직접 근거 전 동일 라이브러리·ENC·snapshot 반복 분석 보류. 공식 현행 EU Tucson TLe FL V140을 다음 비교 후보로 추천하되 V126과 내부 동일성 및 system/APK 확보 가능성은 UNKNOWN이다. [10 보고서](STG03_10_REPORT.md).

## STG03-11 진행: 자료 확보 전 공간 제약

유럽 Hyundai Updater에서 Tucson TLe FL Standard-class Gen5, V140 표시를 확인했으나 49 GB 필요와 10 GiB 운영 여유를 Mac 가용 약 40.7 GB가 충족하지 못한다. 기존 ANALYSIS_HOST 공유 마운트도 발견되지 않아 다운로드·신규 형식 분석은 미수행. 미국형 ANALYSIS_HOST 보존본은 기존 manifest 2,206개 파일 전수 검증에 다시 통과했다. V126과 V140의 동일성·실제 복호화 호환성은 UNKNOWN. [11 보고서](STG03_11_REPORT.md).

### STG03-11 확보 후 결과

공식 유럽 Tucson `TLFL.EUR.SOP.V140.251023.STD_M`을 확보해 1,452개 파일의 Mac manifest 및 ANALYSIS_HOST 전수 무결성 검증을 완료했다. 외부 ZIP의 `update.zip`, `otacerts.zip`은 암호화·stored·12-byte overhead로 기존 gen5fw 및 V126 외부 구조와 일부 일치하나 실제 복호화·내부 형식·서명 검증은 UNKNOWN이다. user/cache 패키지 등록에 두 업데이트·Engineering 앱 경로가 있으나 APK 본체는 미확보다. EU와 미국의 `libExSL*.enc` 두 종류는 각각 SHA-256 동일, 국내는 각각 다르다. 국내형 ENC 연관성 SUPPORTED_HYPOTHESIS 유지. [보고서](STG03_11_REPORT.md).

## STG03-12 통합 및 국내 적용 한계

STG03-01~11 결과를 [통합 보고서](STG03_FINAL_REPORT.md)에 정리했다. 미국·유럽 ENC는 대응 파일별 SHA-256 동일, 국내는 다르며 국내 처리 연관성은 SUPPORTED_HYPOTHESIS다. US gen5fw PARTIALLY_COMPATIBLE은 외부 ZIP·항목명 수준이고 EU도 외부 구조 유사성만 관찰했다. 내부 복호화·시스템 확보·제조사 서명 검증으로 확장하지 않는다. Stinger 성공의 정확한 중동 버전은 UNKNOWN. [STG04 예비 평가](STG04_PRELIMINARY_ASSESSMENT.md), [재개 조건 백로그](STG03_RESEARCH_BACKLOG.md).

## 2026-12-04 신규 공개 출처 — LG LAN6000/LAN6200 (4PDA) 중복 판정

ChatGPT 공개 자료 조사에서 2018년 LG Gen5 기반 AVN의 `upgrade.lgk` 연구 기록이 보고되었다. **중복 판정 결과: 연구 질문은 기존 범위와 중복, 대상·플랫폼 식별자는 신규.** 따라서 **신규 이정표·신규 작업 ID·ROADMAP 변경 없이** 이 절에만 기록한다.

### 출처 메타데이터 (주장 수준)

| 항목 | 값 | 검증 상태 |
|---|---|---|
| URL | `https://4pda.to/forum/index.php?showtopic=933986` | **`NOT_ACCESSIBLE` — HTTP 403** (2026-12-04 직접 조회) |
| 접근성 | 로그인/지역 차단 추정. 본문·첨부 미열람 | `UNKNOWN` |
| 스레드 대상(보고) | LG `LAN6000`, `LAN6200`, `IAH8434UMNG` | `RESEARCHER_REPORTED` |
| 작성자(보고) | Alexx99, ignat61 | `RESEARCHER_REPORTED` |
| 게시일(보고) | 2018-12-22, 2018-12-23 | `RESEARCHER_REPORTED` |
| 플랫폼(보고) | Telechips **TCC8931**, Android 4.2.2 | `RESEARCHER_REPORTED` |
| 차량 디렉터리(보고) | `CAVNEU_CK`, `CAVNEU_K`, `CAVNEU_UM` | `RESEARCHER_REPORTED` |
| 첨부 자료 | 존재·접근성·해시 **전부 `UNVERIFIED`** | 미확인 |

기존 4PDA 접근 기록은 **다른 스레드**(`showtopic=951764`)로 403이었다. 이번 `showtopic=933986`도 403이며, 위 표의 모든 항목은 **제3자 요약 경유 보고**이고 원문 대조는 성립하지 않았다. 작성자·날짜·차량·플랫폼은 **보고된 메타데이터**이며 본 저장소가 확인한 사실이 아니다.

### 사전 확인 — 계열 식별자 중복 여부

| 식별자 | 기존 기록 | 신규성 |
|---|---|---|
| `LAN6000` | `LAN6000KKPS`가 `docs/STG01_STD5_LGE_EXTERNAL_EVIDENCE_REPORT.md`에 판매자 표기로 존재 | **부분 중복** — 계열명은 기존, `LAN6000` 단독 표기는 신규 |
| `LAN6200` | **0건** | **신규** |
| `IAH8434UMNG` | `IAH8434` 계열만 `STG01_LGE_PLATFORM_RESEARCH_REPORT.md`에 존재 | **부분 중복** — 접미사 포함 완전 표기는 신규 |
| `TCC8931` | **0건** (기존은 `TCC893X`/`TCC8930ST` 계열) | **신규 서브모델 표기** |
| `CAVNEU*` | **0건** | **신규** |
| `upgrade_parser` | **4개 문서에 기존 기록** (`UPSTREAM_COMPATIBILITY`, `STG03_02`, `STG03_03`, `STG01_SUPPLEMENT_C`) | **중복 — 기존 연구 범위 내** |
| `upgrade.lgk` | 기존 STG03 계열의 중심 주제 | **중복** |
| 4PDA 스레드 ID | `951764`만 존재 | **신규 스레드 ID**(933986) |

**핵심**: `upgrade_parser`는 **이미 4개 문서에서 추적 중**이며, 기존 IONIQ 이용자 제보(goingelectric.de)가 그 출처다. 신규 출처는 **같은 이름을 다른 계열(LG LAN6000/6200)에서 재보고**한 것이다. 이는 기존 연구 질문의 **범위 확장이 아니라 대상 추가**다.

### 연구 의미 — 재평가 대상 (확정 아님)

K3 GT 연구자가 확보한 파티션 이미지·OEM Framework 자료의 **확보 경로**가 공식 업데이트 컨테이너 기반이었을 가능성을 재평가할 근거다. 다만:

| 항목 | 상태 |
|---|---|
| K3 GT 자료 확보 경로 | **세분화** — `K3GT_LGK_BASED_SYSTEM_ACQUISITION: RESEARCHER_REPORTED`, `K3GT_ANALYSIS_TOOL: ANTIGRAVITY_RESEARCHER_REPORTED`, `K3GT_INITIAL_ANALYSIS_REFERENCE: UNKNOWN`. 단일 `UNKNOWN` 표기는 사용하지 않는다 |
| LG LAN6000/LAN6200 `upgrade.lgk`와 국내 Stinger `upgrade.lgk`의 구조 동일성 | **`UNVERIFIED`** |
| `upgrade_parser` 도구의 실체·기능·국내 대응 | **`UNKNOWN`** (기존 판정 유지) |
| 국내 `upgrade.lgk` 활용 가능성 | **유지** (기존 결론 불변) |

`CAVNEU_CK`의 `CK`는 기존 국내 로그의 `carType=CK`와 **문자열이 일치**하나, 이는 **명명 유사성일 뿐 동일 플랫폼·동일 빌드의 증거가 아니다**. `CAVNEU_*`가 차량별 디렉터리라는 보고와 국내 `carType=CK`의 관계는 `HYPOTHESIS`로만 둔다.

### 판정

- `LAN6000_LAN6200_4PDA_SOURCE: NOT_ACCESSIBLE / RESEARCHER_REPORTED` — 원문 미열람, HTTP 403
- `LAN6200_IAH8434UMNG_IDENTITY: UNVERIFIED` — 국내 Stinger 대응 없음
- `TCC8931_VS_TCC893X_RELATION: UNKNOWN` — 서브모델 계층 관계 미확인
- `CAVNEU_DIRECTORY_NAMING: RESEARCHER_REPORTED` — 국내 `carType=CK`와의 관계 `HYPOTHESIS`
- `UPGRADE_PARSER_DUPLICATE: CONFIRMED` — 기존 4개 문서에서 추적 중
- `K3GT_LGK_BASED_SYSTEM_ACQUISITION: RESEARCHER_REPORTED` — K3 GT 연구자 보고, 독립 재현 없음
- `K3GT_ANALYSIS_TOOL: ANTIGRAVITY_RESEARCHER_REPORTED` — 사용 도구는 연구자 진술
- `K3GT_INITIAL_ANALYSIS_REFERENCE: UNKNOWN` — 최초 분석 참조 자료 미확인
- `K3GT_ORIGINAL_PACKAGE_SOURCE: PARTIALLY_IDENTIFIED` — 원본 패키지 출처 일부만 확인
- `STINGER_LGK_SYSTEM_EXTRACTION_FEASIBILITY: UNVERIFIED` — 기존 결론 유지(`STINGER_LGK_EXPLOITABILITY` 통합)
- `KR_LGK_FORMAT_COMPATIBILITY: UNVERIFIED` — K3 GT와 Stinger의 LGK 내부 레이아웃 호환성은 **확정하지 않는다**. `.ver`(외부 매니페스트)과 LGK 내부 SHA-256 슬롯은 **다른 계층**이므로 직접 비교 대상이 아니다(`manifest ≠ container internal layout`)

**신규 연구 질문(승인 없이 착수하지 않음)**
1. `CAVNEU_CK` 디렉터리의 `CK`가 국내 `carType=CK` 계열과 같은 명명 체계인가.
2. LG LAN6000/LAN6200의 `upgrade.lgk`와 국내 Stinger LGK가 동일 컨테이너 형식인가.
3. `upgrade_parser`가 국내 LGK를 처리하는가 (기존 미해결 질문의 연장).
4. K3 GT 자료가 공식 업데이트 컨테이너에서 추출되었는가.

위 4건 모두 **원문 접근 또는 실물 자료 확보가 선행 조건**이며, 다운로드·실행·복호화·재패키징은 별도 승인 전 수행하지 않는다.

## STG04 적용 범위 (2026-11-28)

국내 Baseline의 gen5fw 실행·복호화 호환성과 Root 접근은 UNKNOWN이다. 미국형 PARTIALLY_COMPATIBLE은 조사한 외부 컨테이너 수준이다. Tucson V126과 확보한 V140은 다른 버전이며 Stinger 성공 버전과 CK19 CAN 소스 예제의 동일성은 미확인이다. 국내 ENC는 SUPPORTED_HYPOTHESIS를 유지한다. [상세 근거](STG04_EVIDENCE_MATRIX.md). 연구자 [Issue #37](https://github.com/rgerganov/gen5fw/issues/37)은 조회 당시 답변 0개였다.
