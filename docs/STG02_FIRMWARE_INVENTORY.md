# STG02 펌웨어 및 지도 인벤토리

## 1. 작업 ID
STG02-05~06 (2026-11-27). STG02-04 완료는 사용자 및 ChatGPT 승인, 숫자 종료 코드 미기록에 대한 예외는 [결정 기록](DECISIONS.md)에 명시했다.
## 2. 작업 목적
검증된 RAW 이미지를 읽기 전용으로 조사하고 복제 파일과 차량 Baseline을 비교한다.
## 3. 수행한 작업
사전 이미지 SHA-256·크기·권한 확인, hdiutil 읽기 전용 연결, FAT32 읽기 전용 마운트, 전체 파일 복제·파일별 크기 및 SHA-256 비교, 파일 유형·버전 조사, ZIP 헤더/중앙 디렉터리 후보 확인, 가상 디스크 분리 및 사후 이미지 검증을 수행했다. 원본 SD에는 접근하지 않았다.
## 4. 변경 파일
`firmware/working/sd_files/`, `manifest/firmware_inventory.json`, `manifest/file_inventory.txt`, `manifest/file_SHA256SUMS`, `evidence/sd_image_layout.txt`, 이 문서. manifest 및 evidence는 Git 제외이며 전체 파일 목록은 민감성 검토 전 공개하지 않는다.
## 5. 실행한 명령
`stat`, `shasum -a 256`, `df -k`, `hdiutil attach -readonly -nomount -plist`, `hdiutil info`, `diskutil info/list`, `diskutil mount readOnly nobrowse`, `mount`, Python 디렉터리 순회·배타적 복사·SHA-256 비교, `file`, Python `zipfile.is_zipfile`, `hdiutil detach`. 주요 명령은 정상 종료. 최초 인벤토리 Python은 `file` 출력 UTF-8 디코딩 오류 4건으로 종료 1; 해당 4개를 다시 읽고 크기·양쪽 해시를 검증해 누락 없이 인벤토리를 보완한 명령은 종료 0. 보조 버전 조회 한 번은 디렉터리에 대한 cat 오류가 있었고 이후 대상 파일을 개별 확인했다. 한 권한 확장 조회는 자동 심사 시간 초과로 실행되지 않아 안전하게 한 번 재시도해 성공했다.
## 6. 테스트 결과
458개 파일, 67개 디렉터리, 파일 합계 12,631,547,361 bytes. 각 파일의 이미지 내 원본과 추출본 크기 및 SHA-256이 일치한다. 복구된 네 건 외 미해결 오류 0건. 숨김 항목 포함. 최상위: `BIN`, `DATA`, `vr2_6`, `swversion`, `upgrade.lgk`, `HKMC_Navi_LCN.apk`, `Stinger_2019_2020_Standard_Gen5_UVO.ver`, `.fseventsd`, `.Spotlight-V100`, `System Volume Information`.

`hdiutil info`는 지정된 이미지 경로, `writeable: false`, shadow 없음, 자동 마운트 꺼짐을 표시했다. 가상 전체 디스크의 Media Read-Only: Yes, 볼륨 Media Read-Only: Yes 및 Volume Read-Only: Yes, mount에 read-only가 확인됐다. 가상 MBR 전체 31,104,958,464 bytes, FAT32 파티션은 offset 4,194,304 bytes, 크기 31,100,764,160 bytes다. 이 세션의 가상 식별자 disk4는 원본 SD가 아니다. 명시적 복구 명령은 실행하지 않았다.
## 7. 확인된 사실

| 파일 또는 범주 | 크기 / 근거 | 판정 |
|---|---|---|
| `upgrade.lgk` | 1,741,294,433 bytes; `.ver`에 업데이트 목록의 파일로 기록, `file`: data | 업데이트 패키지 후보. 시스템 펌웨어 포함 여부와 내부 형식 UNKNOWN |
| `BIN/G40/libExSLNavi.enc` | 48,783,584 bytes | Navigation 관련 이름의 불투명 데이터. 내용 미확인 |
| `BIN/G40/libExSLAndroidJNI.enc` | 485,024 bytes | Navigation 관련 이름의 불투명 데이터. 내용 미확인 |
| 각 `.sign` | 256 bytes | 서명 관련 이름의 파일. 서명 유효성 미검증 |
| `HKMC_Navi_LCN.apk` | 0 bytes | 빈 파일, 실행 가능한 APK로 확인되지 않음 |
| `DATA/` | 9,689,542,567 bytes | 지도·내비게이션 관련 파일과 버전 메타데이터를 포함 |
| `vr2_6/` | 875,129,800 bytes | POI 및 범주 관련 이름의 데이터 포함 |
| `.Spotlight-V100`, `.fseventsd` | 각각 5,850,830, 156 bytes | macOS 생성 가능성 높은 메타데이터. 시점 및 생성 주체 미확인 |
| `System Volume Information` | 88 bytes | Windows 관련 이름의 메타데이터 후보, 생성 주체 미확인 |

ZIP 형식으로 인식된 파일은 없었다. APK는 빈 파일이며 ZIP 내부 목록이 없다. 불투명 `upgrade.lgk`는 ZIP으로 인식되지 않아 내부 목록을 확보하지 못했다. `system.ext4`, `boot.img`, `recovery.img`, `lk.rom`, `partition.dat`라는 이름의 독립 파일은 발견되지 않았다. 이 사실은 불투명 패키지 내부 부재를 뜻하지 않는다. gen5fw의 참고 대상이 되는 독립 파일은 확인되지 않았고 `upgrade.lgk`와의 호환성은 미검증이다.

| 항목 | 판정 | 근거 및 실제 문자열 |
|---|---|---|
| Model | UNKNOWN | `CKCS.S5ALC.KR` 미확인. `.ver`의 `Stinger_2019_2020_Standard_Gen5_UVO`는 정확한 모델 번호가 아님 |
| SW | MATCH | `swversion/swversion.info`: `CK_20MY.KOR.SOP.061.250114.STD_H` |
| MICOM | UNKNOWN | 기준 문자열을 확인하지 못함 |
| Navigation App | MATCH | `BIN/G40/Navi_Version_New.txt`: `STD5L.KOR.KIA.251021.0fed0ad` |
| Map | MATCH | `DATA/NATION/KOR/MapDataVersion.bin`: `KOR.18.49.69.000.201.0` |
| MON | UNKNOWN | `01.30`의 신뢰할 수 있는 메타데이터 근거 미확인 |
| 화면 업데이트 날짜 | UNKNOWN | `2025.05.16`의 신뢰할 수 있는 메타데이터 근거 미확인 |

문자열 MATCH는 실차 내부 바이너리 동일성이나 SD가 eMMC 전체 백업임을 의미하지 않는다. G45 버전 파일에는 다른 제조사 식별자 `STD5L.KOR.HMC.251021.0fed0ad`도 있다.
## 8. 추론 및 가설
지도 데이터가 대다수이며 업데이트로 명시된 불투명 대형 패키지가 존재한다. 시스템 업데이트의 실제 포함 여부는 그 패키지를 해석하기 전 판단할 수 없다. 지도만 포함한다고 단정하지 않는다.
## 9. 미검증 사항
패키지 내부 구조, 제조사 서명 검증, 실제 AVN 바이너리와의 동일성, Model/MICOM/MON 및 날짜, gen5fw 호환성. 압축 해제·복호화·실행은 하지 않았다.
## 10. 위험 및 제약
비신뢰 파일은 실행하지 않았고 ZIP 판정은 숨겨진·독자 형식의 압축 패키지 부재를 증명하지 않는다. 파일 유형은 휴리스틱이다. 파일 목록과 메타데이터는 민감 정보가 포함될 수 있어 로컬로만 보관한다.
## 11. 완료 조건 충족 여부
읽기 전용 연결·인벤토리·추출 및 Baseline 비교를 수행했다. 사용자 및 ChatGPT 리뷰 대기; STG02 전체는 진행 중이다. 사후 해시는 별도 결과를 아래에 기록한다.
## 12. 다음 작업 제안
STG02-05~06 결과를 리뷰하고, 승인 후 STG02-07의 gen5fw 소스를 확보해 불투명 패키지와의 관련성을 검토한다. STG03 복호화 및 정적 분석은 별도 승인 전 진행하지 않는다.

### 작업 후 원본 이미지 검증
가상 디스크 분리 후 이미지 크기 `31,104,958,464 bytes`, 일반 파일, 권한 `-r--------`; 사전·사후 SHA-256 모두 `d60f6847ac0af52d7c473ab004d153d5ded69d974acaea888df03cc50a9a232b`. 바이트 단위 변경 징후는 없다. 사후 해시 명령 종료 0, detach는 성공 메시지가 확인됐다. 연속 실행한 일부 보조 명령의 개별 숫자 종료 코드는 별도로 수집하지 못했으므로 모든 명령의 종료 상태가 기록됐다고 주장하지 않는다.

### 분류 범위
독립 Android OS 이미지, Bootloader, Recovery, MICOM 파일은 인벤토리에서 확인되지 않았으나 `upgrade.lgk` 내부는 UNKNOWN이다. 인증·서명 관련 후보는 `.sign`이며 유효성은 미검증이다. `.ver`와 `swversion`은 업데이트·버전 메타데이터, `BIN/Config`는 설정 후보, 기타 형식 미식별 데이터는 UNKNOWN으로 둔다. 외부 패키지 실행·복호화·재패키징은 수행하지 않았다.
