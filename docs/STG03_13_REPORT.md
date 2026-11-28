# STG03-13 L0 오프라인 정적 분석

> 현재 상태: APPROVED / COMPLETED_WITH_LIMITATIONS. 작성 당시 판단과 제안은 이력이다. 서명 성공 및 OTP 키 저장 등 정정은 [후속 보고서](STG03_13_FOLLOWUP_REPORT.md)를, 최신 상태는 [로드맵](../ROADMAP.md)을 따른다.

## 1. 작업 ID
STG03-13, 2026-11-28. 사용자가 PC 측 L0 오프라인 정적 분석에 한해 PAUSED를 해제했다. 실차 접근·ADB·Root·설정 변경은 계속 NO_GO다. 신규 작업 ID를 만들지 않고 기존 체계의 13번으로 기록한다. Milestone 1 미달성.

## 2. 작업 목적
보존된 29 GB SD RAW 이미지와 기존 확보 자료만으로 국내형(CKCS.S5ALC.KR / `CK_20MY.KOR.SOP.061.250114.STD_H`)의 Root 가능성을 판정하고, 미탐색 표면(`.npkg`, `.enc`, `.sign`, `SIGNATURE.mpd`)을 정적 분석한다. 쓰기·실행·복호화 시도는 하지 않는다.

## 3. 수행한 작업
읽기 전용 FAT32 리더를 새로 작성하고 파티션 오프셋 4,194,304에서 전체 442개 파일을 열거·해시했다. PRNM(`.npkg`) 8종, `.enc` 4종, `.sign` 4종, `SIGNATURE.mpd`, `EU_SIGNATURE.mpdz`, 인증서 정보 파일을 파싱했다. `libUSBEncdecjni.so`에 내장된 RSA 공개키를 추출해 `.sign`을 PKCS#1 v1.5로 직접 검증했다. 삭제 파일 복구와 압축 프레임 탐색을 시도했다.

## 4. 변경 파일
신규: `src/stinger_fat32_reader.py`, `analysis/stg03-13/*.py` 25종과 파생 JSON·PEM 산출물. 문서: 이 보고서, `docs/DECISIONS.md`, `ROADMAP.md`, `docs/tasks/STG03.md`. 펌웨어·RAW·기존 사용자 자료는 변경·삭제하지 않았다. Git 커밋·푸시는 하지 않았다.

## 5. 실행한 명령
`python3 analysis/stg03-13/{prnm_plaintext,prnm_tags,extract_pubkeys,verify_sign,em_decode,em_decode_eu,sign_coverage,image_hash_scan,signature_mpd,sig_decode_full,parse_certs,key_material_scan,const_identify,enc_prefix2,enc_header,enc_header_fields,enc_header_model,ecb_test,prnm_magic_scan,prnm_records,prnm_records_interpret,npkg_compare,prnm_header_diff}.py`, `strings`, `shasum -a 256`, `cmp`. 모든 실행은 읽기 전용이며 원본 이미지에 쓰지 않았다.

## 6. 테스트 결과
442개 파일 전체 SHA-256 인덱스 생성 성공(합계 12,631,547,361 bytes). `.enc` 평문 후보와 이미지 내 어떤 파일도 일치하지 않음(matches 0). RSA 검증은 3개 키 × 4개 파일 조합에서 예외 없이 완료. ECB 중복 블록 검사 554,598 블록 중 중복 0. 파생 산출물은 `analysis/stg03-13/`에 보존했다.

## 7. 확인된 사실

**7.1 SD에서 시스템 업데이트 구성 요소 미식별.** FAT32 루트에는 `UPGRADE.LGK`(1,741,294,433 B), `.ver` 매니페스트, `swversion`, `DATA/NATION/KOR/*`, `BIN/G40|G45`만 있다. `system`·`boot`·`recovery`·`micom` 항목은 `.ver` 357개 항목 어디에도 없다. 다만 `UPGRADE.LGK`의 내부 형식이 미확정이므로 "콘텐츠 전용"으로 단정하지 않는다. 자세한 후속 검증은 [후속 보고서](STG03_13_FOLLOWUP_REPORT.md) 참조.

**7.2 `.enc`는 고정 32바이트 공통 선두 + 이후 본문이다.** 4개 KR `.enc`와 2개 EU `.enc`의 0~31바이트가 동일하다(`31ebc4a5…c29dd6 64d936b4…4c124a`). 이 32바이트는 본문 어디에도 재등장하지 않는다. G40/G45 사본은 바이트 동일하다. 32바이트를 IV로 볼 수 있으나 포맷 근거가 없어 **"IV가 아니다"는 가설**이다. ECB 중복 블록 0은 확인됐다. 미국 JNI의 AES-CBC 관련 심볼이 있으나 국내 ENC와의 직접 연결은 미검증이다.

**7.3 `.sign`은 RSA-2048/SHA-256 DigestInfo 구조를 담고 있다.** 내장 공개키 3개(RSA-2048, e=65537) 중 `9b20d65d…` 키로 KR 4건·EU 4건에서 PKCS#1 v1.5 EM(0xFF 202바이트)과 SHA-256 DigestInfo가 복원된다. 그러나 **복원된 digest는 KR/EU `.enc` 및 미국 평문 `.so`의 해시와 일치하지 않는다**. 따라서 "서명 검증 성공"이 아니라 "서명 대상 미확정"으로 정정한다. AVN 검증 정책은 미확인이다. 자세한 수치는 [후속 보고서](STG03_13_FOLLOWUP_REPORT.md) 참조.

**7.4 해외 라이브러리에 OTP 관련 문자열·심볼이 있다.** 해외 US APK 유래 `libUSBEncdecjni.so`(SHA-256 `2e2af9ba…`)에 `/dev/tcc-otp`(파일 오프셋 0xCDA8), `/dev/cipher`(0xC7DC), `read_aes_key`(0x2C37), `tcc_otp_read/write`, `read_public_key_otp` 등이 있다. 리터럴 포인터는 0건이고 기존 overall disasm은 디코딩 오류가 많다. 신뢰할 수 있는 Thumb 구간에서 `checktccAES128` JNI → `_fsDecryptAes` → `fs_decrypt_aes` 연결과 `open`/`read` 호출은 확인됐으나 **OTP 함수 호출과 키 저장 관계는 미검증**이다. 따라서 "OTP에 AES 키가 있다"도 "SD에 키가 절대 없다"도 확정하지 않는다.

**7.5 PRNM `.npkg` 구조를 확정했다.** 매직 `PRNM`, u32 1000, u32 3, 평문 타임스탬프, 16바이트 불변 헤더, `RINM0001` 태그 순이다. 본문은 24바이트 stride 레코드 테이블로 시작하며 레코드는 `[8바이트 해시값][u32 0x6163][u32 0][u32 1][u32 0]` 형태이고 테이블은 최대 약 212 KB에서 끝난다(예: hyundai 5,331개, ironman 5,814개). 0x6163 이후 12바이트가 모든 레코드에서 상수이므로 레코드는 해시 인덱스이며 경로·파일명을 담지 않는다. zlib·raw deflate·gzip·bzip2·LZMA·xz·zstd·LZ4 프레임은 검출되지 않았다.

**7.6 KR과 EU `.npkg`는 내용이 실제로 다르다.** 8종 전부 바이트 불일치이며 EU가 263,052~334,977 B 작다. 헤더 평문 타임스탬프는 KR `2025/07/02`, EU `2026/04/22`로 EU가 더 최신이다. `oem_variant_resource.npkg`만 예외로, KR 474,444 B / EU 476,876 B로 컨테이너 크기는 다르지만 Base64 페이로드를 디코드한 결과는 바이트 동일하며 두 지역 모두 `CK19`(Stinger)를 포함한 22개 차종을 나열한다.

**7.7 `SIGNATURE.mpd`와 `EU_SIGNATURE.mpdz`는 형식이 다르다.** KR 파일은 UTF-16LE 텍스트 테이블(`FORMAT_VERSION_1.0.0`, `250918`, `ADMIN`/`AROUND`/`POIFRAME` 등 20개 인덱스명)이고 EU 파일은 `HAFZ` 컨테이너에 zlib 압축 UTF-16LE(`FORMAT_VERSION_20.0.5`, `260511`)를 담았다. 기존 기록의 "KR 12,209 vs EU 1,336, 약 9배"는 동일 형식 두 파일의 비교가 아니므로 불일치가 아니라 형식·압축 차이다.

**7.8 매니페스트도 콘텐츠 전용이다.** 실제 파일명은 `Stinger_2019_2020_Standard_Gen5_UVO.ver`(38,060 B, 358행)이다. `system`/`boot`/`recovery`/`micom`/`kernel`/`rootfs` 항목은 없고 `android` 5건은 `drv_android_opensles.bin`, `libExSLAndroidJNI.enc/.sign` 2쌍, `DroidNaskh` 폰트다. 최대 파일은 `upgrade.lgk`(1.74 GB), `VIT_KOR_LE_3D.hafp`(923 MB), `VIT_KOR_3D_EGS_M.hafmma`(761 MB)로 지도·스킨·음성이다. 루트의 `HKMC_Navi_LCN.apk`는 **크기 0**이며 매니페스트도 0 바이트로 기록한다.

**7.9 macOS 아티팩트가 있다.** FAT 루트에 `.fseventsd`와 `.Spotlight-V100`이 존재한다. 이는 보존 이미지가 작성 시점에 macOS에 마운트됐음을 뜻하며, 순정 SD가 완전히 미변형이라고 단정할 수 없다. 다만 쓰기 여부·변경 범위는 이 정적 분석만으로 확인되지 않는다.

**7.10 LGK는 고엔트로피 블롭이다.** 1 MiB 창 5개(0, 1/4, 1/2, 3/4, 끝)의 엔트로피가 모두 7.9998 bit/byte이고 0 바이트 수는 4,047~4,208(기대값 4,096)이다. 같은 카드의 지도 아카이브 `VIT_KOR_LE_3D.hafp`는 4.7099, 0 바이트 373,623으로 뚜렷이 다르다. **실제 형식은 미확정**이며 암호화 블롭으로 단정하지 않는다.

## 8. 추론 및 가설
`.enc` 32바이트 선두는 포맷 상수일 가능성이 있으나 IV 여부는 미검증 가설이다. 미국 JNI 라이브러리에서 `AES_cbc_encrypt`, `cipher_set_key`, `cipher_set_vector` 심볼과 JNI→`fs_decrypt_aes` 호출 경로는 확인됐으나 국내 ENC 형식과의 직접 연결은 없다. PRNM 테이블의 8바이트 필드는 다이제스트로 추정하나 원문 대응은 미검증이다.

## 9. 미검증 사항
서명 대상 파일의 정체, `.enc`/`upgrade.lgk`의 실제 형식과 키 유도·IV·패딩, OTP 호출 및 키 저장 관계, PRNM 레코드 의미, `.mpd` 인증 연결은 UNKNOWN이다.

## 10. 위험 및 제약
복호화·키 탐색·펌웨어 생성·재패키징·설치·실차 접근은 수행하지 않았다. OTP 호출과 키 저장이 확인되지 않았으므로 보존 자료만으로 복호화 가능성을 단정하지 않는다. 무작위 키 탐색은 금지 사항이다. sudo·전역 패키지·서비스·방화벽 변경 없음. Git 커밋·푸시 없음.

## 11. 완료 조건
L0 후속 검증을 수행했고 과장된 결론을 정정했다. 판정: **현재 자료로 Root 적용성 입증 불가**. 국내 Root 적용성 UNVERIFIED/BLOCKED, M1 미달성, 실차 NO_GO 유지. 최종 완료는 리뷰 대기다.

## 12. 다음 작업 제안
[후속 보고서](STG03_13_FOLLOWUP_REPORT.md)의 우선순위에 따라 ① OTP 호출 그래프, ② SIGN 대상 식별, ③ ENC 처리 코드 연결, ④ 인벤토리·재현성 보완, ⑤ MPD 인증 체계 순으로 진행한다. PRNM 서브아카이브·KR/EU 지도 상세·macOS 타임스탬프는 직접 연관 발견까지 보류한다. `UPGRADE.LGK`는 형식 미확정으로 기록하되 영구 제외하지 않는다.

## 부록: 재현 경로
도구는 `analysis/stg03-13/`에 있고 모두 `python3 <script>`로 실행한다. 원본은 `firmware/original/stinger_sd_original.img`(파티션 오프셋 4,194,304), 참조는 `firmware/reference/stg03-11-tucson-eu/Tucson_TLe_FL_EU/`다. 공개키는 `analysis/stg03-13/embedded_pubkeys.pem`, 파일 해시 인덱스는 `image_sha256_index.json`이다.

