# STG03-15 — 상위 호출 계층(APK/DEX/Java) 분석

## 1. 작업 ID
STG03-15 (승인된 신규 작업)

## 2. 목적
해외 US Navi APK의 Java/DEX 상위 호출 계층을 확인해 STG03-14의 네이티브 함수가 어떤 파일을 처리하는지 식별하고 국내 Root 연구에 기여할 연결 관계를 평가한다.

## 3. 보존 자료 확인
- 원본 APK: `analysis/stg03-08-inputs/HKMC_Navi_GEN5_MOBIS_ExSL.apk` (939,572 bytes, SHA-256 `0b99fc50219e7b1a97c972bd03f37ccc4d58a2f3e2a2adb9521c7967589a8a4f`).
- APK 구성: `AndroidManifest.xml` 20,480B, `classes.dex` 854,600B (SHA-256 `540f5479df635be496361e5cc4bb59ac6e22793ff76d248248c07f3d47e04335`), `lib/armeabi-v7a/libUSBEncdecjni.so` (SHA-256 `2e2af9ba…`), `libgnustl_shared.so`, `META-INF/CERT.RSA`.
- DEX/JADX 산출물: `analysis/stg03-08-jadx/sources/` (기존 보존), DEX opcode 추출 `analysis/stg03-08-inputs/dex-aes-evidence.txt`.
- Java 클래스: `NaviFileUtil.java`, `NativeCall.java`, `NaviLoading.java`, `NaviGLThread.java`.
- 동일 SO를 포함한 다른 APK: 확인되지 않음. EU 참조 `firmware/reference/.../HKMC_Navi.apk`는 0 bytes로 APK 아님. updater/Engineering APK 본체는 미확보(기존 문서와 동일).

## 4. 상위 호출자 및 데이터 흐름 (재현 가능)
- `NaviGLThread.loadNaviLibrary()` → `NaviLoading.loadNaviLibrary()` → `NaviFileUtil.libCheckUpdateNew(["libExSLAndroidJNI","libExSLNavi"])`.
- Kia 분기: SD `/storage/sdcard1/BIN/G40/Navi_Version_New.txt`와 **내부 앱 데이터 저장소** `/data/data/com.mnsoft.navi/BIN/Navi_Version_New.txt` 비교 후, 높을 때만 `runAESDecodingNew` 실행. `/data/data/...` 경로는 코드상 앱 데이터 경로이며 실제 저장 장치(eMMC 등)를 증명하지 않는다.
- `runAESDecodingNew` (NaviFileUtil.java 447–473): SD `<name>.enc` → 내부 앱 데이터 저장소 `<name>.so`로 `NativeCall.checktccAES128(null, srcPath, desPath, 1)` 호출. 실패 시 BIN 디렉터리 삭제 후 재시도, 재실패 시 boot fail 5/6.
- `runRSAVerifyNew` (415–437): 내부 앱 데이터 저장소 `<name>.so`를 첫 인자, SD `<name>.sign`을 둘째 인자로 `NativeCall.verifySign(desPath, srcPath, 1)` 호출. **반환 1을 성공 조건으로 요구**하며, 실패 시 BIN 삭제 후 재시도, 재실패 boot fail 6. 이는 코드상의 검증 성공 조건이며 실제 서명 검증 성공을 뜻하지 않는다.
- `NativeCall.java`: `checktccAES128(String,String,String,int)` 193행, `verifySign(String,String,int)` 367행 선언. DEX opcode 추출에서도 `loadLibrary("USBEncdecjni")`와 `checktccAES128(args=[...])` 확인.

## 5. JNI 인자 매핑 검증 (신규)
- `Java_..._verifySign` (0x56E4): JNI 인자 `str1`(Java 첫 문자열)을 `GetStringUTFChars`로 변환해 `r8`, `str2`를 `r7`에 저장 후 `_verirySign(r0=r8, r1=r7, r2=mode)` 호출 (0x5714–571a).
- `_verirySign` (0x54A4): `r4`(첫 인자)를 `fopen(..., "r")`로, `r7`(두 번째 인자)를 `fopen(..., "rb")` + `fread` 256B 서명으로 사용.
- **결론:** `verifySign(desPath=.so, srcPath=.sign, 1)`에서 서명 검증 대상의 **기능적 종류**는 **복호화된 내부 앱 데이터 저장소의 `.so` 파일**, 서명来源是 SD의 `.sign` 파일이다. 이는 기존 STG03-10의 "정적 호출 경로" 기술을 JNI 인자 레벨에서 독립 확인한 것이며 **실제 서명 검증 성공을 입증하지 않는다**. 기존 SIGN 8건 해시 불일치 원인은 미확정으로 유지한다.

## 6. 기능 분류
- 처리 대상: 내비게이션 앱의 **동적 로딩용 라이브러리 파일**(`libExSLAndroidJNI.so`, `libExSLNavi.so`)을 SD에서 내부 앱 데이터 저장소로 복원하는 과정. AES 복호화(.enc→.so) 후 RSA 서명 검증(.so+.sign)을 **성공 조건으로 요구**하고, `runRSAVerifyNew`가 1을 반환한 경우에만 `System.load()`로 로드한다. `System.load()` 호출은 이 성공 조건 뒤에 위치하며, 서명 검증 성공 자체를 입증하지는 않는다.
- 분류: **내비게이션 앱 라이브러리 복원 및 로딩 경로**. 시스템 업데이트(updater), Recovery, Engineering Mode APK와의 **분석 범위 내 직접 연결 근거는 미발견**이다. 기존 userdata의 updater/Engineering 등록 흔적은 별도 해외 관찰이며 이 APK의 호출 흐름과 연결되지 않는다. 해외 코드에서 확인한 구조를 국내형의 확인된 사실로 확대하지 않는다.

## 7. 국내 적용성 구분
- **국내 직접 확인:** 보존 SD에 `.enc`/`.sign` 파일과 `.ver` inventory가 존재, 시스템 업데이트 payload 미식별(STG03-13).
- **해외 직접 확인:** 위 4~6항의 호출 체인, 파일 경로, JNI 인자 매핑, 실패 처리.
- **검증된 공통점:** 파일명 패턴(`.enc`, `.sign`, `.so`) 유사성 및 해외 코드가 그 패턴을 실제로 처리한다는 정적 증거.
- **미검증 가설:** 국내 AVN이 동일 Java/JNI 코드를 사용한다 — 국내 Navi APK 미확보로 검증 불가. 동일 확장자만으로 동일 처리 구조로 판단하지 않는다.
- **판단 불가:**国内 ENC/LGK 실제 처리, SIGN 대상, updater/Engineering 연결, Root 적용성. UNVERIFIED/BLOCKED 유지.

## 8. 완료 조건 충족
- 상위 호출자 식별: **충족** (`NaviGLThread → NaviLoading → NaviFileUtil`).
- SIGN 검증 대상 종류: **충족** (복호화 후 내부 앱 데이터 저장소의 `.so`, 서명은 SD `.sign`; 실제 검증 성공은 미검증).
- 암호화 대상 기능 분류: **충족** (내비 앱 라이브러리 복원·로딩).
- updater/Engineering 연결: **분석 범위 내 직접 연결 근거 미발견** (기존 등록 흔적과 본 호출 흐름은 미연결).
- 국내 적용 자료 특정: **충족** (국내 Navi APK/updater 본체 부재를 구체적으로 특정).

## 8-A. 최종 APK 권한 관련 제한 확인 (기존 자료만)
- **패키지명/Manifest:** `docs/STG03_06_REPORT.md`의 기존 제한형 AXML 파서 결과에 package `com.mnsoft.navi`, versionCode `1`, versionName `1505201417` 보존. APK 내부 `AndroidManifest.xml` 20,480B와 `META-INF/CERT.RSA` 존재는 기존 ZIP 목록으로 확인. 이번 확인에서 바이너리 AXML을 새로 파싱하지 않음.
- **sharedUserId:** 기존 보고서와 JADX 산출물에 `sharedUserId` 선언 근거 없음. 미선언으로 확정하지 않고 **확인 근거 없음(UNKNOWN)**.
- **요청 권한·시스템 앱 선언:** 바이너리 AXML의 권한 목록은 기존 산출물에 없음. JADX 소스에는 `android.permission.*`, `SYSTEM_UID`, `system/app`, `priv-app` 직접 선언 근거가 없음. Manifest 선언과 실제 런타임 권한은 구분하며, 시스템 앱 여부는 UNKNOWN.
- **네이티브 로딩 앱 역할:** JADX에서 `NaviGLThread → NaviLoading → NaviFileUtil` 체인과 `System.load()` 확인. 이 앱은 내비게이션 앱의 네이티브 라이브러리 복원·로딩 주체.
- **UID/GID·SELinux 도메인 증거:** JADX의 `getUIDFromCrypto(...)`는 TomTom 인증서/UID 파일 경로를 다루는 앱 레벨 문자열이며 Linux 프로세스 UID/GID나 SELinux 도메인을 나타내지 않는다. `packages.xml` 등 기존 기록에는 updater/Engineering 등록 흔적이 있으나 실제 UID/GID·SELinux 도메인 증거는 확인되지 않음. 런타임 권한은 미검증.

## 9. 제한
- JADX 산출물은 기존 생성물을 재활용했으며 새 디컴파일은 수행하지 않음. Manifest 권한/컴포넌트의 상세 해석은 Root와 직접 관련이 없어 확장하지 않음.
- 실제 런타임 실행, 복호화 성공, 서명 검증 성공은 미검증. 코드 구현과 정적 경로만 확인.
- 정확한 US SW 버전은 UNKNOWN 유지.

## 10. 중단 판단
상위 호출 계층 질문은 해결됨. updater/Engineering APK 본체와 국내 Navi APK가 없으므로 국내 연결 연구는 자료 부족으로 중단한다. OTP/ioctl 상세 분석은 시스템 업데이트/Root와 직접 연관 증거가 없어 진행하지 않는다.
