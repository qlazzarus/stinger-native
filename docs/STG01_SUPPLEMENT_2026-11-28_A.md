# STG01-SUPP-20261128-A 후속 검증

## 1. 작업 ID
STG01-SUPP-20261128-A, 2026-11-28 KST. 이전 보완 조사의 부분 결과는 사용자 승인, 전체 완료는 미승인. 본 작업 결과는 리뷰 대기다. STG03·04 및 STG05 조사 완료 승인을 유지하고, STG06 실차 ADB·Root NO_GO와 Milestone 1 미달성을 유지한다.

## 2. 작업 목적
사용자가 확보한 gen5w-utils의 실제 고정 커밋을 정적으로 검토하고 국내 `.ver`와 ENC의 관련성을 안전한 오프라인 방법으로 확인한다.

## 3. 수행한 작업
사용자 로컬 소스의 Git 상태와 30개 추적 파일을 조사해 SHA-256 인벤토리를 만들었다. 요청된 일곱 스크립트와 직접 호출되는 AES·ODEX 보조 코드를 읽었다. 검토된 `parse_ver.py` 사본만 격리 옵션으로 실행했다. ANALYSIS_HOST 이름 해석 실패 후 국내 SD **이미지 사본**을 파일로 읽어 FAT32 루트의 `.ver`만 별도 경로에 추출하고 기존 manifest와 비교했다. 실물 SD·실차에는 접근하지 않았다. ENC 비교는 이전 정적 분석 증거를 재사용했다.

## 4. 변경 파일
이 보고서 및 Git 제외 `analysis/stg01-supp-a/`의 `.ver` 분석 사본 2개, 검토한 파서 사본, 파서 출력, 읽기 전용 이미지 추출 스크립트, 소스 인벤토리와 대조 JSON. 기존 보고서와 연구 자료는 수정·삭제하지 않았다.

## 5. 실행한 명령과 재현
소스: `git -C UPSTREAM_DIR/gen5w-utils log -1 --format='%H%n%ci%n%D'`, `git status --porcelain=v1 --untracked-files=all`, `git ls-files -s`, `shasum -a 256` 및 코드 읽기. `git ls-remote https://github.com/Helloyunho/gen5w-utils.git HEAD`는 DNS 실패; `ssh -o BatchMode=yes -o ConnectTimeout=4 ANALYSIS_HOST true`도 이름 해석 실패. 이는 샌드박스 실행 환경의 관측이며 모든 네트워크나 ANALYSIS_HOST의 장애를 증명하지 않는다. 네트워크 설정 변경 없음.

이미지에서 동일한 파일을 재추출하는 명령은 새로운 출력 파일을 지정한다. 스크립트는 기존 출력 덮어쓰기를 거부하며 FAT geometry와 기존 manifest의 SHA-256을 검사한다.

```sh
python3 -I -B analysis/stg01-supp-a/extract_ver_readonly.py \
  firmware/original/stinger_sd_original.img /private/tmp/stinger-ver-check.ver
shasum -a 256 /private/tmp/stinger-ver-check.ver
python3 -I -B analysis/stg01-supp-a/parse_ver.py /private/tmp/stinger-ver-check.ver
```

실행한 시험은 `/private/tmp`가 아닌 `analysis/stg01-supp-a/stinger.ver`를 사용했고 stdout을 `parse_ver_output.txt`로 저장했다. `-I -B`는 Python 환경 변수와 사용자 경로 및 바이트코드 생성을 제한하며 별도의 완전한 OS 샌드박스나 네트워크 차단을 뜻하지 않는다. 명령 자체는 기존 실행 샌드박스에서 수행했다. 독립 파싱과 과거 JSON 인벤토리 대조 결과는 `ver_manifest_comparison.json`이다.

## 6. 테스트 결과 및 무결성
- `parse_ver.py` 실행 종료 0, 헤더 1행과 파일 357행 파싱. `.ver` 사본·파서 사본은 실행 전후 SHA-256 동일. 별도 두 번째 추출은 SHA-256 동일 및 `cmp` 일치.
- 과거 `manifest/firmware_inventory.json`의 파일 경로·크기와 `.ver` 357개 항목을 대조해 일치 357, 누락 0, 크기 차이 0. 이 비교는 현재 서버 파일 전체에 대한 검사가 아니며 CRC나 서명 검증도 아니다.
- `.ver`의 이미지 사본에서 읽은 바이트와 분석 사본 SHA-256 `d3c74fa43def7f4caa03920e1c58dc84fde085e55c70578f866b7a5c1e51b618`, 38,060 bytes. 기존 STG02 manifest와 일치. 작업 후 SD RAW 이미지 사본 전체 SHA-256 `d60f6847ac0af52d7c473ab004d153d5ded69d974acaea888df03cc50a9a232b`는 기존 보존 기록과 일치한다. 작업 직전 새 전체 해시는 계산하지 않았고, 원본 물리 SD는 이번에 접근하지 않아 현재 해시를 주장하지 않는다.
- 7개 도구의 나머지 6개는 실행하지 않았다. ENC 복호화·서명 검증도 미수행이다. 원본 자료 전체의 전후 전수 해시를 재확인한 것은 아니다.

## 7. 확인된 사실

### A. 소스 확보 및 범위
**CONFIRMED**: 사용자 제공 경로 `UPSTREAM_DIR/gen5w-utils`, 원격 [Helloyunho/gen5w-utils](https://github.com/Helloyunho/gen5w-utils), 브랜치 `main`, HEAD `c8d6bc476dd983c1fbf7c311f201e6f0d4aed47f`, 커밋 시각 `2024-02-12 04:30:25 +0900` (= 2024-02-11 19:30:25 UTC). 작업 트리에 변경·미추적 파일이 없었다. 이 사실은 원격을 새로 조회한 인증이 아니라 로컬 Git 객체 및 사용자 제공 출처를 확인한 것이다. Apache-2.0. 30개 파일별 경로·크기·SHA-256은 `analysis/stg01-supp-a/source_inventory.json`. 전체 `requirements.txt`: `pycryptodome >= 3.17`, `lief >= 0.13.0`, `keystone-engine >= 0.9.2`, `numpy >= 1.25.2`; 개별 도구가 모두 필요로 하는 것은 아니다. README는 APKTool, smali/baksmali 및 Android 4.4.2 system dump 등을 특정 기능 의존성으로 설명한다. 설치하지 않았다.

### B. 일곱 도구 정적 검토
공통: 이하 근거는 위 커밋의 실제 소스이고, 인용된 `.ver` 시험을 제외하면 실행 재현하지 않았다. 코드에 네트워크 호출은 없으나 APK 도구가 호출하는 외부 실행 파일의 행동은 별도다. 입력·출력 경로 동일 여부를 도구가 보장하지 않으므로 신뢰하지 않는 입력과 원본 경로를 그대로 넘기지 않는다.

| 도구 및 관련 함수 | 입력·형식·필수 필드 및 출력 | 암호·무결성 / 의존성 / 쓰기·삭제 / 비교·적용성 |
|---|---|---|
| `tarlist_decrypt.py` `decrypt_tarlist` | `TarList.txt_encrypted` 바이트 전체; magic·헤더 검증 없음. 동일 길이 별도 바이트 출력. | 고정 XOR `0x11`, 인증 없음; Python 표준 라이브러리. 출력 부모 생성 및 `wb` 덮어쓰기 가능, 입력과 같은 경로면 손상 가능; 삭제 없음. 자체 LGK 검사기와 목적 다름; 국내 TarList 대응 미확인. |
| `decrypt_navi.py` `decrypt_navi` → `utils/decrypt_aes128.py` | Gen5W `sw_backup` 내 암호화 내비 라이브러리 전체; magic·헤더 검사나 스킵 없음, 복호화 바이트 파일 출력. | 고정 16-byte 키·IV, AES-128-CBC, 키/IV 길이 보정, 비정렬 ciphertext는 암호문을 패딩한 뒤 복호화하며 결과 PKCS#7 unpad. 인증·서명 확인 없음. PyCryptodome. 출력 `wb` 덮어쓰기, 삭제 없음. `src/stinger_lgk_inspector.py`는 구조 탐지기이지 같은 복호화기가 아님. 국내 적용 미확인. |
| `parse_update_info.py` `parse_update_info` | 텍스트 `SWVERSION - TYPE.REGION.MAJOR.VMINOR`, 이어서 `./경로` 및 `: 파일:sha224`. 첫 행은 고정 위치·마침표 필드, 정수 변환 필수. 결과 stdout. | SHA 문자열만 추출하며 값·길이·서명 미검증. Python 표준 라이브러리, CLI 파일 쓰기·삭제 없음. 자체 제한형 인벤토리와 용도 일부 유사; 국내 대상 미확인. |
| `parse_ver.py` `parse_ver` | 텍스트 첫 행 7개 `|` 필드, 후속 행 6개; 숫자 필드는 정수 변환. `+` 등의 내용과 마지막 플래그를 검증하지 않음. stdout. | CRC32·크기 필드 파싱만 수행. Python 표준 라이브러리, CLI 파일 쓰기·삭제 없음. 기존 전용 `.ver` 파서는 발견하지 못했고 기존 STG03-02의 텍스트 검색·manifest와 비교. 국내 사본 파싱 성공은 이 포맷에 한정. |
| `unpack_apk.py` `unpack_apk` | `.apk` 확장자와 존재 검사, 인접 `.odex`가 있으면 system 경로 필요; 내부 ZIP magic·APK 무결성 검사 없음. 출력은 APKTool 디렉터리와 선택적 `classes.dex`. | APKTool 및 필요 시 smali/baksmali·system/framework; `odex_to_dex`는 임시 디렉터리를 생성하고 종료 시 제거. 외부 도구가 출력 생성. `shell=True`와 인용되지 않은 경로가 있어 명령 주입·공백 오류 위험. 기존 DEX 색인과 목적 일부 중복, 국내 APK 본체·framework 미확보. |
| `sha224_gen.py` `generate_hash` | 임의 파일을 16,777,088바이트씩 읽고 각 SHA-224 이진 digest를 연결해 다시 SHA-224; stdout 16진수. magic 없음. | 일반 파일 전체 SHA-224와 다름, 서명·정품성 확인 아님. 표준 `hashlib`, 쓰기·삭제 없음. 기존 manifest SHA-256과 알고리즘이 다름. 국내 `.ver` CRC와 동일하다는 근거 없음. |
| `sha256_gen.py` `generate_hash` | 위와 같은 청크 방식의 SHA-256 이중 단계, stdout. magic 없음. CLI 도움말에 sha224라고 오기. | 일반 SHA-256과 다름; 인증 없음. 표준 `hashlib`, 쓰기·삭제 없음. 기존 SHA-256 manifest와 직접 대조 불가. 국내 사용 여부 미확인. |

`parse_ver` 및 `parse_update_info`에는 생성 함수도 있으나 CLI에서 호출하지 않았고 생성·재패키징은 하지 않았다. `unpack_apk` 외부 명령은 검토되지 않아 실행 금지. 각 소스에 실제 입력 내용을 인증하는 함수는 없다.

### C. 국내 `.ver` 구조
**CONFIRMED**: 이미지에서 추출한 파일은 ASCII 바이트(UTF-8로도 디코딩 가능), LF 개행, 358행. 첫 행은 `+|18051|CK_20MY.KOR.SOP.061.250114.STD_H|KM|Stinger_2019_2020_Standard_Gen5_UVO|1410|1`. 이후 행은 경로·파일명·파일 버전·부호 있는 CRC32 표기·크기·플래그 6개다. `upgrade.lgk` 1,741,294,433 bytes, `HKMC_Navi_LCN.apk` 0 bytes 및 네 ENC의 크기가 파싱과 과거 manifest에서 일치한다. 파일의 CRC값을 실제 계산하지 않았으며 SHA 필드는 이 `.ver` 구조에서 확인되지 않았다. 정확한 기기 모델과 SD-내장 펌웨어 일치 여부는 별개다.

파서가 각 파일의 상위 경로 첫 필드를 버리므로 stdout만으로 중복 이름의 경로를 구분할 수 없다. 357개 경로 대조는 원본 텍스트의 첫 필드를 별도로 읽어 `\\`를 `/`로 변환해 수행했다. 일부 CRC는 음수여서 부호 있는 32비트 표현으로 보이나 실제 검증 규칙은 확인하지 않았다.

### D. AES 비교
| 구분 | Gen5W 소스 | 기존 US Stinger V140 APK 정적 분석 |
|---|---|---|
| 경로 | `make_patched_firmware.py`는 `sw_backup.tar` 아래 `enc_libExSLAndroidJNI.so`를 찾아 `decrypt_navi` 호출; 이 생성 코드는 실행하지 않음 | `NaviLoading` → `libCheckUpdateNew` → `runAESDecodingNew` → JNI `checktccAES128` mode 1 → `_fsDecryptAes` → `fs_decrypt_aes`; 기존 [STG03-10](STG03_10_REPORT.md) |
| 처리 | 작성자 기술상 Gen5W sw_backup의 내비 라이브러리 전체 | 미국 APK가 이름 지정한 SD의 `.enc`를 `.so`로 처리하는 정적 내비 경로. 뒤에 별도의 `.sign` RSA 검증 호출이 있음. LGK/OTA 처리라는 근거 없음 |
| 암호·키 | AES-128-CBC, 16-byte 상수 키 | AES-CBC 함수에서 256-bit 키 설정 인자 및 32-byte 버퍼 관찰. 명칭 `checktccAES128`만으로 128비트라고 판단 불가. 실제 실행 및 암호문 성공 미확인 |
| IV·범위 | 코드 상 고정 16-byte IV, 입력 시작부터 전체 전달 | 16-byte 초기화 데이터 복사와 CBC 호출은 관찰됐으나 IV 값·두 구현의 동일성은 이번에 확정하지 않음. 명시적 헤더 스킵은 기존 분석에서 보이지 않음 |
| 패딩 | 헬퍼는 정렬되지 않은 입력에 pad 후 복호화, 결과에서 PKCS#7 unpad | 마지막 블록에서 끝 바이트에 따른 출력 길이 조정 관찰, 전체 패딩 유효성 검증은 미확인 |
| 증거 한계 | 정적 소스, 국내 대상 실행 없음 | APK·native 라이브러리 정적 분석, 실제 대상 복호화·서명 성공 없음 |

**INFERRED**: 둘 다 ExSL 계열 내비 라이브러리와 관련 있지만 파일명·배포 위치·키 크기가 다르다. 같은 바이너리, 같은 암호 포맷 또는 서로 다른 처리 계층이라는 어느 쪽도 확정할 수 없다. 암호화 알고리즘 차이만으로 국내 파일과의 비호환을 입증하지 않는다.

### E. 국내 ENC 예비 비교
기존 `analysis/lgk/enc_comparison.json`과 해당 summary 기준, G40/G45 두 파일 각각의 쌍은 동일 SHA-256이다. JNI는 485,024 bytes / `3b383aa8605b471350fa694aa5cd5fde7f093d2288db6e419ab8a08b86c5fce7`; Navi는 48,783,584 bytes / `8abdd84554fc5149c59d7a408cad66bac8b304c4ea844e668776b4a8b1af9b0f`. 각 크기는 16의 배수이며 첫 32바이트는 `31ebc4a5e3a721f9bbef2ac428c29dd664d936b43bbb7be15165bed1ac4c124a`로 같다. 알려진 평문 ELF magic은 보이지 않는다. 이 prefix의 의미, 헤더 경계, 암호문 시작점은 UNKNOWN; 16바이트 정렬과 이름 유사성은 AES-128 형식 동일성 증거가 아니다. 원본 ENC는 이번에 새로 읽거나 해시하지 않았다. **BLOCKED**: 동일 형식 근거 미충족으로 `decrypt_navi.py` 실행 보류. 무작위 키 탐색 없음.

## 8. 추론 및 가설
국내 `.ver`와 Gen5W 도구는 파일 목록 메타데이터의 문법을 공유한다. 이는 펌웨어 컨테이너·암호·실차 소프트웨어가 같다는 증거가 아니다. US JNI 및 Gen5W 소스는 모두 내비 라이브러리에 관여하는 정적 경로지만 실제 같은 데이터에 적용되는지 미확인이다.

## 9. 미검증 사항
국내 AVN의 OS·실제 처리 코드, `upgrade.lgk` 내부, 국내 ENC plaintext·키·서명 및 Gen5W sw_backup과의 동일성, APK 내 보안 검증의 실실행, 전체 펌웨어·내장 저장소 백업과 복구는 미확인. 이전 자체 분석기에 `.ver` 전용 파서는 없어서 이번 비교는 독립 짧은 코드와 과거 인벤토리로 대체했다.

## 10. 위험 및 제약
7개 파일의 정적 검토는 모든 외부 의존 프로그램이나 저장소 전체의 보안 감사를 의미하지 않는다. 입력의 CRC·파일 경로는 검증되지 않은 자료로 취급한다. 원본 SD, 실차, CAN, MICOM에 접근하지 않았다. 펌웨어 실행·변경·재패키징·설치, 소프트웨어 설치와 대용량 다운로드는 없었다.

기존 보완 보고서는 소스 확보와 국내 `.ver` 시험을 미완료로 기록했는데, 이 후속 작업에서 해당 두 항목을 수행했다. 이전 보고서의 당시 기록은 보존한다. 이전 보고서의 도구 커밋 날짜 2024-02-11은 UTC 기준이며 한국 시간으로는 2024-02-12다. 2026-11-28 조회 환경에서는 GitHub 직접 DNS 접근 실패가 재현됐으나, 사용자가 별도로 확보한 소스를 사용할 수 있었다.

## 11. 완료 조건 충족 여부
고정 소스와 인벤토리, 일곱 도구 검토, 국내 `.ver` 시험 및 과거 manifest 대조, AES 경로의 비교와 동일성 **미확정** 판단, 기존 ENC 구조 비교를 수행했다. 이미지 사본의 해시 결과와 원본 변경 여부의 증거 범위는 위 6절을 따른다. 작업 결과는 사용자 리뷰 대기이며 전체 보완 연구와 실차 진입 승인이 아니다.

## 12. 다음 작업 제안
국내와 동일 버전의 합법적 출처에서 실제 내비 복호화 호출 코드 또는 대응하는 알려진 평문·서명 검증 자료가 확보되면 형식·키·IV·입력 범위를 정적으로 비교한다. 그 전까지 국내 ENC 복호화 시험과 실차 ADB·Root 접근을 보류한다. 이번 `.ver` 성공을 LGK 해제 가능성으로 확대하지 않는다.
