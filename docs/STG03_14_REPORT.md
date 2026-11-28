# STG03-14 — 해외 Gen5 JNI 암호화·서명 처리 구조 정적 분석

## 1. 작업 ID
STG03-14 (승인된 신규 작업)

## 2. 목적
해외 US APK 유래 `libUSBEncdecjni.so`의 실제 암호화·서명 검증 처리 구조를 정적 분석으로 규명하고 국내형과 비교할 기술적 기준을 확보한다.

## 3. 분석 대상 및 환경
- 파일: `analysis/stg03-08-inputs/libUSBEncdecjni.so`
- SHA-256: `2e2af9baa9c6f373b40adec0e4923dde0ed8f1d316bdd73dc6ad23499c6de659`
- 출처: 해외 US APK `HKMC_Navi_GEN5_MOBIS_ExSL.apk` (`analysis/stg03-08-inputs/`, APK SHA-256 `0b99fc50…`), `lib/armeabi-v7a/`, package `com.mnsoft.navi` (US regional build, 정확한 SW 버전 미확인).
- ELF32 LE, ARM EABI5, `DYN`, stripped, 21 sections / 6 program headers.
- `.text` VMA 0x50F8–0xC038 (file offset = VMA, LOAD 0), `.rodata` 0xC038–0xD4E8, `.data` 0x11000, `.bss` 0x11818.
- ARM attributes: `CPU_name 7-A`, `CPU_arch ARM v7`, `CPU_arch_profile Application`.
- 방식: 기존 `objdump -d` 산출물(`*thumb.txt`)과 `llvm-objdump -d --triple=thumbv7-none-linux-android --start/stop-address` 교차 확인. 신규 도구 다운로드·전역 설치 없음.

## 4. 기존 disasm 오류 원인
- `llvm-objdump -d --triple=armv7 …` 전체 실행은 `.plt`는 올바르게 ARM 디코딩하지만 `.text`의 **Thumb-2 함수**(`fs_decrypt_aes` 0x5160 첫 워드 `4ff0e92d` = `push.w {r4-r11,lr}`)를 ARM으로 디코딩해 `svcmi #0xf0e92d` 같은 쓰레기를 생성한다.
- 반대로 `--triple=thumbv7`는 `.plt`를 Thumb으로 디코딩해 `e004`를 `b 0x4d90`으로 오해한다.
- **결론:** 기존 overall disasm의 신뢰 범위는 PLT/ARM 함수까지이며, `.text` 대부분은 Thumb 모드이므로 모드별 분리 디코딩이 필요하다. 기존 `*thumb.txt` 산출물은 Thumb 함수에 대해 신뢰할 수 있다.

## 5. 확인된 암호화 처리 구조
### 5.1 `_fsDecryptAes` (0x53B4, Thumb)
- 동작: 64자 hex 문자열을 nibble 단위로 파싱해 32바이트 키 버퍼를 만든 뒤 `fs_decrypt_aes(key, src, dst)` 호출.
- `fs_decrypt_aes` (0x5160, Thumb): `AES_set_decrypt_key` 후 입력 파일(`fopen/fread`, 0x1000B 블록)을 출력 파일에 `fwrite`. 즉 **파일→파일 AES 복호화**이며 OpenSSL AES API 사용.
- JNI `Java_..._checktccAES128` (0x7048)은 `_fsDecryptAes` → `_checkTccAES128` 순으로 호출.

### 5.2 `check_tcc_AES128` (0x852C, Thumb) — 하드웨어 cipher 접근 코드
- `open("/dev/cipher", O_RDWR=2)` 호출 코드 확인 (리터럴 0x8950 → 문자열 0xC7DC).
- `ioctl` 0x102(키 설정, 16B), 0x101(IV/벡터 설정, 32B 버퍼), 0x103(상태?), 0x104(데이터 처리) 호출 코드 및 처리 경로 구현 확인.
- `fread/fwrite` 스트림 처리와 `calcSHA224`, `[DEBUG:%s] src : %s, des : %s`, `[ENCDEC]Error calcAES128(%d, %d)` 로그 문자열 확인.
- 인자 `r7==1` 분기에서 `read_aes_key(sp+0xa4, 0x40)` 호출 코드 확인. 실제 런타임 실행 여부는 미검증.

### 5.3 `read_aes_key` (0x84E8, Thumb) — 파일 기반 키 로드 구현
- `ldr r3,[pc] @0x8528` → GOT `0x15ED0` = `aes128KeyPath`.
- `open(path, O_RDONLY=0)` → `read(fd, buf, len)` → `close(fd)` 구현 확인. 실제 호출 여부와 파일 내용은 미검증.
- **확정:** 이 함수는 문자열이 아니라 **파일 경로에서 AES 키를 읽는 구현**이다. `/dev/tcc-otp`를 열지 않는다.

### 5.4 OTP 식별자
- `tcc_otp_open/read/write/close`, `read_public_key_otp`, `write_public_key_otp`, `read_update_aes_key`, `set_security_key_to_otp`는 dynsym에 존재하며 Thumb disasm으로 추출 가능하다.
- `tcc_otp_open` (0x7E90)은 `open(fd, 2)` 후 `/dev/tcc-otp` 문자열을 참조하지만, 분석한 SO 범위에서 이 함수들을 **직접 호출하는 참조는 발견되지 않았다** (`bl` xref 0건, PC-relative literal 참조 0건). 이는 **분석 범위 내 직접 호출 참조 미발견**이며 실제 사용 여부는 UNKNOWN이다. OTP에 키가 있다는 기존 주장은 UNSUPPORTED 유지.

## 6. SIGN 처리 구조
- `Java_com_mnsoft_navi_NativeCall_verifySign` (0x56E4, Thumb): Java 문자열 인자 2개를 `GetStringUTFChars`로 변환해 `_verirySign(path1, path2, mode)` 호출.
- `_verirySign` (0x54A4, Thumb):
  - `fopen(pubkey_or_sig, "rb")`, `fopen(data, "r")`, 512B 버퍼에 `fread`.
  - `BIO_new_mem_buf` → `PEM_read_bio_RSA_PUBKEY` (PLT 0x4FD4).
  - `SHA256_Init` → `RSA_size`(256) → `fread` 256B → `SHA256_Update` → `SHA256_Final` → `RSA_verify` (PLT 0x4DE0).
  - `mode` 0/1/2에 따라 내장 PEM 3종 중 하나 선택 (`BIO_new_mem_buf` + offset 0x1C4/0x388).
- 내장 PEM 위치: 0x11010, 0x111D4, 0x11398, 0x115F0(`PublicKey` 심볼). 인코딩 기준: PEM `-----BEGIN PUBLIC KEY-----` 블록을 DER `SubjectPublicKeyInfo`(SPKI)로 변환한 DER 294 bytes의 SHA-256. 알고리즘 RSA-2048, e=65537.
- 전체 fingerprint(DER SHA-256):
  - 0x11010 `1d7873093ac6f7be426eea735803368c2cac358265432ef418acf6606771ed37`
  - 0x111d4 `9b20d65dd282796fd0f1fd2614a9b2229af48341b4f820f07d1cf50c397ab38b`
  - 0x11398 `c47540e94c8d2da115a5e3cfb0f60b35dda7c5d52c783f0e6664f1aa6ec7d54c`
  - 0x115f0 `c47540e94c8d2da115a5e3cfb0f60b35dda7c5d52c783f0e6664f1aa6ec7d54c` (0x11398과 동일)
- **확정:** 서명 검증은 **SHA-256 + RSA(PKCS#1 v1.5)** 코드 경로이며, 공개키는 SO 내 PEM 하드코딩, 데이터는 호출자가 지정한 경로의 파일. 기존 SIGN 8건 해시 불일치 결과는 변경 없음. 서명 대상 데이터 종류는 STG03-15에서 JNI 인자 레벨로 식별.

## 7. 국내 적용성 구분
- **해외에서 직접 확인:** 위 5~6항의 함수 역할, `/dev/cipher` ioctl 처리, 파일 기반 키 로드, SHA-256+RSA 검증 코드.
- **국내에서 직접 확인 (기존 STG03-13):** 보존 SD에 시스템 업데이트 payload 미식별, `.ver` 357개, FAT walk 458개, SIGN 8건 digest 불일치, OTP 문자열은 해외 SO에만 존재.
- **공통 구조 입증:** 없음. 국내 ENC/SIGN 처리 바이너리 미확보.
- **가설:** 해외와 동일 세대 Gen5이므로 유사한 cipher ioctl/서명 정책을 사용할 수 있다 — 근거 없음, 국내 자료로 검증 불가.
- **확인 불가:** 국내 ENC/LGK 키 유도, IV, 컨테이너 형식, OTP 호출 여부, 서명 대상 데이터. 국내 Root 적용성은 UNVERIFIED/BLOCKED 유지.

## 8. 완료 조건 충족
- 해외 암호화 함수 역할 규명: **충족** (`_fsDecryptAes`, `fs_decrypt_aes`, `read_aes_key`, `check_tcc_AES128`).
- OTP/cipher 사용 여부: **부분 충족** (`/dev/cipher` 사용 확인, OTP 미사용 확인).
- SIGN 처리 코드/데이터 종류: **부분 충족** (코드 경로 확인, 데이터 종류는 호출자 의존).
- 국내외 비교 근거: **충족** (국내 미확보를 명확히 구분).

## 9. 제한 및 후보
- 정확한 US APK SW 버전은 근거 확보 전까지 UNKNOWN. `NativeCall.naviJavaVersion = "GEN5M.ExSL.240926.1441"`는 DEX/JADX 문자열이나 공식 버전 식별자로 확정하지 않는다. ioctl request 코드 0x101–0x104의 커널 내부 의미 미확정.
- 기존 Thumb disasm의 신뢰성은 `fs_decrypt_aes`, `_fsDecryptAes`, `check_tcc_AES128`, `read_aes_key`, `_verirySign`, `Java_..._verifySign` 등 **검증된 함수 구간을 기준으로 판단**한다. 전체를 단일 모드로 디코딩한 산출물은 신뢰하지 않는다.
- 다음 필요 자료: 국내형 ENC/SIGN 처리 네이티브 바이너리 또는 커널/OTP 드라이버 헤더. 없으면 국내 적용성 평가는 중단 기준에 도달.
