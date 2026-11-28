# STG03-11A~D 유럽형 Tucson 확보 및 정적 분석 — 결과 리뷰 대기

## 1. 작업 ID
STG03-11A~D, 2026-11-28. STG03-01~10 완료 승인, 11 착수 승인. STG04 미착수, Milestone 1 미달성.

## 2. 목적
ANALYSIS_HOST을 기본 펌웨어 저장소·정적 분석 서버로 사용하면서 공식 유럽형 Tucson TLe FL Gen5 V140 한 종을 확보하고 미국·국내 자료 및 기존 Tucson V126 연구와 비교한다.

## 3. 수행한 작업
Mac과 ANALYSIS_HOST의 기존 마운트·SMB·NFS·SSHFS·저장 공간을 읽기 전용으로 확인했다. Navigation Updater의 지역을 Europe, 브랜드를 Hyundai로 설정하고 Tucson TLe FL과 Standard-class Gen5 Navigation을 선택해 현재 다운로드 전 공간 화면을 확인했다. 이 초기 점검 단계에서는 디스크·원본 SD 선택, 다운로드 및 삭제 기능을 사용하지 않았다. 이후 사용자 직접 공간 확보 후 다운로드와 전송·분석을 수행했다. ANALYSIS_HOST의 미국형 보관본과 Mac 사본을 이전 manifest로 재검증했다. 사용자가 명시한 서버 중심 운영 정책을 `AGENTS.md` 및 프로젝트 기록에 반영했다.

## 4. 변경 파일
`AGENTS.md`, 이 보고서, `docs/UPSTREAM_COMPATIBILITY.md`, `docs/tasks/STG03.md`, `docs/DECISIONS.md`, `ROADMAP.md`. 기존 펌웨어·RAW·사용자 자료 변경 및 삭제는 없다.

## 5. 명령과 도구
`df -k`, `du -sh`, `mount`, `command -v`, `systemctl show`, `ss -ltn`, SSH, Python의 SHA-256·경로 목록 검증. Navigation Updater GUI의 현재 표시값 확인. ANALYSIS_HOST 검증은 `nice -n 15`로 순차 실행했다. ANALYSIS_HOST manifest 기준 전수 검증 종료 0. 개별 검증 결과는 아래에 기록한다.

## 6. 테스트·무결성
ANALYSIS_HOST 미국형 `reference/usa-stinger-2019-21-ck19-usa-sop-v140-250506-std-h/`를 이전 manifest SHA-256 `09892e457716e8d6bd59e692ac28c61bf3484ddf43631036d4f1dc4660f7188f` 기준 전수 검증: 파일 2,206개, 디렉터리 68개, 파일 합계 24,768,167,815 bytes. 누락·추가·형식/크기/SHA-256 불일치 모두 0, 37.5초. Mac `<local-updater-directory>/2019_21_Stinger_USA/`도 동일 manifest로 전수 검증해 파일 2,206개, 디렉터리 68개, 24,768,167,815 bytes 및 누락·추가·형식/크기/SHA-256 불일치 0을 확인했다(78.7초). 검증 시점 이후의 변경 여부는 해당 검증만으로 보장하지 않는다.

## 7. 다운로드 시작 전 확인된 사실

아래 값과 상태는 사용자 직접 공간 확보 이전 시점의 기록이다. 최종 결과는 후속 절에 기록한다.
- Navigation Updater 261.119.0.217: Europe, Hyundai, `Tucson (TLe FL)`, `Standard-class Gen5 Navigation`, 배포 2026.11. GUI SW는 `TLFL.EUR.SOP.V140.2510...`로 잘려 전체는 직접 확인되지 않았다. [공식 목록](https://update.hyundai.com/EU/EN/updateNoticeView/software-version)의 `TLFL.EUR.SOP.V140.251023.STD_M`, `TLCS.S5AMN.EU`는 별도 공식 참고값이며 다운로드 결과의 독립 검증값이 아니다. 기존 연구 V126과 다른 버전이다.
- Updater 화면: 필요 공간 **49 GB**, 데이터 **25 GB**, 추가 임시·추출 공간 필요, 임시 경로 `<local-updater-directory>`, 해당 경로의 GUI 가용 **40.76 GB**. 최종 대상 선택지는 `Hard disk [245.11 GB]`로 표시되며 구체적인 최종 폴더는 아직 UNKNOWN이다. 최종 OK는 누르지 않았다.
- Mac `df` 가용 약 40.7 GB(약 38 GiB). 49 GB + 10 GiB = 약 **59.74 GB** 기준에서 적어도 약 **19.0 GB** 부족하다. 추가 임시·압축 해제·분석 공간은 아직 반영하지 않았고 공간은 변동한다.
- ANALYSIS_HOST 연구 파일시스템은 약 343 GiB 가용으로 100 GiB 최소 여유 기준을 충족한다. Mac에 기존 SMB/NFS/SSHFS/WebDAV 네트워크 마운트가 없고 `sshfs` 및 MacFUSE 설치 경로를 찾지 못했다. ANALYSIS_HOST `smb.service`는 not-found, `nfs-server.service` 및 `rpcbind.service`는 설치돼 있으나 inactive·disabled이며 139/445/2049 포트 리스너가 없다. 설정 파일에 기본 Samba 섹션이 있는 것만으로 활성 연구 공유가 존재한다는 뜻이 아니다. 기존 SSH 접근은 가능하나 SSH 자체는 Updater에서 사용할 수 있는 마운트가 아니다. 기존 환경만으로 ANALYSIS_HOST에 직접 저장하는 경로는 확인되지 않았다. 새 서비스 설치·시작, 방화벽 변경 및 sudo는 수행하지 않았다.
- 정리 후보: Mac의 `<local-updater-directory>/2019_21_Stinger_USA/`는 `du -sh` 약 **23 GiB**, 이전 manifest의 논리 합계 24,768,167,815 bytes. 같은 미국형 자료의 ANALYSIS_HOST 보존본이 위 전수 검증을 통과했다. 실제 APFS 가용 공간 증가량은 삭제 승인 및 삭제 후 재측정 전 UNKNOWN이다. 이 디렉터리는 현재 Updater 임시 경로 하위의 기존 자료이므로 새 작업의 임시 경로로 상위 디렉터리를 그대로 사용하면 보호 조건을 충족한다고 가정할 수 없다. 새 작업 전 기존 자료와 분리된 신규 경로를 별도 설정해야 한다.
- ANALYSIS_HOST의 `llama-server`, `ANALYSIS_HOST-llm-gate`, `ANALYSIS_HOST-llm-client`, `ANALYSIS_HOST-ai-studio`, `caddy`는 확인 시 active. 서비스 응답 자체는 별도 시험하지 않았다.

## 8. 추론 및 가설
ANALYSIS_HOST 사본과 Mac 사본의 동일 manifest 전수 검증이 모두 성공했으므로 Mac의 미국형 다운로드 사본은 삭제 승인 시 공간 확보 후보가 된다. 파일 논리 크기만큼 실제 APFS 가용 공간이 늘어날지는 스냅샷·복제·동시 사용에 따라 달라 확정할 수 없다. 유럽 V140의 system/Recovery 및 APK 내부 구성은 기존 Tucson V126 또는 미국 V140과 같다고 추론할 수 없다.

## 9. 미검증 사항
ANALYSIS_HOST의 Updater 직접 네트워크 저장 가능성, 유럽 ZIP 내부 구조 및 복호화, system/Recovery·업데이트/Engineering 앱 본체, 국내 LGK 처리 관계는 UNKNOWN이다. 원본 SD는 과거 사용자 분리 확인 및 이번 외부 물리 디스크 미표시가 있으나 물리적 분리의 독립적 직접 확인은 하지 않았다.

## 10. 위험 및 제약
다운로드 전 Mac의 49 GB 요구량과 10 GiB 운영 여유를 확인했다. 추가 임시 공간의 실제 순간 최대치는 연속 측정하지 않았다. 원본 SD 접근·포맷·새 도구 설치 및 ANALYSIS_HOST AI 서비스 변경은 하지 않았다. 임시 파일 삭제 기능은 사용하지 않았다.

## 11. 완료 조건
최초 공간 부족은 사용자 직접 정리로 해소됐고 유럽형 다운로드·Mac 인벤토리·ANALYSIS_HOST 전송 및 전수 무결성 검증과 가능한 정적 분석을 수행했다. 암호화 ZIP 내부, system/Recovery 및 업데이트·Engineering 앱 본체는 미확보 상태다. 작업 수행 결과는 사용자·ChatGPT 리뷰 대기이며 STG04는 미착수다.

## 12. 다음 작업 제안
유럽형 암호화 컨테이너의 내부 자료를 접근할 정당한 근거 또는 공개된 동일 버전 system/Recovery·앱 본체를 우선 조사한다. 근거 없는 암호 추측은 하지 않고 추가 펌웨어 및 후속 단계는 결과 리뷰 범위에 따른다.


### 사용자 직접 공간 확보 및 Tucson 다운로드 시작

사용자가 Mac 미국형 사본을 직접 삭제했다고 알렸다. 해당 경로와 기존 `LOCAL_BACKUP_DIR`는 존재하지 않으며 ANALYSIS_HOST 미국형 사본은 보존돼 있다. Mac `df` 가용 66,056,314,880 bytes (약 61.52 GiB); RAW 31,104,958,464 bytes·읽기 전용 권한, `diskutil list external physical`에 외부 물리 디스크는 표시되지 않았다. 이는 물리 분리의 절대 증명이 아니며 SD 내용에 접근하지 않았다.

새 빈 `firmware/reference/stg03-11-tucson-eu/`를 만들고 Updater GUI에서 임시 경로로 지정했다. 화면 가용 66.05 GB, 필요 49 GB, 데이터 25 GB; 별도 10 GiB를 포함한 최소 59.74 GB 기준을 충족하며 추가 일시 공간은 미상이다. 하드디스크를 선택해 2026-11-28 약 09:11 KST 다운로드를 시작했다. 다운로드 화면은 `TLFL.EUR.SOP.V140.251023.STD_M` 전체 버전을 표시했다. 실제 생성 경로는 `firmware/reference/stg03-11-tucson-eu/Tucson_TLe_FL_EU/`; 완료·최종 상태는 다운로드 종료 후 검증한다. 기존 연구 자료를 포함한 상위 디렉터리는 Updater 임시 경로로 사용하지 않았다.

### 다운로드 완료 및 정적 분석 진행

사용자 직접 공간 확보 후 Updater가 유럽 Tucson TLe FL Standard-class Gen5 다운로드 완료를 표시했다. Updater 전체 SW 및 `.ver` 헤더는 `TLFL.EUR.SOP.V140.251023.STD_M`; 2022년 기존 Tucson `TLFL.EUR.SOP.V126.220421.STD_M`과 버전이 다르다. 실제 Mac 결과는 `firmware/reference/stg03-11-tucson-eu/Tucson_TLe_FL_EU/`, 완료 화면은 그 부모를 표시했다. 실제 파일별 인벤토리 `manifest/eu_tucson_tle_fl_v140_inventory.json`, SHA-256 `b73001b95307935af04ca6b0ad7ebfd91e02ca9fa5e5076e71bed8cf45e15098`: 정규 파일 1,452개, 디렉터리 174개, 총 25,196,986,345 bytes, 해시 중 변경·오류 0. `.ver`의 목록 1,451개 경로·크기는 실제 인벤토리와 일치했다. 목록 자체는 별도 파일이어서 총 개수가 하나 많다. 제공된 숫자 CRC32는 전체 파일에 대해 검사하지 않았다. Mac 원본은 보존한다.

`DATA/NATION/EUR/MapDataVersion.bin`은 `EUR.19.45.60.021.321` 표기이며, 공식 목록의 지도 `EUR.19.45.60.021.321.5`는 별도 출처값이다. G45 Navigation 버전 `STD5M.XXX.HMC.260612.eeab6a7`. 유럽 독립 `HKMC_Navi.apk`는 0 bytes이며 APK 본체가 아니다. 독립 파일 목록에 `upgrade.lgk`, `encrypt_*`, `boot.img`, `recovery.img`, `system.img`, `system.ext4`, `partition.dat`, `lk.rom`, `HKMC_SwUpdate`, `HKMC_EngineerMode`, `ImageFileCopy`, `adbd`, `build.prop`, `init.rc`는 발견되지 않았다. 컨테이너 내부 부재를 뜻하지 않는다.

`DAUDIOPLUS_M/eur/tlfl/update/system/update_package.zip`은 220,392,886 bytes, SHA-256 `d03a53059264ff849b49d9383bd053b8a80304e5eaeacdcf46d1acb418962c08`; `.ver`의 크기 및 CRC32와 일치했다. 외부 항목 `update.zip` 및 `otacerts.zip`은 flag 0x9(암호화·data descriptor), method 0(stored), 각 12-byte 크기 차이, local extra 0x5455·0x7875이며 AES extra 0x9901은 관찰되지 않았다. 구조상 전통 ZipCrypto와 부합하나 실제 복호화로 입증하지 않았고 암호 추측·추출은 하지 않았다. 따라서 내부 `encrypt_*`, OTA, system/Recovery 및 제조사 서명은 UNKNOWN. 구 V126 저자의 외부 ZIP은 227,494,562 bytes이고 내부 항목명·저장 방식은 유사하나 동일성 및 gen5fw 실제 복호화 호환은 미검증이다.

유럽 `qb_data.sparse.img` 5,648,556 bytes, SHA-256 `13359427a618817f73b5ada137b0c7e8a2dcac466a1f73b7d5a32c95960234ad`, `.ver` CRC32 일치. Mac 완료 파일과 초기 분석 사본 해시가 일치하며, ANALYSIS_HOST에서 기존 경계검사 변환기를 사용해 67,108,864-byte EXT4로 변환했다. cache·userdata 중첩 gzip은 개별 128 MiB 한도로 별도 경로에 풀어 각각 117,440,512 및 469,762,048-byte EXT4로 변환했고 호스트 마운트는 하지 않았다. `packages.xml` 56,928 bytes SHA-256 `d94068913427c6d0e3b72b3ffbe62f3a08a96a59dd5900d778b81b29dd400927`에는 `com.hkmc.system.app.swupdate`→`/system/app/HKMC_SwUpdate.apk`, `com.hkmc.system.app.engineering`→`/system/app/HKMC_EngineerMode.apk` 등록이 있으나 userdata에 해당 APK 본체는 없다. 독립 사용자 공간 인벤토리: 216 디렉터리·392 항목·오류 0, APK/DEX/ODEX/VDEX·adbd·init.rc·build.prop 정규 파일 0. cache 최상위에는 `lost+found`만 보였다. 등록과 파일 확보를 혼동하지 않는다. 개인정보가 있을 수 있는 XML·인벤토리는 ANALYSIS_HOST 연구 디렉터리에서만 보관한다.

유럽 `snapshot.sparse.img` 52,252,756 bytes, SHA-256 `30d7d1366167a247be7c4a650e2026dab1f4af1dd6fd1234a902a5acdc3dcf72`; sparse v1.0, logical 201,326,592 bytes, RAW 2·FILL 2 chunk, 경계 검사 통과. 내부 변환·반복 스캔은 하지 않아 실제 형식은 UNKNOWN.

기존 인벤토리와 대소문자를 구분한 상대 경로 기준 유럽·미국 동일 경로 파일 176개 중 SHA-256 동일 174개, 서로 다른 2개는 `HKMC_Navi.apk`와 `Text.Info/COPYRIGHT.TXT`; 유럽·국내 동일 경로 35개 중 동일 SHA-256 17개다. 데이터는 각 시점의 인벤토리 기준이며 동일 컨테이너 내부나 지역 간 설치 호환성을 뜻하지 않는다. 유럽에는 독립 LGK가 없어 국내 LGK와 동일 SHA-256 비교는 불가하다. 국내 ENC 연결은 SUPPORTED_HYPOTHESIS 유지.

ANALYSIS_HOST의 `reference/eu-tucson-tle-fl-tlfl-eur-sop-v140-251023-std-m/`에 전체 전송 후 같은 manifest로 경로·형식·크기·SHA-256을 전수 검증했다: 파일 1,452개, 디렉터리 174개, 25,196,986,345 bytes, 누락·추가·불일치 모두 0, 검증 37.2초. 전송 `rsync --ignore-existing` 종료 0, `--delete` 미사용. 초기 분석 ZIP·qb 사본은 최종 ANALYSIS_HOST 파일과 SHA-256 일치한다. 분석 사본은 `analysis/stg03-11-tucson-eu/`에 분리했다.


### 최종 교차 비교 및 운영 확인

유럽 G40/G45의 `libExSLAndroidJNI.enc`(485,024 bytes, SHA-256 `f784ba814af334e4e5705c168257100afd16f130d3439636984400df2b95b9cd`) 및 `libExSLNavi.enc`(48,849,232 bytes, SHA-256 `293165b6b03f6d89b4333021089a08b700994c7034a9724ab18ee2b1acd08da4`)는 각각 미국형 대응 파일과 동일하다. 국내 대응 파일은 크기가 각각 485,024 및 48,783,584 bytes이며 SHA-256이 각각 `3b383aa8605b471350fa694aa5cd5fde7f093d2288db6e419ab8a08b86c5fce7`, `8abdd84554fc5149c59d7a408cad66bac8b304c4ea844e668776b4a8b1af9b0f`로 다르다. G40/G45는 각 지역 안에서 중복이다. 이는 파일 단위 바이트 동일성일 뿐 실행·복호화 결과나 국내 LGK와의 연관성을 증명하지 않는다.

최종 ANALYSIS_HOST 가용 344,497,750,016 bytes(약 320.84 GiB), Mac `df` 가용 39,799,208 KiB(약 37.96 GiB). 최종 manifest SHA-256은 Mac·ANALYSIS_HOST 모두 `b73001b95307935af04ca6b0ad7ebfd91e02ca9fa5e5076e71bed8cf45e15098`. Mac RAW는 31,104,958,464 bytes·권한 400으로 확인했으며 이번 작업에서 RAW 전체를 재해시하지 않았다. ANALYSIS_HOST 기존 AI 관련 다섯 서비스는 최종 상태 `active`; 응답 성능은 테스트하지 않았다. 유럽 다운로드 Mac 원본 및 서버 사본은 모두 보존한다.
