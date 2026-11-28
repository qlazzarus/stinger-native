# STG02 후속 조사 및 수집 계획

## 1. 작업 ID
STG02-02 재확인 및 STG02-03 계획 보완 (2026-11-27).
## 2. 작업 목적
승인 결과와 변경된 이미지 중심 수집 순서를 반영하고 저장 공간 및 장치를 재확인한다.
## 3. 수행한 작업
프로젝트 문서를 확인·수정하고 디스크 메타데이터와 저장 공간만 조회했다. SD는 언마운트하지 않았고 이미지 생성·추출을 실행하지 않았다.
## 4. 변경 파일
`docs/tasks/STG02.md`, `docs/SAFETY.md`, `docs/ARCHITECTURE.md`, `docs/DECISIONS.md`, 이 문서.
## 5. 실행한 명령
`cat`, `df -k .`, `mount`, `ls -lah /Volumes`, `diskutil list external physical`, `diskutil info disk6`, `diskutil info disk6s1`, `diskutil info /`, 경로 존재 여부 조회 및 `man hdiutil`. diskutil 조회에 권한 확장을 사용했다. 아래 명령은 제안이며 실행하지 않았다.
## 6. 테스트 결과
출력 경로는 조회 시점에 존재하지 않았고 상위 디렉터리는 일반 디렉터리다. hdiutil 설명서에서 `-readonly`, `-nomount` 옵션을 확인했다. 수집 명령의 실제 장치 실행은 하지 않았다.
## 7. 확인된 사실
현재 외장 물리 `disk6`: USB SD Card Reader, 31,104,958,464 bytes (28.96875 GiB), MBR, FAT32 `disk6s1` 볼륨 `NO NAME`, `/Volumes/NO NAME`에 마운트. 미디어 및 볼륨 읽기 전용은 각각 No다. 시스템은 내부 APFS `disk3` 계열이다. 식별자는 실행 직전에 다시 확인해야 한다. 이 볼륨은 이전에 쓰기 가능 상태로 마운트되었다. 최초 연결 이후 변경이 없었다고 단정할 수 없다.

`df -k` 기준 가용 88,415,723,520 bytes (82.34 GiB). RAW에 정확히 31,104,958,464 bytes가 필요하며 이후 57,310,765,056 bytes가 남는다. 현재 파일시스템 사용량 12,637,028,352 bytes를 추출량으로 근사하면 합계 43,741,986,816 bytes (40.74 GiB), 잔여 약 41.61 GiB다. 실제 추출 파일 합계와 오버헤드는 미확인이고 여유 공간은 변한다.
## 8. 추론 및 가설
현재 유일한 외장 물리 디스크는 차량 카드 후보이나 사용자의 물리적 확인이 필요하다. 확보 공간은 현재 추정치에 충분해 보이나 실행 직전 재검사한다.
## 9. 미검증 사항
물리 LOCK 위치와 리더기의 강제 여부, 장치 수준 쓰기 차단, 차량 카드 정체, 데이터·버전과 해시. LOCK이나 언마운트만으로 하드웨어 쓰기 차단을 증명하지 않는다.
## 10. 위험 및 제약
현재 미디어와 볼륨은 쓰기 가능으로 표시된다. 쓰기 테스트는 금지한다. 사용자 별도 승인 없이 장치 수준 보호를 우회하지 않는다. SHA-256 일치는 제조사 서명을 검증하지 않는다.
## 11. 완료 조건 충족 여부
초기화와 STG02-01 승인, STG02-02 조건부 승인, STG02-03 계획 승인. STG02 전체 미완료. 아래 실행은 승인·재확인 전 금지.
## 12. 다음 작업 제안 및 명령

사용자가 카드임을 확인하고 물리 LOCK 적용 후 재연결하면 `diskutil list external physical`, `diskutil info <전체디스크>`, `diskutil info <파티션>`, `mount`, `df -k .`로 모델·외장 여부·크기·파티션·볼륨·상태를 재확인한다. 자동 마운트도 확인한다. 장치 수준 차단 미확인 시 OS 보호와 언마운트 상태에서 읽기 전용 수집을 허용할지 별도 승인받는다. 운영체제 보호만으로 물리적 쓰기 차단이 보장되지는 않는다. 사용자가 승인한 뒤에만 아래를 진행한다.

LOCK 적용 후 재연결했다는 사용자 확인을 받았으며 재조회한 전체 장치는 `/dev/disk4`다. 크기는 31,104,958,464 bytes, 외장 USB SD Card Reader, MBR 및 FAT32 NO NAME이다. 미디어와 볼륨은 여전히 읽기 가능·쓰기 가능으로 보고되므로 LOCK 강제 및 장치 수준 쓰기 차단은 확인되지 않았다. 이전 disk6 조회는 재연결로 실패했다. 식별자는 하드코딩하지 않는다. 다음 `STG_DISK`에는 실행 직전 재확인하고 승인받은 전체 장치 노드를 지정한다. 출력 경로와 각 상위 경로가 심볼릭 링크가 아닌 프로젝트 내부 일반 디렉터리인지, 충분한 공간이 남았는지 재확인한다. 장치 교체·재연결이나 자동 마운트 시 중단하여 재식별한다.

```sh
STG_DISK='<재확인하고 승인받은 전체 장치 노드>'
diskutil unmountDisk "$STG_DISK"
diskutil info "$STG_DISK"
diskutil list "$STG_DISK"
mount
```

언마운트 성공과 해당 전체 디스크의 모든 볼륨이 마운트 목록에 없음을 확인한 후, 아래 명령을 실행한다. 사용자 승인은 `sudo`와 대용량 생성까지 명시적으로 포함해야 한다. Python이 출력 파일을 `O_EXCL`과 `O_NOFOLLOW`로 배타적 생성하고 열린 일반 파일 디스크립터에 `dd`의 표준 출력을 연결한다. 기존 파일·심볼릭 링크가 있으면 실패한다. 명령 실행 전 상위 경로의 안전성도 재검증해야 한다. 읽기 오류를 무시하는 옵션은 없다. 실패 시 부분 파일은 실패 산출물로 보존하고 성공 처리하지 않는다.

```sh
python3 - "$STG_DISK" <<'PY'
import os, stat, subprocess, sys
path = '<repository>/firmware/original/stinger_sd_original.img'
fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600)
try:
    if not stat.S_ISREG(os.fstat(fd).st_mode):
        raise RuntimeError('출력이 일반 파일이 아닙니다')
    with os.fdopen(fd, 'wb') as output:
        fd = -1
        subprocess.run(['sudo', 'dd', 'if=' + sys.argv[1], 'bs=1m'], stdout=output, check=True)
        output.flush()
        os.fsync(output.fileno())
finally:
    if fd >= 0:
        os.close(fd)
PY
```

정상 종료와 읽기 오류 부재를 확인한 후 (숫자는 재확인한 장치 크기와 대조):

```sh
stat -f '%z bytes' firmware/original/stinger_sd_original.img
sudo shasum -a 256 "$STG_DISK"
shasum -a 256 firmware/original/stinger_sd_original.img
```

각 명령의 종료 상태를 확인하고 출력된 두 SHA-256 문자열을 비교한다. 두 해시가 같고 크기가 일치하며 오류가 없을 때에만 `chmod a-w firmware/original/stinger_sd_original.img`를 적용하고 `ls -l firmware/original/stinger_sd_original.img`로 권한을 확인한다. 이는 실수 방지용 파일 권한이며 불변성이나 물리적 쓰기 차단을 보장하지 않는다. 명령·종료 상태·크기·해시·오류를 evidence/manifest에 기록한다. 안전 분리는 `diskutil eject "$STG_DISK"`로 제안하며 성공을 확인한다.

이후 이미지 형식 및 파티션을 먼저 확인하고 `hdiutil attach -readonly -nomount firmware/original/stinger_sd_original.img`로 읽기 전용 장치만 연결한다. 연결 결과 장치의 읽기 전용 상태와 파티션을 확인한 뒤, 자동 복구를 피할 수 있는 읽기 전용 마운트 방법을 검토한다. OS 및 파일시스템 동작을 확인하기 전 마운트·추출 명령을 확정하지 않는다. 검증된 이미지에서 새 `firmware/working/sd_files/`로만 추출하고 파일 인벤토리와 SHA-256을 작성한다. 추출 후 이미지 해시를 재계산해 원래 값과 비교하고 이미지 장치를 분리한다. symlink, 경로 탈출, 특수 파일과 오류를 검토한다. 실차 접근·복호화·재패키징은 범위 밖이다.

2026-11-27 추가 재조회: 사용자는 차량에서 직접 분리한 순정 SD 카드에 LOCK을 적용하고 재연결했다고 확인했다. 현재 후보는 disk4이고 미디어·볼륨 모두 Read-Only: No다. df 가용은 86,299,080 KiB다. STG02-02는 사용자 카드 확인 후 승인, STG02-04는 장치 수준 차단 미확인에 대한 예외 및 구체적 수집 명령·sudo·대용량 생성 승인 대기다. 이 조회에서는 수집·언마운트를 실행하지 않았다.
