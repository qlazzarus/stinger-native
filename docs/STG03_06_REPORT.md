# STG03-06A~D 미국형 펌웨어 정적 분석 — 리뷰 대기

## 1. 작업 ID
STG03-06A~D, 2026-11-27. STG03-01~05B 완료 승인, 06A~D 착수 승인. Milestone 1 미달성, STG04 이후 미착수.

## 2. 작업 목적
미국 Stinger Gen5 공식 자료의 ZIP, sparse, ENC·APK 및 시스템 구성 단서를 원본과 분리된 ANALYSIS_HOST 작업 공간에서 정적으로 분석하고 gen5fw 및 국내 자료와 비교한다.

## 3. 수행한 작업
ANALYSIS_HOST 입력과 manifest를 확인하고 ZIP 로컬 헤더·중앙 디렉터리 및 위험 항목을 조사했다. 암호화된 ZIP 항목은 암호가 없어 추출하지 않았다. sparse 구조 검증 후 테스트한 자체 변환기로 신규 파일에 순차 변환, `file`, `blkid`, `dumpe2fs`, 읽기 전용 `debugfs`를 사용했다. EXT4에서 GZIP 2개를 별도 분석 폴더로 복사하고 각각 128 MiB 상한으로 풀어 sparse를 추가 변환했다. APK ZIP 메타데이터·바이너리 manifest 및 특정 라이브러리의 ELF를 비실행 분석했다. 국내·미국 ENC와 업데이트 목록을 비교하고 gen5fw 고정 소스를 읽었다. 호스트 마운트·저널 재생, 펌웨어 내부 실행, gen5fw 복호화, 외부 다운로드·실차 접근은 하지 않았다.

## 4. 변경 파일 및 산출물
`docs/STG03_06_REPORT.md`, `docs/UPSTREAM_COMPATIBILITY.md`, `docs/tasks/STG03.md`, `docs/DECISIONS.md`, `ROADMAP.md`, `src/stinger_sparse_reader.py`, `tests/test_sparse_reader.py`. ANALYSIS_HOST `LOCAL_ARTIFACT_DIR/analysis/stg03-06-usa/`에 `zip_inventory.json`, `zip_local_headers.json`, 두 입력 sparse JSON, `enc_apk_comparison.json`, `apk_manifest_metadata.json`, `package_components.json`, `userdata_file_inventory_v2.json` 및 아래 분석용 사본을 생성했다. 대용량 바이너리는 Git 제외이며 원본과 분리했다. ENC 상세 JSON에 32/64/128-byte 접두부·128-byte 접미부·정렬 및 해시가 있다. `userdata_file_inventory_v2.json`은 symlink를 따라가지 않은 경로·inode·형식·크기 인벤토리다.

## 5. 실행한 명령 및 도구
ANALYSIS_HOST SSH, `df`, `uptime`, `free`, `sha256sum`, `file`, `blkid -p`, `dumpe2fs -h`, `debugfs`의 읽기 전용 `ls`, `cat`, 분석 사본 대상 `dump`, `readelf -h/-d`, `nice -n 15`, Python 3.14 표준 `zipfile`, `gzip`, 자체 구조 검사·변환 및 인벤토리 스크립트. 관리자 권한·시스템 설치·마운트는 사용하지 않았다. ext4 도구 `debugfs`/`dumpe2fs` 1.47.3; 자체 변환기 SHA-256 `86161c87eca6f880e9409405ed49ecefbd3f53daf7c11ea8`, 합성 데이터 테스트 포함. 주요 분석·전송 SSH 명령 종료 0. `snapshot.raw`에 대한 `dumpe2fs`는 superblock magic 오류를 표시했으며 진단을 계속하기 위해 셸에서 오류를 허용했으므로 그 복합 명령 전체의 0을 개별 probe 성공으로 간주하지 않는다. `blkid`의 미식별 probe도 별도 종료 수치 미기록. 외부 시스템 출력의 정상/오류를 위와 같이 구분한다. ZIP·APK 메타데이터 CRC는 검증된 인증이 아니다.

## 6. 테스트 결과
`python3 -m unittest discover -s tests -v`: 21건 성공, 그중 새 변환기 2건은 RAW/FILL/DONT_CARE/CRC chunk 및 기존 출력 충돌·잘림·잘못된 형식을 검사한다. CRC chunk 값은 변환기에서 **검증하지 않는다**. 상위 두 실제 sparse 파일에는 CRC chunk가 없고 헤더 checksum은 0이므로 CRC 무결성을 증명하지 않는다. gzip은 Python 정상 종료로 스트림 CRC를 검사했다. 형식 검사는 변환 결과 의미나 제조사 서명 검증을 보장하지 않는다.

## 7. 확인된 사실
### 06A ZIP 및 gen5fw
`update_package.zip` 254,145,495 bytes, SHA-256 `b8779515ab2d9c978b2ced56054f8ac0f24f0b101ed255bd95e42060edb48180`은 manifest 및 분석 전후 일치. 중앙 디렉터리 2개, 합계 비압축 254,145,117 bytes, 경로 중복·절대/상위 경로·symlink/특수 파일 미발견. ZIP64 종료 레코드 및 ZIP64 추가 필드 미관찰. 두 엔트리 모두 method 0(store), flags `0x0009`(암호화 및 data descriptor), 로컬 헤더·중앙 항목의 이름·플래그·방식 일치:

| 내부 항목 | 압축 크기 | 비압축 크기 | 중앙 CRC32 |
|---|---:|---:|---|
| `update.zip` | 254,143,926 | 254,143,914 | `44105135` |
| `otacerts.zip` | 1,215 | 1,203 | `316c2190` |

두 항목의 암호화 플래그로 추출하지 못했다. 내부 엔트리·META-INF·서명·스크립트·`encrypt_*`·boot/recovery/system 유무는 UNKNOWN. `otacerts.zip`이라는 이름은 인증서 존재나 제조사 서명 검증 성공을 증명하지 않는다. 중앙 CRC는 암호화 항목을 읽어 재계산하지 않았다.

gen5fw 고정 커밋 `8bf94ff5c0595c609b0aa65e2e1430a2fb5f3b27`: README는 `update_package.zip` 안에 `update.zip`·`otacerts.zip`을 설명하고, 실제 외부 ZIP 이름은 일치한다. 코드 복호화 입력은 6개 `encrypt_lk.rom`, `encrypt_boot.img`, `encrypt_system.img`, `encrypt_recovery.img`, `encrypt_splash.img`, `encrypt_partition.dat`; 12-byte 헤더와 `암호문 크기 = 평문 크기 + 16-byte 패딩 + 12`를 검사한다. 내부 파일을 열지 못해 입력 존재·헤더·크기 검증은 UNKNOWN. gen5fw는 출력 경로에 복호화 파일을 쓰며 암호화/재패키징 관련 코드도 있으나 실행하지 않았다. 판정 **PARTIALLY_COMPATIBLE**: 외부 컨테이너 및 두 이름은 일치, 실제 복호화 입력 호환성은 미검증이다. 과거 공개 연구의 캐나다 차량/중동 펌웨어와 미국 SW `CK19.USA.SOP.V140.250506.STD_H`의 동일성은 없다거나 있다고 단정할 수 없다.

### 06B sparse 및 파일시스템
| 입력 | bytes / SHA-256 | header | chunks | 논리 크기 |
|---|---|---|---|---:|
| `qb_data.sparse.img` | 29,380,780 / `a73519fe102fffb37dff6cf83ef75f228197f3bbd8f1b4e7470e6bbedcffa80c` | magic `ed26ff3a`, v1.0, 28/12-byte header, block 4096, 16,384 blocks | RAW 11, DONT_CARE 1; FILL/CRC 0 | 67,108,864 |
| `snapshot.sparse.img` | 52,936,788 / `78bc69d82aab012ed23777881e7787cdc58bce51d4430ba6970cc1092866387b` | 동일 magic/v/header/block, 49,152 blocks | RAW 2, FILL 2; DONT_CARE/CRC 0 | 201,326,592 |

헤더·chunk 크기·총 블록·입력 경계/잔여 바이트 검증 오류 0. 입력 두 파일은 manifest 및 변환 전후 SHA-256 일치. `qb_data.raw` 해시 `2e1f8da3ba69e18b5a28ca3cce25bdb8380f87b89b038eeb59e1b15853baa0af`, EXT4: superblock magic `0xef53`, 4,096-byte block, 16,384 blocks, clean, journal feature 존재. `snapshot.raw` 해시 `1ac536509eb9433b80987ee01d807b63ab4ab03add724979da505e4fe8ccf3da`, `file`은 data, `blkid` 미식별, EXT4 superblock probe 실패, MBR signature 미관찰; 다른 형식/용도는 UNKNOWN. 두 이미지에 대해 호스트 마운트하지 않았다.

`qb_data.raw` 최상위에는 `cache.sparse.img.gz` 6,326 bytes, SHA-256 `1fbe3458d0656c626288a3e043f01f31d7fe72295bb656770758e843a71d3f00`, `userdata.sparse.img.gz` 24,070,817 bytes, SHA-256 `9b245e4e727e393d09da9a611724eed67a59337f47f532845546b438a184df6d`, `lost+found`가 있다. 두 gzip의 압축 해제 크기는 6,086,708 / 67,634,188 bytes이고 각각 별도 sparse·raw로 변환했다. `cache.nested.raw` 117,440,512 bytes, SHA-256 `439a6e2a75092510771c03363a1bb7a94b2028cb19a8e9e545c85499ae995ba3`, EXT4 최상위는 `lost+found`만 표시. `userdata.nested.raw` 469,762,048 bytes, SHA-256 `d517155089e5877f69ed608356e0c4c9aaab0c30054926fadad987f6fac0d210`, EXT4의 `data`, `system`, `misc`, `app`, `property` 등 Android 데이터 형태 디렉터리 확인. 중첩 sparse 입력 SHA-256 각각 `9e48cd17b60b70233dff28afa229af557619fc882cae14757e2f55545661ef34`, `6c8d02470552846e78f1d4aeb6d0fa690465ef44579d82cf689cdd053742a603`. 변환기는 실제 중첩 chunk의 범위/구조도 검증했으나 별도 chunk 요약은 작성하지 않았다.

### 06C ENC·APK
지역마다 G40/G45 ENC 4개는 고유 2종. 8개 모두 앞 32 bytes `31ebc4a5e3a721f9bbef2ac428c29dd664d936b43bbb7be15165bed1ac4c124a` 공통, 크기는 모두 16-byte 정렬. JNI 미국·국내는 모두 485,024 bytes, 첫 128 bytes 동일하나 전체 SHA-256과 마지막 128 bytes는 다름. Navi는 미국 48,849,232 bytes, 국내 48,783,584 bytes로 첫 32 bytes 이후 64/128 bytes 및 끝 128 bytes와 전체 해시가 다름. 미국·국내 업데이트 목록에 각각 ENC 네 개가 별도 기재되고 국내 목록에는 LGK도 별도 기재된다. 헤더 공통성은 알고리즘·키·IV나 LGK와의 처리 관계를 증명하지 않는다. 상세 접두부·접미부는 서버 JSON 참조. 각 입력은 manifest와 일치했고 분석 전후 해시 동일.

`HKMC_Navi.apk`는 13-byte ASCII, ZIP이 아니므로 APK 아님. `HKMC_Navi_GEN5_MOBIS_ExSL.apk` 939,572 bytes, SHA-256 `0b99fc50219e7b1a97c972bd03f37ccc4d58a2f3e2a2adb9521c7967589a8a4f`, ZIP 69 엔트리, AndroidManifest.xml·`classes.dex`·ARM 네이티브 라이브러리 2개 및 `META-INF/MANIFEST.MF`, `CERT.SF`, `CERT.RSA` 존재. 제한형 AXML 파서로 package `com.mnsoft.navi`, versionCode `1`, versionName `1505201417` 추출; 별도 Android 공식 도구를 통한 교차 검증은 미수행. 서명 메타데이터 존재는 서명 유효성·제조사 인증이 아니다.

APK 내 `lib/armeabi-v7a/libUSBEncdecjni.so` 72,816 bytes, SHA-256 `2e2af9baa9c6f373b40adec0e4923dde0ed8f1d316bdd73dc6ad23499c6de659`; ELF32 ARM EABI5 DYN, NEEDED `liblog.so`, `libssl.so`, `libcrypto.so`, `libstdc++.so`, `libm.so`, `libc.so`, `libdl.so`. `libgnustl_shared.so` 710,320 bytes, SHA-256 `fa0666a16a06e45ca9aef2d53312a56ba2c6f868154ae624a156a3a1adfac899`; ELF32 ARM EABI5 DYN, NEEDED `libm.so`, `libc.so`, `libdl.so`. `encrypt`·`AES` 문자열은 전자 라이브러리에 각각 2·27회 나타나나 이 사실만으로 기능·ENC/LGK 처리 코드라고 확정할 수 없다. DEX에 `libExSLNavi`, `libExSLAndroidJNI` 문자열 각각 3회; 실제 로딩·복호화 경로는 미검증.

### 06D 구성요소
`userdata.nested.raw:/system/packages.xml` 59,021 bytes, SHA-256 `0b11eb46208d44dca56a5d9200cadd3724371f6bedfc9bc97c20c1b601ec0ba9`의 선택 메타데이터: `com.hkmc.system.app.swupdate` codePath `/system/app/HKMC_SwUpdate.apk`, version `1`; `com.hkmc.system.app.engineering` codePath `/system/app/HKMC_EngineerMode.apk`, version `1`. 각각 대응 `/data/` 패키지 디렉터리도 존재한다. **등록 기록과 디렉터리 흔적일 뿐 두 APK 본체·실행 가능한 처리 코드의 확보는 아니다.** userdata 인벤토리는 291개 디렉터리·1,539개 항목, 오류 0, symlink 미추적; 대상 APK, `ImageFileCopy`, `upgrade_parser`, `adb_hide`, `amossu`, `adbd`, `init.rc`, `default.prop`, `build.prop`의 독립 파일은 이 이미지에서 확인되지 않았다. 암호화 ZIP 내부 및 다른 시스템 파티션은 조사하지 못했다. `/misc/adb` 빈 디렉터리만으로 ADB 활성화·인증 또는 Root를 판단하지 않는다. 실제 Android system 및 Recovery 이미지 확보는 UNKNOWN.

## 8. 추론 및 가설
미국형은 gen5fw가 기술한 외부 ZIP 이름·중첩 이름과 구조적으로 일부 접점이 있고 userdata에 업데이트·Engineering 패키지 등록 흔적이 있다. 이는 국내 LGK의 동일 처리 방식이나 실차에 동일 구성요소가 있다는 증거가 아니다. 다음 연구 후보는 서명과 암호화에 관한 합법적 자료·안전한 접근 가능성을 먼저 검토하고, 해당 APK 및 LGK 처리 관계를 별도 승인 범위에서 평가하는 것이다.

## 9. 미검증 사항
ZIP 암호화 내용·서명 검증, 실제 업데이트·Engineering APK, system·boot·Recovery 이미지, snapshot 용도, AXML 파서의 외부 도구 교차 검증, ENC 암호·키·IV 및 LGK 로더 관계, 현재 국내 AVN의 상태. 분석 결과에 문자열 또는 등록 경로가 있다는 것은 기능 동작을 증명하지 않는다.

## 10. 위험 및 제약
ANALYSIS_HOST 작업 전 가용 약 345 GiB, 이후 369,626,087,424 bytes(약 344.24 GiB), 100 GiB 여유 기준 충족. 시작과 종료의 load average 0.00 근처, available RAM 약 3.6 GiB. 작업 중 연속 부하 측정은 하지 않아 영향 없음을 단정하지 않는다. 대용량 작업은 순차, `nice` 사용. 기존 AI 서비스·시스템 패키지 변경 없음, 별도 서비스 기능 테스트 미실시. 독립 압축 자료는 비신뢰 입력이며 신규 출력만 사용했다.

## 11. 완료 조건 충족 여부
06A~D에서 가능한 독립 분석과 산출물을 작성했다. ZIP 두 엔트리는 암호화로 추출 불가, system·Recovery·업데이트 APK 본체와 제조사 서명은 미확보·미검증이므로 해당 세부 목표를 완료로 표시하지 않는다. 원본 ZIP·sparse·APK·ENC의 관찰된 전후 해시는 일치한다. 작업은 사용자와 ChatGPT 리뷰 및 승인 대기; 다음 단계는 미승인이다.

## 12. 다음 작업 제안
암호화 ZIP의 합법적인 정상 접근 가능성, 서명 검증 도구와 격리·자원 한도를 정한 뒤 추가 분석 여부를 리뷰한다. gen5fw 복호화·추출은 이 단계에서 승인되지 않았다. 국내형 LGK와의 관계는 독립 근거 확보 후 검토하며 실차 적용하지 않는다.
