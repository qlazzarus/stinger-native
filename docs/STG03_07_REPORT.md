# STG03-07A~D 미국형 펌웨어 심층 정적 분석 — 리뷰 대기

## 1. 작업 ID
STG03-07A~D, 2026-11-27. STG03-01~06 수행 결과 승인, 07A~D 착수 승인. STG03 진행 중, STG04 이후 미착수, Milestone 1 미달성.

## 2. 작업 목적
공개 연구와 미국 ZIP의 복호화 전제, 기존 userdata/cache·snapshot, 내비게이션 APK의 DEX·ELF와 ENC 연결 단서를 원본 변경 없이 분석한다.

## 3. 수행한 작업
ANALYSIS_HOST의 기존 이미지와 manifest를 재사용했고 미국 ZIP은 별도 신규 분석 디렉터리에 작업 사본을 만들었다. 공개 Tucson 연구에서 명시된 하나의 ZipCrypto 키 상태만 작은 항목에 적용해 검증했다. userdata의 기존 디렉터리 인벤토리에서 설정·DB·컴파일 코드 후보를 선별하고, 설정 DB를 별도 작업 사본으로 복사해 SQLite immutable read-only로 무결성과 테이블명만 확인했다. 앱 설정은 키 이름과 SHA-256만 확인했고 계정·식별·토큰 원문과 DB 값을 기록하지 않았다. APK manifest·DEX 색인, 선택 메서드의 제한된 명령 해석, ELF 심볼 및 APK 전체 엔트리의 ENC prefix 검색을 수행했다. snapshot의 첫 1 MiB 및 sparse chunk 출력 구간과 1 MiB 단위 비영(非零) 분포를 조사했다. 대용량 작업을 순차로 `nice -n 15` 실행했다.

## 4. 변경 파일과 산출물
이 보고서, `docs/UPSTREAM_COMPATIBILITY.md`, `docs/tasks/STG03.md`, `docs/DECISIONS.md`, `ROADMAP.md`, `src/stinger_zipcrypto_probe.py`, `src/stinger_dex_index.py`, `tests/test_zipcrypto_probe.py`, `tests/test_dex_index.py`. ANALYSIS_HOST `LOCAL_ARTIFACT_DIR/analysis/stg03-07-usa/`에 254,145,495-byte ZIP 작업 사본, 민감할 수 있는 `settings.db.work`, `zip_probe_summary.json`, `userdata_summary.json`, `apk_manifest_components.json`, `apk_dex_index.json`, `apk_method_declarations.json`, `apk_aes_invocations.json`, `snapshot_regions.json`을 저장했다. DB 값은 보고서·Git에 넣지 않는다. 기존 `stg03-06-usa/userdata_file_inventory_v2.json`을 재사용했으며 대용량 분석 자료는 Git에 포함하지 않는다.

## 5. 실행한 명령 및 도구
SSH, `df`, `uptime`, `free`, `sha256sum`, `cp -n`, `stat`, `zipinfo -v`, `debugfs` read-only `cat`/`dump`/`ls`, Python 3.14 `zipfile`·`sqlite3` immutable read-only, `readelf -Ws`, `objdump -d`, 제한형 DEX 인덱서 및 명령 해석기, 공개 연구 키 1회 검사기. gen5fw 고정 커밋 `8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27` 소스는 읽기만 했다. 주요 원격 분석 명령과 테스트는 종료 0. `objdump`는 ARM을 지원하지 않아 `can't disassemble for architecture UNKNOWN`을 표시했다. 이를 `head` 파이프에 넣어 개별 숫자 종료 코드를 기록하지 못했다. Python DEX·AXML 분석기는 제한형이며 전체 의미 분석·외부 도구 교차 검증은 아니다. `unzip`, `zipinfo`, `readelf`, `objdump`, `debugfs`는 기존 설치품; 새 시스템 도구 설치·sudo 없음.

## 6. 테스트 결과
`python3 -m unittest discover -s tests -v` 29건 성공. 새 ZipCrypto 검증기는 Python 표준 `zipfile` 복호화 동작과 합성 데이터를 비교했고, DEX 인덱서·선택 명령 해석기는 헤더·경계·잘못된 opcode fail-closed와 선언 파싱 합성 테스트를 통과했다. 새 도구 SHA-256: `src/stinger_zipcrypto_probe.py` `7af17a8dcb64a08f0959c52359b6189305ab674bc40fc64b71dd9467b7cad272`; `src/stinger_dex_index.py` `af1599c8bd5e0b207dd2ac307cb860e11a1484e6e610f3c14dad6c01d55ebc6d`. 단위 테스트는 모든 DEX opcode·제조사 ZIP과의 완전 호환성을 증명하지 않는다.

## 7. 확인된 사실
### 07A ZIP
작업 사본과 원본 `update_package.zip` 크기 254,145,495 bytes, SHA-256 `b8779515ab2d9c978b2ced56054f8ac0f24f0b101ed255bd95e42060edb48180`; 원본은 작업 사본 작성 전·후 및 최종 확인에서 일치했다. 중앙 항목 `update.zip`, `otacerts.zip`은 둘 다 stored method 0, flag `0x0009`(암호화·data descriptor), 압축 크기가 원본 크기보다 12 bytes 크고, extra는 0x5455 시간 및 0x7875 Unix 필드다. AES extra 0x9901·strong encryption 플래그·method 99는 보이지 않았다. 이는 전통 **ZipCrypto에 부합하는 정황**이나 성공적인 복호화로 최종 확인되지는 않았다.

[원 연구](https://xakcop.com/post/hyundai-hack/)는 유럽 Tucson 2020 `TLFL.EUR.SOP.V126.220421.STD_M`의 같은 두 stored 항목에 대해 ZipCrypto known-plaintext 방법으로 해당 사례의 키를 얻고, 다른 방법으로 차종의 시스템 속성에 기반한 비밀번호를 도출했다고 설명한다. 현재 미국형은 `CK19.USA.SOP.V140.250506.STD_H`로 차종·지역·버전이 달라 키 동일성은 미확인이다. 현 파일 구조에 근거해 원 논문에 기재된 **Tucson V126 키 상태 한 개만** `otacerts.zip` 1,215-byte 암호화 데이터에 시험: 확인 바이트 불일치, 평문 CRC32 불일치. 해당 키로 재현 실패이며 미국 ZIP에 대한 암호·키 부재를 증명하지 않는다. 추가 추측·무차별 탐색은 하지 않았다. `update.zip` 및 `otacerts.zip` 평문·내부 목록 미확보, 압축해제 CRC와 제조사 서명 검증 미수행. 공개 문서에 언급된 시스템 속성 기반 비밀번호는 현재 해당 시스템 속성 및 업데이트 앱 코드를 확보하지 않아 미국형에 대입할 근거가 없다.

판정 **PARTIALLY_COMPATIBLE**는 외부 컨테이너·두 이름 수준 일치만 의미한다. `encrypt_*` 실물, 12-byte 암호화 입력 헤더·암호화 방식과 gen5fw 복호화 호환성은 UNKNOWN이다. `gen5.py`는 쓰기·암호화/재패키징 코드가 있어 실행하지 않았다.

### 07B userdata/cache
기존 userdata EXT4 인벤토리 291개 디렉터리·1,539개 항목을 재사용했다. `.dex`, `.odex`, `.vdex` 및 dalvik-cache 정규 파일은 확인되지 않았고, userdata 내 해당 업데이트 앱 데이터에는 cache 디렉터리와 lib symlink 흔적만 확인했다. Engineering 앱 데이터에는 두 설정 파일 `animation_switch.xml`(124 bytes, SHA-256 `893b93c1e6c2dcbf297bf0df1e5c9eab7aa19312ff13f4d62bc5c1f79b06f949`)과 `DisChargeWarningCheck.xml`(128 bytes, SHA-256 `21736abda42493acebdcee1dcd2e72e704019ceca828f4137e7d5120e82dab4f`), 각 키 1개가 있다. LGK·ENC 처리 구현이나 업데이트 로그·상태의 직접 근거는 확인되지 않았다.

`/data/com.android.providers.settings/databases/settings.db` 사본 69,632 bytes, SHA-256 `01828927e0183e80da3784d07ed2880c6cb7390a3f73349f9d8c3378003bd1f3`; SQLite `mode=ro&immutable=1`, `quick_check=ok`. 관련 키 이름 `adb_enabled`는 global 테이블에 있으나 값을 읽지 않았고 기능 활성화·인증은 UNKNOWN이다. immutable은 저널을 재생하지 않으므로 동반 저널이 필요한 일관 상태까지 증명하지 않는다. cache EXT4 최상위는 `lost+found`뿐이다. 이전 06 보고서의 업데이트·Engineering APK 경로는 `packages.xml` 등록 정보이며 본체는 여전히 미확보.

### 07C 내비게이션 APK·ENC
`HKMC_Navi_GEN5_MOBIS_ExSL.apk`, SHA-256 `0b99fc50219e7b1a97c972bd03f37ccc4d58a2f3e2a2adb9521c7967589a8a4f`, package `com.mnsoft.navi`, versionCode 1, versionName `1505201417`. AXML 검사상 Activity `.NaviApp`, `.NaviLoadingActivity`; Service `NaviService`, `.InterfaceService`; Receiver 4개, Provider 1개. 권한에 위치/GPS 관련 제조사 권한, 저장소 쓰기, 전화 상태·전화, Bluetooth, 부팅 완료 및 네트워크 관련 권한이 포함된다. 전체 권한·컴포넌트는 ANALYSIS_HOST JSON 참조. 06에서 확인한 `META-INF/CERT.RSA` 등 존재와 서명 검증 성공은 다르다.

`classes.dex` 854,600 bytes, SHA-256 `540f5479df635be496361e5cc4bb59ac6e22793ff76d248248c07f3d47e04335`, 11,241 strings, 543 types, 191 class definitions, 3,471 method IDs. DEX 코드 항목에서 `NaviFileUtil.runAESDecoding`과 `runAESDecodingNew`의 정적 invoke 명령이 `System.loadLibrary` 및 `NativeCall.checktccAES128`을 참조하고 같은 코드에서 `USBEncdecjni` 문자열을 로드한다. `NativeCall.checktccAES128`과 `verifySign`은 native 선언이며 APK의 `lib/armeabi-v7a/libUSBEncdecjni.so`는 대응 JNI export와 `fs_decrypt_aes`, `cipher_run_decrypt`, `check_tcc_AES128` 정의, `AES_set_decrypt_key`, `AES_cbc_encrypt`, `RSA_verify` 등의 import를 갖는다. ELF는 ARM ELF32이며 이전 06 보고서에 크기·해시·DT_NEEDED를 기록했다. 이는 코드·정적 호출 참조 근거지만 분기별 실행, 구체적 입력/출력 데이터 흐름, 실제 ENC 또는 LGK 처리·키·IV를 증명하지 않는다. ARM disassembler 미지원으로 네이티브 함수 본문 호출 관계 미확인이다. DEX에 `/libExSLNavi.so`, `/libExSLAndroidJNI.so`, `/storage/upgrade` 및 AES 관련 문자열이 있지만, 독립 `.enc` 이름과 LGK의 정확한 DEX 문자열은 없었다. APK의 읽을 수 있는 69개 엔트리 전체(합계 1,982,210 bytes)의 공통 32-byte ENC prefix 검색은 0건, 건너뛴 파일 0. 부재는 다른 자료·동적 값의 부재를 뜻하지 않는다.

### 07D snapshot
기존 `snapshot.raw` 201,326,592 bytes, SHA-256 `1ac536509eb9433b80987ee01d807b63ab4ab03add724979da505e4fe8ccf3da`. sparse 출력 구조: RAW 4,096 bytes → FILL 98,082,816 bytes → RAW 52,932,608 bytes → FILL 50,307,072 bytes. 192개 1 MiB 구간 중 53개에 비영 바이트가 있었고 첫 1 MiB에는 148개가 있었다. 그 첫 구간에 검사한 gzip·ZIP·sparse·Android boot·ext4 magic·`quickboot`·`snapshot` 문자열은 미발견. 이는 전체 이미지의 서명·형식 부재를 보장하지 않는다. 06의 `file`/`blkid` 미식별 결과 유지. Quick Boot와의 관계 및 실제 내용은 UNKNOWN, 후순위로 둔다.

## 8. 추론 및 가설
내비게이션 APK에는 AES 관련 코드와 JNI 진입점의 정적 호출 경로가 있으므로 ENC 처리 연구의 후보 근거가 생겼다. 그러나 공통 prefix 및 실제 `.enc` 입력이 그 경로에 전달되는지, 국내 LGK와 관계가 있는지는 UNKNOWN이다. [공개 후속 연구](https://xakcop.com/post/hyundai-hack-2/)의 서명·Recovery 설명은 다른 펌웨어 사례이며 이 차량에 적용하거나 동일하다고 간주하지 않는다.

## 9. 미검증 사항
두 내부 ZIP에 대한 접근·CRC·서명, system/boot/Recovery 및 업데이트·Engineering APK 본체, native 함수의 분기·인자·실행 결과, ENC 처리 범위, snapshot 전체 형식, 현재 국내 AVN의 상태. APK AXML·DEX 파서는 외부 정식 도구와 교차 검증하지 않았다. `adb_enabled` 값은 조회하지 않았다.

## 10. 위험 및 제약
ANALYSIS_HOST 시작 약 345 GiB, 종료 369,625,669,632 bytes(약 344.24 GiB), 100 GiB 운영 여유 충족. 시작·종료 load average는 0.00 근처, available RAM 약 3.6 GiB; 연속 서비스 성능 측정이나 기능 테스트는 하지 않아 영향 없음을 확정하지 않는다. 원본 ZIP·APK, userdata/cache/snapshot 분석 이미지의 전후 해시는 일치. snapshot 원래 sparse 및 ELF 사본은 이전 06의 해시와 이번 사후 해시가 일치하나 07 시작 직전 별도 재해시는 기록하지 않았다. 전체 2,206개 원본 파일을 이번에 재해시하지 않았으며 기존 manifest는 보존했다. 파일 삭제, gen5fw 실행·패키지 변경, 추가 다운로드·실차 접근·ANALYSIS_HOST 서비스 변경은 수행하지 않았다.

## 11. 완료 조건 충족 여부
07A~D의 독립 분석은 수행했으나 미국 ZIP 복호화·내부 CRC/서명, system·Recovery 및 앱 본체 확보는 미완료다. 단계 결과는 사용자·ChatGPT 리뷰 및 승인 대기다. STG04는 미착수다.

## 12. 다음 작업 제안
인증된 출처의 미국형 시스템 속성·업데이트 앱 확보 가능성과 단일 키 시험의 한계를 우선 검토한다. 별도 승인 범위에서 ARM/DEX 정적 도구 확보 또는 안전한 분석 환경을 검토해 `checktccAES128`의 인자·파일 처리 흐름을 교차 검증한다. ZIP 비밀번호 추측·무차별 대입이나 실차 테스트는 수행하지 않는다.
