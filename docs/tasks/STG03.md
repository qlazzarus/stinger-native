# STG03 작업 명세 및 진행 이력

> 아래 최초 계획과 진행 기록은 작성 당시 상태다. 현재 승인 상태는 [로드맵](../../ROADMAP.md), STG03-13/FU·14·15의 최종 결과는 이 문서 마지막과 [인계 문서](../STINGER_NATIVE_RESEARCH_HANDOFF.md)를 따른다.

모든 작업은 STG02 최종 리뷰 및 사용자 승인 이후에만 시작한다. 아래 목록은 작업 허가가 아니다. 원본 SD 접근과 RAW 변경 금지, 모든 연구는 복제본, 실차 접근·펌웨어 생성·재패키징·설치 금지, MICOM/ECU 수정 금지 원칙을 유지한다.

- STG03-01 LGK 패키지 헤더 및 구조 분석
- STG03-02 기존 분석·추출 도구 호환성 검증
- STG03-03 암호화 및 압축 방식 식별
- STG03-04 패키지 내부 파일 추출
- STG03-05 파티션 및 파일시스템 분석
- STG03-06 Android 버전 및 CPU 아키텍처 확인
- STG03-07 Bootloader 및 Recovery 분석
- STG03-08 순정 APK 및 네이티브 라이브러리 분석
- STG03-09 Engineering Mode 분석
- STG03-10 ADB 활성화 및 인증 구조 분석
- STG03-11 Root 관련 구성요소 분석
- STG03-12 정적 분석 종합 보고

모든 결과에 파일 해시, 근거, 도구·버전, 오류 및 제한을 남긴다. 비신뢰 입력에서 경로 탈출·용량 폭증·symlink와 비정상 오프셋을 검증한다. 외부 도구는 소스와 권한을 검토하며 실행 승인 범위를 확인한다. 복호화·추출의 구체적 실행은 해당 승인 후에만 한다. ANALYSIS_HOST은 운영 환경을 변경하지 않는다. 세부 계획 변경 시 DECISIONS.md에 이유를 기록한다. 완료는 사용자와 ChatGPT 리뷰·승인 이후다.

## 상태 갱신

STG03-01 완료 승인. STG03-02 비교 조사 착수 승인 및 결과 리뷰 대기. STG03-03 이후는 별도 리뷰와 사용자 승인 전 미착수.

## STG03-03A~C 승인 및 조사

STG03-02 완료 승인, 03A~C 공개 조사 수행 및 리뷰 대기. [연구 보고서](../STG03_03_REPORT.md). LGK 반복 엔트로피·단순 매직 검색은 후순위, 해외 공개 펌웨어 구조·업데이트 처리 앱·Engineering Mode 연구를 병행한다. STG03-04 이후는 사용자와 ChatGPT 리뷰 및 승인 전 미착수다.

## STG03-04A~C 준비 상태

STG03-03 완료 승인. STG03-04A~C 앱 환경 조사·비교 자료 확보 계획·Engineering Mode 안전 계획을 수행해 [보고서](../STG03_04_REPORT.md)를 작성했다. Updater 실행 및 대용량 다운로드는 별도 승인 대기; 실차 Level 2 이후는 미승인.

## STG03-05A 실행 및 다운로드 사전 확인

STG03-01~04 완료 승인; 05A는 기존 Updater 실행과 다운로드 전 확인만 승인됐다. 실제 다운로드·프로그램 업데이트·실차 접근은 미승인이다. [실행 보고서](../STG03_05A_REPORT.md)에 확인 범위와 미검증 사항을 기록하며 완료는 사용자와 ChatGPT 리뷰 및 승인 후 확정한다. 기존 목록의 05 이후 명칭은 잠정이며 이번 05A는 비교 펌웨어 확보 사전 확인이다.

05A 국내 두 후보 확인 완료, 해외 지역 적용은 자동 승인 심사 거부로 보류. 상세 및 미검증 사항은 05A 보고서 참조. 다운로드는 미승인이다.

05A 후속: 미국 Stinger와 유럽 Tucson TLe FL의 선택 및 GUI 용량도 확인했다. 이전 해외 조사 보류 상태는 해소됐으며 결과는 리뷰 및 완료 승인 대기다. 다운로드는 미승인·미실행이다.

## STG03-05B-01 ANALYSIS_HOST 연구 저장소 및 백업 진행

사용자는 ANALYSIS_HOST 연구 저장소 생성·기존 RAW 및 추출본 복사·검증과 Updater 임시 경로 복원을 승인했다. 비교 펌웨어 다운로드와 Mac 원본 삭제는 미승인이다. ANALYSIS_HOST `LOCAL_ARTIFACT_DIR/`는 최상위 권한 700, `original/`, `reference/`, `working/`, `analysis/`, `manifest/` 구조로 확인됐다. RAW와 추출본 전송 및 검증은 진행 중이다. Updater 임시 경로는 GUI로 `LOCAL_BACKUP_DIR`에 복원하고 설정 화면 재진입으로 확인했다. 임시 파일 삭제 기능은 사용하지 않았다. 완료는 전송 및 검증 이후 리뷰·승인 대기다.

### STG03-05B-01 결과 — 리뷰 대기

ANALYSIS_HOST `LOCAL_ARTIFACT_DIR/`의 기존 빈 연구 디렉터리 구조와 최상위 `700`을 확인했다. `original/stinger_sd_original.img`는 31,104,958,464 bytes, 권한 `400`, SHA-256 `d60f6847ac0af52d7c473ab004d153d5ded69d974acaea888df03cc50a9a232b`. Mac RAW의 전송 전·후 해시도 기준값과 같았다. `working/sd_files/`는 458개 파일, 67개 디렉터리, 합계 12,631,547,361 bytes이며 기존 `manifest/firmware_inventory.json` 기준 전체 경로·형식·크기·SHA-256 검증에서 누락·추가·형식·크기·해시 불일치 모두 0. manifest 4개 파일은 전송 전후 SHA-256이 일치했고 기존 정적 분석 보고서 6개도 `analysis/`에 복사했다. 서버 사본의 manifest 대조는 완료했으나 Mac 추출본을 이번에 별도 전수 재해시하지는 않았다.

`rsync -a --ignore-existing --stats`와 SSH로 전송했으며 `--delete`는 사용하지 않았다. 전송 통계의 바이트 수와 평균 속도에서 계산한 대략 소요는 추출본 494초, RAW 892초(병행). ANALYSIS_HOST `df -B1` 가용 391,588,937,728 bytes(약 364.70 GiB), Mac `df -k firmware` 가용 53,768,676 KiB(약 51.28 GiB). GUI 설정 적용 후 재진입하여 Updater 임시 경로 `LOCAL_BACKUP_DIR` 복원을 확인했다. 임시 파일 삭제는 하지 않았다.

Mac RAW와 추출본은 그대로 보존한다. 검증된 추출본 삭제는 약 11.76 GiB 논리 파일 크기만큼 공간 확보 가능성이 있으나 실제 파일시스템 가용 증가량은 미확정이고 삭제는 별도 승인 전 금지다. ANALYSIS_HOST 기존 AI 서비스·Docker·모델·운영 설정은 변경하지 않았다(서비스 동작 자체의 별도 테스트는 하지 않음). 비교 펌웨어 다운로드·원본 SD·실차 접근도 수행하지 않았다. 완료 조건은 작업상 충족, 단계 완료는 사용자와 ChatGPT 리뷰·승인 대기.

### Mac 추출본 삭제 승인 및 수행
사용자는 ANALYSIS_HOST 사본의 전체 manifest 검증 성공 결과를 확인하고 Mac `firmware/working/sd_files/` 삭제를 승인했다. 삭제 전 ANALYSIS_HOST RAW 크기 31,104,958,464 bytes·권한 400과 서버 추출본 458개 파일의 존재를 재확인했다. 승인된 Mac 추출본만 `rm -r`로 삭제(종료 0)하고 경로 부재를 확인했다. Mac RAW는 삭제하지 않았으며 크기 31,104,958,464 bytes·권한 `-r--------`를 확인했다. `df -k firmware` 가용은 삭제 전 53,767,700 KiB에서 삭제 후 66,104,532 KiB로 증가(차이 12,336,832 KiB, 약 11.77 GiB). 공간은 변동할 수 있다. 비교 펌웨어 다운로드는 여전히 미승인이다.

## STG03-05B-02/03 미국형 확보 — 안전 조건 미충족으로 시작 전 중단

STG03-05A 및 05B-01 완료 승인, 05B-02·03 착수 승인, 06은 리뷰·승인 대기. Milestone 1 미달성. 사용자 지정 미국 2019–21 Stinger의 `Standard-class Gen5 Navigation`을 GUI에서 확인했다. 미국 지역·기아·Guest Login, 임시 경로 `LOCAL_BACKUP_DIR` 및 필요 공간 45 GB(데이터 24 GB), 화면 가용 67.62 GB를 확인했다. `df -k firmware` 가용 66,100,784 KiB(약 63.04 GiB), 따라서 표시 필요량 45 GB + 운영 여유 10 GiB ≈ 55.74 GB는 충족하나 추가 일시 공간은 불명이다. `diskutil list`에는 내부 디스크만 보였고 원본 SD 분리는 앞선 사용자 확인에 근거한다. RAW 크기 31,104,958,464 bytes·읽기 전용 권한을 재확인했다.

**최종 저장 폴더 미확인:** 저장 대상 GUI는 `Hard Disk [245.11 GB]`만 표시하고 목록에도 그것만 있었다. 임시 경로와 별개로 구체적인 최종 폴더를 선택하거나 기존 자료와 충돌하지 않음을 이 화면에서 확인할 수 없었다. [기아 미국 공식 안내](https://update.kia.com/US/EN/updateGuide/Y2Lwok?pfmCd=PFM14)는 위치 선택 후 OK 다음 다운로드 진행을 안내하고, [다른 지역의 공식 FAQ](https://update.kia.com/IN/E1/faqView/1982)는 하드디스크 선택 다음에 경로 변경 단계를 설명한다. 이 차이로 현재 버전의 OK가 어떤 동작을 시작할지, 최종 경로가 어디인지 확정할 수 없다. 사용자 지시의 필수 사전 확인을 충족하지 못하므로 OK를 누르지 않고 다운로드를 시작하지 않았다. 파일 확보·인벤토리·ANALYSIS_HOST 전송·gen5fw 비교는 미수행이다. 05B-02/03은 미완료이며 06 미착수.

## STG03-05B-02/03 미국형 확보 및 인벤토리 — 리뷰 대기

사용자는 최종 경로 사전 확인 조건을 해제하고 미국 2019–21 Stinger Gen5 한 종의 Updater 다운로드 및 정상 패키지 준비를 승인했다. 2026-11-27 약 21:06 KST에 시작해 Updater가 완료를 표시했다. GUI 모델 `2019–21 Stinger`, `Standard-class Gen5 Navigation`, 지역 USA, 배포 2026.11, SW `CK19.USA.SOP.V140.250506.STD_H`; `.ver` 헤더도 같은 SW를 표시한다. 모델 식별자 `CKBS.S5AMC.US`는 이전 공식 목록의 참고값이며 이번 다운로드의 독립 확인 여부는 UNKNOWN. 지도 버전 `NAM.19.45.67.021.302.0`, Navigation `STD5M.XXX.KIA.260612.eeab6a7`(G40 버전 파일). Updater 표시 필요 45 GB, 데이터 24 GB. 임시·완료 위치는 `LOCAL_BACKUP_DIR/2019_21_Stinger_USA/`; 최종 완료 화면은 부모 `LOCAL_BACKUP_DIR`를 표시했다. Mac 원본은 그대로 유지한다.

파일별 인벤토리 `manifest/usa_stinger_2019_21_CK19_V140_inventory.json`(Git 제외), SHA-256 `09892e457716e8d6bd59e692ac28c61bf3484ddf43631036d4f1dc4660f7188f`. 2,206개 정규 파일, 68개 디렉터리, 24,768,167,815 bytes, 해시 중 변경·오류 0. `.ver`의 경로·크기 기재 2,203건은 실제 파일 및 크기 일치; 숫자 필드의 체크섬 의미·검증은 UNKNOWN. Mac 가용은 시작 전 66,100,784 KiB, 관찰된 최소 41,581,820 KiB(약 39.66 GiB), 관찰된 최대 감소 약 23.38 GiB; 연속 측정이 아니므로 실제 순간 최대 사용량은 UNKNOWN. 10 GiB 미만 관찰 없음. Updater 임시 파일 삭제 기능 미사용.

독립 `encrypt_*`, `upgrade.lgk`, `boot.img`, `recovery.img`, `system.img`, `system.ext4`, `partition.dat`, `lk.rom`, `HKMC_SwUpdate`, `HKMC_EngineerMode`, `adb_hide`, `amossu` 이름의 파일은 발견되지 않았다. 내부 컨테이너 부재를 의미하지 않는다. `BIN/G40`, `BIN/G45`에 `.enc` 각 2개(총 4개), APK 이름 파일 2개가 있다. `HKMC_Navi.apk`는 13 bytes ASCII, `HKMC_Navi_GEN5_MOBIS_ExSL.apk`는 939,572 bytes JAR로 식별되어 정상 동작 여부는 UNKNOWN. `DAUDIOPLUS/usa/ck19/update/system/update_package.zip`은 254,145,495 bytes, SHA-256 `b8779515ab2d9c978b2ced56054f8ac0f24f0b101ed255bd95e42060edb48180`; `file`이 ZIP으로 식별했다. 같은 디렉터리 `qb_data.sparse.img` 29,380,780 bytes와 `snapshot.sparse.img` 52,936,788 bytes는 Android sparse image로 식별됐다. 이름과 형식만으로 Android 시스템·Recovery 파티션으로 확정할 수 없다. `micom` 관련 파일도 목록에 있으나 수정·실행·차량 적용하지 않았다.

기존 gen5fw README는 `update_package.zip`을 연구 입력으로 설명하므로 동명 ZIP은 비교할 가치가 있다. 실제 동일 구조와 암호화 여부는 UNKNOWN이다. `gen5.py`의 독립 입력 `encrypt_lk.rom`, `encrypt_boot.img`, `encrypt_system.img`, `encrypt_recovery.img`, `encrypt_splash.img`, `encrypt_partition.dat`는 현재 외부 파일 목록에 없다. 코드가 확인하는 암호화 파일 크기 조건은 12-byte 헤더 + 16-byte 정렬 본문이지만 입력이 없어 검증 불가. 기존 연구의 캐나다 차량·중동 펌웨어 및 과거 버전과 이번 미국 SW의 동일성·구조 호환성은 미검증. 도구 실행, ZIP 내부 목록 열기·복호화·추출·수정·재패키징은 하지 않았다.

기존 국내 manifest와 대소문자를 구분한 동일 상대경로 파일 20개 중 SHA-256 동일 2개(`BIN/BIDI/BidiBrackets-13.0.0.bin`, `BIN/BIDI/UnicodeData-13.0.0.bin`). 동일 basename과 SHA-256 기준 미국 항목 52개는 국내 항목과 적어도 하나 일치(경로가 다른 경우 포함). 미국 최상위는 `BIN`, `DAUDIOPLUS`, `Data`, `vr`, 두 APK 및 `.ver`, `Text.Info`; 국내는 `BIN`, `DATA`, `vr2_6`, `swversion`, `upgrade.lgk` 등. 미국에 독립 LGK가 없어 기존 LGK와 동일 해시 비교 불가. 이 비교는 파일 수준이며 불투명 컨테이너 내부 부재나 호환성을 증명하지 않는다.

ANALYSIS_HOST 신규 `LOCAL_ARTIFACT_DIR/reference/usa-stinger-2019-21-ck19-usa-sop-v140-250506-std-h/`에 `rsync -a --ignore-existing`으로 전송, `--delete` 미사용. 서버 manifest는 Mac과 SHA-256 동일. 전체 경로·형식·크기·SHA-256 대조: 파일 2,206, 디렉터리 68, 24,768,167,815 bytes, 누락·추가·형식·크기·해시 불일치 모두 0. 전송 성공 후 Mac 다운로드 원본은 삭제하지 않았다. ANALYSIS_HOST 가용 369,848,578,048 bytes, Mac 마지막 41,597,684 KiB. 기존 RAW 크기와 읽기 전용 권한 재확인. 원본 SD·실차 접근, 다른 펌웨어 다운로드, 서버 AI 설정 변경 및 펌웨어 직접 실행은 하지 않았다.

05B-02/03 작업 수행 및 검증 완료, 사용자·ChatGPT 리뷰 및 단계 완료 승인 대기. STG03-06은 미착수다. 후속 승인 시 비신뢰 ZIP의 안전한 정적 메타데이터·헤더 검토와 gen5fw 사례의 형식 일치 여부를 우선 검토하며, 복호화·추출은 별도 승인 범위를 명시한다. Milestone 1 미달성.

## STG03-06A~D 정적 분석 — 리뷰 대기

STG03-01~05B 완료 승인, 06A~D 착수 승인. 암호화 ZIP의 외부 메타데이터, sparse 및 중첩 userdata EXT4, ENC·APK·패키지 등록 정보를 조사했다. ZIP 내부, system/Recovery 이미지 및 두 등록 APK 본체는 미확보·미검증이다. 전체 결과와 제한은 [06 보고서](../STG03_06_REPORT.md). 후속 단계는 사용자·ChatGPT 리뷰 및 승인 대기, Milestone 1 미달성.

## STG03-07A~D 심층 정적 분석 — 리뷰 대기

STG03-06 수행 결과 승인 및 07A~D 착수 승인. 미국 ZIP 작업 사본에 공개 Tucson V126 키 상태 1개를 시험했으나 CRC·헤더 불일치; 내부 ZIP은 미확보. 기존 userdata·cache·snapshot 및 내비게이션 APK를 정적 분석했고 DEX `runAESDecoding` 계열과 native `checktccAES128`의 정적 호출 참조를 확인했다. ENC 또는 LGK 처리 여부와 system/Recovery·업데이트/Engineering APK 본체는 UNKNOWN. [07 보고서](../STG03_07_REPORT.md). STG04 미착수, 결과 사용자·ChatGPT 리뷰 대기.

## STG03-08A~D Native Library 정적 분석 — 진행 중

STG03-07A~D 결과 승인 및 08A~D 착수 승인. DEX의 `.enc` 입력→`.so` 출력 구성과 JNI mode 분기 및 Native 파일·AES-CBC 호출을 확인했다. 국내 ENC 관련성은 SUPPORTED_HYPOTHESIS이며 실제 호출·형식·복호화 결과는 미검증이다. 독립 Java/Smali 대조와 심층 Native 흐름은 도구 설치 승인 대기다. 상세는 [08 보고서](../STG03_08_REPORT.md). STG03-09 및 STG04 미착수, Milestone 1 미달성.

### STG03-08 수행 결과 — 리뷰 대기

사용자는 Ghidra 12.2와 JADX 1.5.7 설치를 승인했다. 공식 해시 일치 후 설치, JADX 및 DEX 대조로 미국 APK의 구체적 ENC 이름·mode 1·SIGN 검증 호출을 확인했고 Ghidra 참조 및 LLVM Thumb으로 Native 경로를 대조했다. Ghidra Mac ARM 디컴파일러 부재는 제한이다. 국내 ENC는 SUPPORTED_HYPOTHESIS, 실행·실제 복호화·LGK 관계는 미검증. [보고서](../STG03_08_REPORT.md) 결과 리뷰 대기, 09와 04 미착수.

## STG03-09A~D 기존 Gen5 연구 자료 조사 — 리뷰 대기

STG03-08 완료 승인, 09 착수. Tucson V126의 공개 연구 문서와 테스트 설정을 확보해 출처·SHA-256을 기록했다. Stinger 성공의 중동형 버전은 UNKNOWN이며 `CK19.CAN.0000.V133.221006`은 도구 주석의 예제다. system/Recovery 및 두 APK 본체는 신규 미확보. ANALYSIS_HOST x86_64·Java 25 환경에서 Ghidra Linux 실행 가능성을 검토했으나 설치·실행은 별도 승인 대기다. Root·네이티브 앱을 우선하며 ENC/snapshot 반복 분석은 보류한다. [보고서](../STG03_09_REPORT.md), STG04 미착수.

### STG03-09 ANALYSIS_HOST Ghidra 설치 후속

사용자 승인으로 서버 연구 경로에 Ghidra 12.2 공식 ZIP 해시를 검증해 설치했다. 기존 Java 25가 JRE이고 javac/JDK가 없어 headless 시작 실패, Native 디컴파일 미수행. 입력 SHA-256은 분석 전후 일치한다. 독립 Temurin 25 JDK 설치 및 재시험은 별도 승인 대기다. [보고서](../STG03_09_REPORT.md).

### STG03-09 ANALYSIS_HOST headless 재시험 성공

사용자가 독립 Temurin JDK 설치를 승인했고 공식 SHA-256을 검증해 사용자 연구 경로에 설치했다. Ghidra headless는 종료 0, 기존 라이브러리 사본의 7개 대상 함수에 의사코드 본문을 생성했다. 입력 해시는 전후 일치; 실행·복호화·서명 검증은 미수행. 의사코드 세부 검증과 후속 단계는 별도 리뷰 범위다. [보고서](../STG03_09_REPORT.md).

## STG03-10A~D 연구 결과 정리 — 리뷰 대기

STG03-09 완료 승인 및 10 착수. 기존 Native 의사코드 7개를 DEX·LLVM과 대조하고 mode 4 기본 경로 및 ioctl 분기와 디컴파일러 반환형 추정 한계를 기록했다. 국내 ENC는 SUPPORTED_HYPOTHESIS, LGK 연결 및 실제 복호화·서명 검증은 UNKNOWN. ANALYSIS_HOST의 제한적 자원 측정 결과와 [영문 문의 초안](../STG03_10_RESEARCHER_DRAFT.md)을 작성했다. 다음 다운로드 단일 추천은 공식 EU Tucson TLe FL V140이며 내부 system·Recovery·앱 및 저장 조건은 미검증이다. [보고서](../STG03_10_REPORT.md). 게시와 추가 다운로드는 별도 지시·승인 전 금지, STG04 미착수.

## STG03-11 유럽형 Tucson 확보 — 저장 공간 조건 미충족

STG03-10 완료 및 11 착수 승인. Updater Europe/Hyundai Tucson TLe FL Standard Gen5 화면에서 필요 49 GB·데이터 25 GB를 확인했으나 Mac 가용 약 40.7 GB로 필요 공간과 10 GiB 여유를 충족하지 못한다. ANALYSIS_HOST의 기존 SMB/NFS/SSHFS 마운트도 확인되지 않았다. 미국형 서버·Mac 사본 2,206개 전수 검증 통과, Mac 사본은 사용자 승인 없는 삭제 금지. 다운로드 및 신규 인벤토리·분석은 미수행. [보고서](../STG03_11_REPORT.md). STG04 미착수.

### STG03-11 유럽형 확보 및 분석 — 결과 리뷰 대기

사용자 직접 Mac 공간 확보 후 유럽 Tucson TLe FL `TLFL.EUR.SOP.V140.251023.STD_M` 다운로드를 완료했다. Mac 인벤토리 및 ANALYSIS_HOST 1,452개 파일 전수 SHA-256 검증은 오류 0. ZIP 내부는 암호화, system/Recovery 및 업데이트·Engineering APK 본체 미확보. userdata에 두 앱의 등록 흔적이 있고 EU `libExSL*.enc` 두 종류는 미국 대응 파일과 해시 동일하다. 국내 ENC 관계는 SUPPORTED_HYPOTHESIS. [보고서](../STG03_11_REPORT.md). 완료 승인 리뷰 대기, STG04 미착수.

## STG03-12 통합 연구 평가 — 사용자·ChatGPT 리뷰 대기

STG03-01~11 완료 승인 및 12 착수 승인. [통합 보고서](../STG03_FINAL_REPORT.md), [백로그](../STG03_RESEARCH_BACKLOG.md), [STG04 예비 평가](../STG04_PRELIMINARY_ASSESSMENT.md), [STG04 명세 초안](STG04.md), [연구자 문의 최종 초안](../STG03_10_RESEARCHER_DRAFT.md)을 작성했다. EU Mac 사본 약 24 GiB는 ANALYSIS_HOST의 이전 검증 사본을 전제로 한 잠정 정리 후보이며 삭제하지 않았다. 연구자 문의를 게시하지 않았다. STG03 전체 완료는 리뷰·승인 대기, STG04 본 작업 미착수, STG05 이후 미착수, Milestone 1 미달성.

## STG03-13~15 L0 오프라인 정적 분석 — 최종 승인

STG03-13/FU, STG03-14, STG03-15 모두 최종 완료 **APPROVED / COMPLETED_WITH_LIMITATIONS**. [STG03-13 정정](../STG03_13_REPORT.md), [FU](../STG03_13_FOLLOWUP_REPORT.md), [14](../STG03_14_REPORT.md), [15](../STG03_15_REPORT.md): SIGN 해시 불일치 원인 미확정, 해외 SO의 AES/cipher/서명 코드 규명, US APK 상위 호출 체인과 내부 앱 데이터 저장소 `.so` 복원·검증·`System.load()` 로딩 구조 확인. updater/Engineering 직접 연결 근거 미발견. 국내 시스템 자료 INCOMPLETE, 외부 WAITING_FOR_EVIDENCE, Root UNVERIFIED/BLOCKED, ENC/LGK UNRESOLVED, M1 미달성, M2 NO_GO, M3 미착수. ENC/SIGN·해외 네이티브 연구 종결.
