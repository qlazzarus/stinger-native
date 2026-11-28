# STG02 작업 명세

- 01 환경: macOS, CPU, 메모리, 저장 공간 및 Git, Python, Homebrew, Java, Ghidra, JADX, Android SDK, ADB 설치·버전을 조회한다.
- 02 식별: `diskutil list external physical`, `diskutil info`, `mount`, `df -h`, `ls -lah /Volumes`로 시스템 디스크와 SD의 모델·용량·파티션·파일시스템·마운트·읽기 전용 상태를 구분한다. 불명확하면 중단한다.
- 03 계획: SD 재식별·LOCK 및 미디어/볼륨 읽기 전용 확인 후 전체 디스크를 언마운트한다. 사용자 확인과 명령·sudo·대용량 생성 승인 후 전체 RAW `firmware/original/stinger_sd_original.img`를 배타적으로 생성한다. 원본 SD에서 파일을 직접 복사하지 않는다. 장치 수준 쓰기 차단이 미확인인 경우 OS 보호 및 언마운트 상태 수집에 대한 별도 승인이 필요하다. 구체적인 절차와 제약은 [후속 보고](../STG02_FOLLOWUP.md)를 따른다.
- 04 검증: 정상 종료·무오류, 이미지와 장치 크기 일치 및 양쪽 SHA-256 일치를 확인하고 이미지에 쓰기 방지를 적용한다. 검증 후 SD를 안전 분리하고 이미지를 읽기 전용 연결해 파일을 추출하며 추출 후 이미지 해시를 재검증한다. 파일별 크기·SHA-256, 오류 및 실패를 기록한다. `manifest/SHA256SUMS`, `manifest/firmware_inventory.json`, `evidence/disk_info.txt`, `evidence/acquisition_report.md`를 생성한다. 해시 일치는 제조사 서명 검증이 아니다.
- 05 조사: 복제본의 경로·이름·확장자·크기·해시·가능한 파일 형식을 기록한다. update_package.zip, update.zip, system.ext4, boot.img, recovery.img, lk.rom, partition.dat, *.ver, *.bin, *.enc, *.dat는 예시일 뿐이다. 지도와 시스템을 구분하고 압축 목록·헤더만 먼저 조사한다. 추출 전 경로 탈출·비정상 크기·symlink를 검증한다.
- 06 비교: 모델, AVN SW, MICOM, Navigation App, Map, MON을 각각 MATCH/MISMATCH/UNKNOWN으로 평가한다. 문자열 일치와 바이너리 동일성은 다르며 SD를 eMMC 전체 백업으로 가정하지 않는다.
- 07 upstream: 이후 gen5fw를 `upstream/`에 복제하고 URL, commit SHA, branch, tag, license, dependencies, history 및 주요 소스를 기록한다. 실행 전 검토하고 생성·재패키징 기능을 실행하지 않는다.
- 08 도구: [구조 설계](../ARCHITECTURE.md)에 따라 읽기 전용 inspector, inventory, verify, diff를 설계한다. 합성 데이터로 테스트한다.
- 09 보고: 확보·이미지 검증·파일 구성·기준 일치·gen5fw 초기 호환성·누락 데이터·위험·STG03 계획을 보고한다.

완료 조건: 승인된 수집 및 검증, 근거가 있는 비교와 보고, 사용자 및 ChatGPT 리뷰·승인. 이번 세션은 재조회와 계획만 수행하며 수집과 분석은 하지 않는다.
