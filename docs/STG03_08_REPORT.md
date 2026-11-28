# STG03-08A~D Native Library 정적 분석 — 결과 리뷰 대기

## 1. 작업 ID
STG03-08A~D, 2026-11-28. STG03-07A~D 결과 승인 및 08A~D 착수 승인. STG03 진행 중, STG03-09와 STG04 미착수, Milestone 1 미달성.

## 2. 목적
미국형 내비게이션 APK의 Java→JNI 호출과 ARM 라이브러리의 파일 처리 경로를 조사하고 국내형 ENC와의 연관성을 평가한다. 분석 대상은 신뢰할 수 없는 입력이며 실행하지 않는다.

## 3. 수행한 작업
기존 Mac 도구와 공식 배포 정보를 조사했다. ANALYSIS_HOST의 미국형 APK와 기존에 추출된 라이브러리만 Git 제외 `analysis/stg03-08-inputs/`로 복사하고 양쪽 SHA-256과 APK 내부 라이브러리 해시를 대조했다. 기존 DEX 색인기로 명령과 레지스터를 조사하고 Apple LLVM에서 Thumb 명령어를 읽었다. 전체 펌웨어 복사, 펌웨어 실행, 복호화 및 추가 암호 시험은 하지 않았다. 이후 사용자 승인으로 Ghidra와 JADX를 설치해 추가 분석했다. JADX 일반·fallback 결과를 기존 원본 DEX 명령 판독과 대조했다.

## 4. 변경 파일
이 보고서, `docs/UPSTREAM_COMPATIBILITY.md`, `docs/tasks/STG03.md`, `docs/DECISIONS.md`, `ROADMAP.md`. 사본과 디스어셈블 결과는 `analysis/`에만 보관하며 Git 제외다. 기본 ARM 모드로 생성된 `libUSBEncdecjni.disasm.txt`는 Thumb 코드를 잘못 해석한 결과로 **근거로 사용하지 않는다**. `*-thumb.txt`는 Thumb 모드 결과이나 함수 뒤 literal pool은 명령어로 해석하지 않는다.

## 5. 명령과 도구
Mac arm64, macOS 26.5.2, Temurin JDK 25.0.3 및 17.0.20.1, Apple LLVM 21.0.0. `scp`, `sha256sum`/`shasum -a 256`, Python `zipfile`, 기존 `src/stinger_dex_index.py`, `xcrun llvm-objdump -p`, `xcrun llvm-objdump -d --triple=thumbv7-none-linux-androideabi`로 분석했다. 정상 명령은 종료 0; PATH에 없는 `llvm-readobj` 호출은 실패했고 필요한 NEEDED는 objdump로 확인했다. 샌드박스 내 SSH DNS 조회가 실패해 승인된 읽기 전용 SSH를 제한 밖에서 수행했다. 분석 도중 종료 상태가 개별 저장되지 않은 초기 조사 명령이 있으므로 전 명령의 종료 코드 기록을 주장하지 않는다.

사용자가 Ghidra 및 JADX 설치를 승인했다. 아래 공식 배포판의 SHA-256을 검증하고 경로 탈출·symlink가 없는지 점검한 후 Git 제외 분석 디렉터리에 설치했다. Apktool은 설치하지 않았다.

| 도구 | 공식 배포·의존성 | 제안 경로와 공간 |
|---|---|---|
| [Ghidra 12.2](https://github.com/NationalSecurityAgency/ghidra/releases/expanded_assets/Ghidra_12.2_build) | ZIP 543 MB, SHA-256 `2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67`; [JDK 25 64-bit](https://github.com/NationalSecurityAgency/ghidra/blob/master/GhidraDocs/GettingStarted.md) 필요 | `analysis/tools/ghidra-12.2/`; 공식 설치 최소 1 GB, ZIP과 작업 공간 포함 2 GiB 잠정 예산. 실제 압축 해제 크기와 실행 호환은 미확인 |
| [JADX 1.5.7](https://github.com/skylot/jadx/releases/expanded_assets/v1.5.7) | ZIP 71.3 MB, SHA-256 `1755e4242ade71a077438723689f404079592ec7764a3a0572f98fef94ebcbf3`; [Java 11 이상](https://github.com/skylot/jadx) | `analysis/tools/jadx-1.5.7/`; ZIP과 작업 공간 포함 500 MiB 잠정 예산, 실제 설치 크기 미확인 |
| [Apktool 3.0.3](https://github.com/iBotPeaches/Apktool/releases/expanded_assets/v3.0.3) | JAR 14.8 MB, SHA-256 `dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423`; Java 사용, 정확한 릴리스별 요구 조건은 미확인 | 추가 교차 검증이 필요한 경우 `analysis/tools/` 검토; 이번 설치 요청 범위에서 제외 |

기존 Temurin 25로 실행했다. Ghidra 설치 경로는 실제 `analysis/tools/ghidra_12.2_PUBLIC/`이다. Ghidra는 ARM ELF 분석과 참조 추출은 수행했으나 배포판에 `os/mac_arm_64/decompile`이 없어 디컴파일러 분석과 디컴파일 스크립트가 실패했다. headless 종료 코드 0만으로 해당 스크립트가 성공했다고 판단하지 않는다. 별도 시스템 전역 설치나 sudo는 사용하지 않았다. JADX는 정상 실행됐고 설정 및 캐시는 Java 사용자 경로를 작업 디렉터리로 지정했다. Ghidra 인덱스 주소는 ELF 주소에 0x10000을 더한 값이다.

## 6. 테스트 결과 및 무결성
APK 939,572 bytes, SHA-256 `0b99fc50219e7b1a97c972bd03f37ccc4d58a2f3e2a2adb9521c7967589a8a4f`; 라이브러리 72,816 bytes, SHA-256 `2e2af9baa9c6f373b40adec0e4923dde0ed8f1d316bdd73dc6ad23499c6de659`. ANALYSIS_HOST 원본과 Mac 사본은 전송 전후 일치하고 APK 내부 `lib/armeabi-v7a/libUSBEncdecjni.so` 해시도 일치한다. 기존 테스트 `python3 -m unittest discover -s tests -q`: 29개 통과. 정적 분석 결과의 의미를 자동으로 검증하는 시험은 아니다. ANALYSIS_HOST 가용 345 GiB, Mac 가용 약 38 GiB(최종 관측 시점). ANALYSIS_HOST 서비스 설정 변경이나 실행 파일 실행은 하지 않았으며 서비스 정상 동작 자체를 시험하지는 않았다.

## 7. 확인된 사실
### Java 및 JNI
DEX에 `NativeCall.checktccAES128(String, String, String, int): int`, `NaviFileUtil.runAESDecoding(String, String, int): boolean`, `runAESDecodingNew(String[], String, String, int): boolean` 선언이 있다. 원본 DEX의 두 호출에서 첫 JNI 문자열은 null이며 두 번째·세 번째 문자열과 마지막 정수를 전달한다. `runAESDecoding`은 `USBEncdecjni`를 로드하고 JNI 결과가 0이면 true를 반환한다. `runAESDecodingNew`는 로딩 플래그를 확인하고 배열을 반복하며 `입력 디렉터리 + / + 배열 항목 + .enc`, `출력 디렉터리 + / + 배열 항목 + .so`를 구성해 각각 JNI의 두 번째·세 번째 문자열로 전달한다. 비영 결과는 오류 로그 후 false 경로다. JADX 및 fallback 결과에서 `NaviLoading.loadNaviLibrary`가 두 배열 값 `libExSLAndroidJNI`, `libExSLNavi`를 `libCheckUpdateNew`에 전달하며 `NaviGLThread`가 이 호출자를 참조한다. `libCheckUpdateNew`는 Kia 분기에서 `/storage/sdcard1/BIN/G40`, 비 Kia 분기에서 G45를 선택하고 버전 파일의 존재·비교 결과에 따라 mode 1로 두 ENC를 처리한다. 완료 후 `.so`와 `.sign` 경로를 `verifySign`에 넘겨 반환값 1을 요구한다. 실패 시 삭제·재시도하는 앱 코드도 존재하지만 실행하지 않았다. 미국 인벤토리의 G40/G45에 두 `.enc`와 대응 `.sign` 파일이 있다. 원본 DEX 레지스터 판독과 JADX fallback은 주요 전달·분기를 뒷받침하지만 별도 Smali 도구는 쓰지 않았다. 이것은 DEX 명령 판독이며 원본 Java 소스가 아니다.

ELF는 ARM ELF32 EABI5이며 명명된 JNI export가 있다. `JNI_OnLoad`가 존재하며 VM 환경 조회 및 JNI 함수 테이블을 호출한다. 동적 등록 전체 여부는 미확정이다. JNI 테이블 `0x2a4`/`0x2a8`은 32비트 환경에서 각각 [GetStringUTFChars/ReleaseStringUTFChars](https://docs.oracle.com/en/java/javase/25/docs/specs/jni/functions.html) 인덱스에 해당한다. JNI 함수 `0x70dc`는 마지막 int를 4와 비교한다. 4가 아니면 두 번째·세 번째 문자열을 `_fsDecryptAes`에 넘기고, 4면 첫 번째 문자열을 `_checkTccAES128`에 넘긴다. 결과 0은 0, 비영은 -1로 반환한다. 위 두 Java 호출은 첫 문자열을 null로 넘기므로 mode 4의 실제 유효 호출 조건은 특히 미확인이다.

### Native 데이터 흐름
`_fsDecryptAes`는 64개 문자로부터 32바이트 버퍼를 구성해 두 경로와 함께 `fs_decrypt_aes`에 전달한다. `fs_decrypt_aes`는 두 경로를 각각 `fopen`하고 첫 파일을 최대 4096바이트 단위로 `fread`, `AES_cbc_encrypt` 호출 후 둘째 파일에 `fwrite`한다. `AES_set_decrypt_key`에 전달되는 비트 수 인자는 256이다(`0x51dc`); 함수명 `checktccAES128`만으로 이 분기를 AES-128이라 판단하지 않는다. 마지막 블록 처리와 오류 경로가 있으나 패딩의 완전한 유효성 검사는 미확인이다. 파일을 열 수 없으면 -1 경로가 있다. 실제 데이터의 형식·IV·암호문 범위 및 처리 성공은 검증하지 않았다. 함수는 `__android_log_print`도 호출한다.

mode 4 분기의 `_checkTccAES128`에는 `opendir`, `readdir`, 정렬, `strstr`, `check_tcc_AES128` 호출과 별도 `open`/`read`/`write` 참조가 있다. `check_tcc_AES128`에도 파일 읽기·쓰기가 나타나지만 정확한 형식 및 결과는 미확인이다. 별도 JNI `verifySign`은 `_verirySign`을 호출하며 해당 함수에는 파일 읽기, SHA256 초기화·갱신·완료, PEM 공개키 읽기 및 `RSA_verify` 호출이 있다. 이는 정적 코드 경로이며 실제 서명 검증 성공은 아니다. NEEDED는 `liblog.so`, `libssl.so`, `libcrypto.so`, `libstdc++.so`, `libm.so`, `libc.so`, `libdl.so`; 특정 시스템 서비스 필수 여부는 UNKNOWN이다.

```text
runAESDecodingNew: directory / array[i] .enc → JNI arg2
                                      output / array[i] .so → JNI arg3
  → checktccAES128(null, arg2, arg3, mode)
      → mode != 4: _fsDecryptAes → fs_decrypt_aes → fread / AES-CBC / fwrite
      → mode == 4: _checkTccAES128 → directory handling / check_tcc_AES128
```

### ENC 평가: SUPPORTED_HYPOTHESIS
DEX가 `.enc`에서 같은 이름의 `.so` 경로를 만들어 실제 AES 파일 처리 분기에 전달하는 정적 코드와, 국내·미국 자료의 `libExSLNavi.enc`, `libExSLAndroidJNI.enc`라는 파일명 및 대응 `.so` 참조는 연구 가설을 뒷받침한다. 미국 APK의 실제 배열 상수와 mode 1 호출은 정적으로 확인됐지만 국내 APK의 동일 코드·호출 경로와 실행 결과는 미확인이다. 공통 32바이트 prefix가 이 함수에서 어떤 역할을 하는지, 키·IV·입력 정렬과 출력이 맞는지, 복호화가 성공하는지는 확인되지 않았다. 이전 APK 전체 엔트리 검색에서 해당 prefix는 발견되지 않았다. 정적 코드만으로 국내형 ENC 처리나 동작 성공을 확정하지 않는다.

LGK에 대한 새 직접 근거는 없다. 공개 Tucson 단일 ZIP 키 상태는 미국형에서 재현되지 않았으며 추가 추측은 하지 않았다. gen5fw의 PARTIALLY_COMPATIBLE은 외부 ZIP 항목명 수준이며 내부 복호화 호환성 검증이 아니다.

## 8. 추론 및 가설
Navi의 `.enc`→`.so` 경로는 두 지역의 내비게이션 라이브러리 ENC와 관련될 가능성이 있다. 코드에 AES-256 CBC 호출이 있다는 사실만으로 공통 prefix나 전체 파일에 그 알고리즘이 적용된다고 확정하지 않는다. 국내 APK의 대응 호출 경로와 실제 입력 형식 검증이 필요하다.

## 9. 미검증 사항
완전한 파일별 헤더·길이 검사 및 데이터 흐름, mode 4 경로·오류 코드, JNI_OnLoad 등록 전체, 국내 APK의 호출 경로, 국내 ENC·LGK의 실제 처리, 실제 복호화 및 출력·서명 검증. Ghidra Native 디컴파일 및 별도 Smali 도구 검증은 수행하지 못했다. system/Recovery 및 업데이트·Engineering APK 본체는 이전 단계처럼 미확보다.

## 10. 위험 및 제약
이전 단계의 ZIP·system·Recovery 미해결 사항을 유지한다. Ghidra 및 JADX는 외부 비신뢰 입력을 열어야 하므로 별도 작업 사본을 쓰고 원본은 열지 않는다. 분석 중 펌웨어 Native 코드를 실행하거나 파일을 복호화하지 않았다. 대규모 다운로드·원본 수정·실차 접근 및 ANALYSIS_HOST 운영 변경은 승인되지 않았다.

## 11. 완료 조건 충족 여부
08A~D의 정적 조사 및 요청된 연관성 평가를 수행했다. JADX 디컴파일을 원본 DEX 판독 및 fallback과 대조하고 Ghidra 분석 참조를 LLVM Thumb 명령어와 대조했다. Ghidra Native 디컴파일러 부재와 독립 Smali 도구 미사용은 제한으로 남는다. **수행 결과는 사용자·ChatGPT 리뷰 대기**이며 완료 승인을 가정하지 않는다. STG03-09/STG04는 리뷰·승인 전 착수하지 않는다.

## 12. 다음 작업 제안
국내 APK 또는 업데이트·Engineering APK, system/Recovery 확보 가능성을 우선 조사하고, 필요 시 별도 승인 범위에서 국내 ENC 포맷과의 접점을 검증한다. Ghidra의 Mac ARM 디컴파일러 부재를 해결하려면 공식 빌드 전제와 영향 범위를 먼저 검토한다. 추가 펌웨어 다운로드는 별도 승인 대상이다.

### 승인 후 추가 검증: 호출 관계와 의사코드의 한계

2026-11-28 사용자가 공식 Ghidra 12.2 및 JADX 1.5.7 설치를 승인했다. JADX 일반 모드와 fallback 명령 판독은 배열과 mode 1 전달을 보여 주며 기존 DEX 바이너리 판독에서 두 JNI 전달 인자를 교차 확인했다. 미국 펌웨어의 동일 이름 ENC·SIGN이 존재하므로 **미국 APK의 해당 파일명을 대상으로 설계된 정적 처리 경로**가 확인됐다. 코드가 실제 기기에서 실행됐거나 이 파일들의 복호화·서명 확인이 성공했다는 뜻은 아니다. 국내형은 APK와 실행 흐름이 없으므로 판정은 SUPPORTED_HYPOTHESIS다. 공통 prefix가 AES 입력의 어느 위치인지도 미확정이다.

`NaviLoading.loadNaviLibrary` → `libCheckUpdateNew` → `runAESDecodingNew` → `checktccAES128(null, 입력.enc, 출력.so, 1)` → `_fsDecryptAes` → `fs_decrypt_aes`. 다음 단계로 `runRSAVerifyNew` → `verifySign(출력.so, 입력.sign, 1)` → `_verirySign` → SHA256 및 `RSA_verify` 참조가 보인다. JADX 출력은 복원된 의사코드다. 원본 DEX 확인 결과와 구분한다.

Ghidra 12.2에서 headless 프로젝트 및 함수별 참조 추출은 성공했고 JNI → `_fsDecryptAes` → `fs_decrypt_aes` 연결과 mode 4 분기 참조를 독립 확인했다. 다만 배포 ZIP에 Linux·Windows용 Native 디컴파일러만 있고 Mac ARM 디컴파일러가 없어 디컴파일은 실패했다. LLVM Thumb과 Ghidra 명령어 참조에 의한 제한적 정적 분석으로 기록하며 Ghidra 의사코드를 확보했다고 주장하지 않는다. Ghidra 스크립트는 `analysis/`에만 두었다.
