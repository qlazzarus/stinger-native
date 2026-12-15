# dev-env — 독립 Generic Android 개발 환경 (RD-2 / RD-4A)

EXP-20261211-49 승인 §3(RD-2) 및 EXP-20261211-51 승인 §3(RD-4A)에 따라 만든
**최소 개발 세션 관리 도구**다.
기존 연구용 하네스 `run-boot-trace.v11.7.sh`를 **호출만** 하며 수정하지 않는다.

| 스크립트 | 역할 |
|---|---|
| `bin/dev-session.v1.sh` | RD-2/RD-3. **동결 — 롤백 경로.** 수정 금지. |
| `bin/dev-session.v2.sh` | RD-4A. 정책·수명·게이트 계층. |

## 위치

| 경로 | 내용 |
|---|---|
| `bin/dev-session.v1.sh` | RD-3 세션 관리 (동결) |
| `bin/dev-session.v2.sh` | RD-4A 세션 관리 (정책 계층) |
| `ACTIONS.md` | v2 허용 동작 전체 목록 |
| `RD4_TEST_PLAN.md` | RD-4B 통합 시험 계획 (승인 대기) |
| `apk-ro/avn-shell.apk` | 개발용 APK (444, SHA-256 고정) |
| `sessions/<id>/` | v1 세션 (**증거 아님**) |
| `sessions-v2/<id>/` | v2 세션 (**증거 아님, v1과 분리**) |

BC250 기준 루트: `/home/yeppyshiba/stinger-native-analysis/dev-env/`


## 연구용 환경과의 분리

| 항목 | 연구용 | 이 개발 환경 |
|---|---|---|
| 하네스 | `research/.../scripts/run-boot-trace.v11.7.sh` | **같은 파일 호출** (무수정, 해시 검증) |
| 작업공간 | `research/.../evidence/run-*` | **`dev-env/sessions/`** |
| 증거 취급 | `MANIFEST.sha256` 동결 | **증거 아님** — 자유롭게 삭제 가능 |
| 격리 경계 | `bwrap --unshare-all` | **동일** (변경 없음) |

## 사용

```bash
# 1. 실행 전 점검 (부작용 없음, Guest 미실행)
./bin/dev-session.v1.sh doctor

# 2. MOCK 세션 — 하네스 전체 경로 검증, 실제 에뮬레이터 미실행 (Guest 0회)
./bin/dev-session.v1.sh start --label mylabel

# 3. 상태 확인 (읽기 전용)
./bin/dev-session.v1.sh status sessions/<id>

# 4. 정리 (잔류 프로세스·마운트·6GB workspace 제거, 캡처·로그는 보존)
./bin/dev-session.v1.sh cleanup sessions/<id>

# 5. 실제 Guest 실행 — RD-3 승인 후에만
GUEST_RUN_ACK=1 ./bin/dev-session.v1.sh start --guest
```

## RD-4A 세션 (v2) — 정책·수명 계층

> **2026-12-11 판정: `RD4A_STATUS=COMPLETED_WITH_LIMITATIONS`,
> `RD4_PERSISTENCE_OBJECTIVE=NOT_ACHIEVED`, `REMOTE_DEV_ENV_RESEARCH=PAUSED_WITH_LIMITATIONS`.**
>
> v2 는 **제한적인 구현 결과로 보존**하며 **RD-3 환경(v1)을 대체하지 않는다.**
> `RD4B_STATUS=DEFERRED` — RD-4B Guest 시험은 **보류**상태다. 재개는 별도 승인 대상이다.

```bash
# 1. 실행 전 점검 (10개 범주 / chk 검사 28개, Guest 0회)
./bin/dev-session.v2.sh doctor

# 2. MOCK 세션 — 전체 경로 검증, Guest 0회
./bin/dev-session.v2.sh start --label mock1

# 3. 상태 / 회수 프레임 확인 / 탭 결과 조회 (모두 읽기 전용)
./bin/dev-session.v2.sh status sessions-v2/<id>
./bin/dev-session.v2.sh shot   sessions-v2/<id> --extract /tmp/rd4-shots
./bin/dev-session.v2.sh tap    sessions-v2/<id>

# 4. 명시적 종료 + 잔류 정리
./bin/dev-session.v2.sh stop    sessions-v2/<id>
./bin/dev-session.v2.sh cleanup sessions-v2/<id>

# 5. 실제 Guest — RD-4B 별도 승인 + GUEST_RUN_ACK=1 (현재 DEFERRED)
GUEST_RUN_ACK=1 ./bin/dev-session.v2.sh start --guest --label rd4b-1
```

### v2 가 제공하는 것 / 제공하지 않는 것

| 제공 | 상태 |
|---|---|
| 정책·게이트 계층 (화이트리스트, 부팅 예산, 경로 고정) | **`IMPLEMENTED`** |
| 세션 수명 관리 (`start`/`stop`/`cleanup`) | **`IMPLEMENTED`** (MOCK 검증 기준) |
| 회수 화면 검사 (`shot`) | **`IMPLEMENTED`** — **기존 증거 조회** |
| 탭 결과 조회 (`tap`) | **`IMPLEMENTED`** — **기존 증거 조회** |

| 미제공 | 상태 |
|---|---|
| **온디맨드 화면 캡처** | **`NOT_IMPLEMENTED`** — `shot` 은 세션 중 회수된 5장만 본다 |
| **대화형 원격 입력** | **`NOT_IMPLEMENTED`** — `tap` 은 좌표를 받지 않는다 |
| **APK 핫 재설치** | **`NOT_IMPLEMENTED`** — RD-5 대상 |
| **동일 부팅 복수 요청** | **`NOT_AVAILABLE`** — `PERSISTENCE=NOT_AVAILABLE` |

### v2 가 지속 세션을 제공하지 않는 구조적 이유 (승인 §2)

**동일 부팅 안에서 복수 요청을 처리하지 않는다.** `PERSISTENCE=NOT_AVAILABLE`.

| 원인 | 실측 근거 |
|---|---|
| v11.7 은 한 부팅 = 고정 시퀀스 1회 (`INNER_TARGET` 하드코딩) | 스크립트 line 1536 |
| adb 서버는 샌드박스 netns 내부에만 존재 — host 요청 도달 불가 | EXP-35 |
| 부모 프로세스 교체(supervisor 소유) 방식은 승인 §2 에서 **제외** | 승인 문서 |

따라서 새 화면이 필요하면 **새 세션(= 새 부팅)** 이다.
이를 "지속 세션"으로 표현하지 않는다.

### v2 게이트 (실측 확인)

| 상황 | 결과 |
|---|---|
| 미허용 action (`key`, `install`, `shell`, `exec`) | **rc=1** — 화이트리스트 검사가 최우선 |
| `start --guest` (ACK 없음) | **rc=40** — 하네스 호출 전 중단 |
| `start --guest` (부팅 예산 소진) | **rc=40** — 자동 재시험 금지 |
| 진행 중 세션 존재 | **rc=1** — 중복 실행 차단 |
| 라벨에 `/` 또는 `..` | **rc=1** |
| `shot --extract` 가 세션 내부 | **rc=1** |
| doctor 실패 | **rc=40** — 세션 디렉터리조차 생성 안 함 |

## fail-closed 동작 (v1, 실측 확인)


| 상황 | 결과 |
|---|---|
| `start` (기본) | **MOCK** — 실제 에뮬레이터 미실행, Guest 0회 |
| `start --guest` (ACK 없음) | **rc=40 거부** — 하네스 호출 전에 중단 |
| `start --guest` + `GUEST_RUN_ACK=1` | 실제 Guest 1회 (RD-3 승인 필요) |
| 실행 전 점검 실패 | **rc=40 거부** — 세션 디렉터리조차 만들지 않음 |
| 허용되지 않는 action | **rc=1 거부** (화이트리스트) |
| 라벨에 `/`, `..` 포함 | **rc=1 거부** |

## 실행 전 점검 항목 (v1: `chk` 검사 21개 / v2: `chk` 검사 28개)

v2 `doctor`는 **10개 범주**로 묶인 **`chk` 검사 28개**를 수행한다(BC250 실측 `PASS 28/28`, FAIL 0).
v1 `doctor`는 같은 방식으로 **21개**를 수행한다. 아래 7개 항목은 그 **범주 요약**이다.

1. **입력 자산** — 하네스 존재·읽기가능·**동결 해시 일치**
2. **APK** — 존재·SHA-256·바이트 수·**읽기 전용(444)**
3. **세션 작업공간** — 존재·**증거 경로와 미중첩**
4. **잔류물** — emulator/fuse2fs/fuse mount **0**
5. **observer 앱 식별자** — `APPID`/`DST`/`ACTIVITY` **비어 있지 않음**
6. **세션 정책** — dev-env가 `research/` 밖·APK 디렉터리 분리
7. **격리 전제** — bwrap/fuse2fs/systemd-run 존재, **`/dev/kvm` 부재**

## 설정값 (V-1R 성공 실행과 동일)

`run-v1r-1/logs/runmeta.txt` 실측값을 그대로 쓴다. 성능·동작을 바꾸지 않는다.

| 변수 | 값 |
|---|---|
| `CAP_TOTAL` / `CAP_GUEST` | 300 / 270 |
| `EXTRA_QEMU_ARGS` | `-cpu cortex-a8` |
| `TG_SKIN` / `TG_SKIN_WH` | 1 / `800x480` |
| `OBS_TAP_X` / `OBS_TAP_Y` | 88 / 157 |
| `OBS_APPID` | `org.stingerresearch.avn` |
| `OBS_DST` | `/data/local/tmp/avn.apk` |
| `OBS_ACTIVITY` | `org.stingerresearch.avn/.ui.AvnLauncherActivity` |

## 알려진 제약

- **소켓 없음** — 파일 교환 방식만 쓴다 (승인 §1 `UNIX_SOCKET_APPROACH=DEFERRED`).
- **성능 미측정** — `PERFORMANCE=UNMEASURED`.
- **API17 Guest** — `stat` 부재로 Guest 측 파일 크기 측정 불가. `adb pull` 후 host에서 측정.
- **세션 유지 없음 (v1·v2 공통)** — v11.7은 1회 실행 후 종료한다.
  반복 개발은 세션 재시작 = Guest 재부팅이다.
  v2 는 이 한계를 **제거하지 않고 명시**한다 (`PERSISTENCE=NOT_AVAILABLE`).
  동일 부팅 복수 요청은 별도 승인(RD-5 이후) 대상이다.
- **실제 차량 미적용** — `VEHICLE_*=NO_GO` 유지.


## 하지 않는 것

- 하네스·기준선·증거·서명 키 변경
- 임의 명령 실행 통로 (action 화이트리스트로 구조적 차단)
- 외부 ADB 노출, SSH 설정 변경
- 신규 다운로드·패키지 설치·키 생성
