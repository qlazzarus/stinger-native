# RD-4B 최초 통합 시험 계획 (보류 — RD4B_STATUS=DEFERRED)

EXP-20261211-51 승인 §6 에 따른 **RD-4B 실제 시험 계획**이다.
**이 문서는 계획일 뿐이며, RD-4A 단계에서는 Guest 를 실행하지 않는다.**

> **2026-12-11 사용자 판정으로 `RD4B_STATUS=DEFERRED` 로 보류됐다.**
> 원격 개발 환경 연구는 `REMOTE_DEV_ENV_RESEARCH=PAUSED_WITH_LIMITATIONS` 이며,
> 이 계획은 **삭제하지 않고 보존**한다. 재개는 별도 승인 대상이다.
> 보류 사유: RD-4B 가 답할 수 있는 것은 **Q1(300 s 초과 생존)** 뿐이며,
> **"동일 부팅 복수 요청"은 이 계획으로 답할 수 없다**(요청 계층 미구현).
> 즉 이 시험의 결과가 **지속 개발 환경 목표를 달성시키지 않는다.**

## 상태

```
RD4A_STATUS=COMPLETED_WITH_LIMITATIONS (정책·수명·게이트 계층)
RD4_PERSISTENCE_OBJECTIVE=NOT_ACHIEVED
RD4B_GUEST_TRIAL=NOT_RUN → DEFERRED (2026-12-11 보류)
PERSISTENT_DEV_SESSION=NOT_AVAILABLE (v11.7 무수정 + 부모 교체 금지 조합의 구조적 한계)
V11_7_WRAPPER_PERSISTENCE=NOT_AVAILABLE
INDEPENDENT_DEV_ENV_PERSISTENCE=UNVERIFIED
ON_DEMAND_SCREEN_CAPTURE=NOT_IMPLEMENTED
INTERACTIVE_REMOTE_INPUT=NOT_IMPLEMENTED
APK_HOT_REINSTALL=NOT_IMPLEMENTED
RD5_STATUS=DEFERRED
```

## RD-4A 에서 발견한 결함 5건 (기록)

구현·검증 과정에서 발견해 수정한 결함은 **3건이 아니라 5건**이다.
초기 보고의 3건 표기는 **과소 집계**였으며, 아래 5건이 정확한 목록이다.

| # | 결함 | 영향 | 처리 |
|---|---|---|---|
| **D-1** | `ACTIONS` 배열 정의 소실 | `set -u` 하에서 화이트리스트 검사가 **fatal** — 모든 action 거부 | 배열 정의 복구 |
| **D-2** | `usage()` 헤더 출력 소실 | `help`·오류 시 사용법 미출력 | 헤더 복구 |
| **D-3** | `sessions_outside_home` 검사 **오탐 FAIL** | 정상 세션 경로를 실패로 판정 | 검사를 `sessions_avoid_home_cfg` + `sessions_in_project_root` 로 교체 |
| **D-4** | v11.6 하네스 **경로 오기** | `v11_6_frozen` 검사가 잘못된 경로를 봄 | 실제 경로로 정정 |
| **D-5** | GNU 전용 `stat -c` 사용 | macOS 등 비GNU 환경에서 실패 | `fsize` 헬퍼로 대체 |

> D-1 은 **게이트 자체를 무력화**할 수 있는 결함이었고, D-3 은 **오탐**이었다.
> 두 결함 모두 최종 판정에 영향을 주지 않도록 수정 후 재검증했다.

## `shot` / `tap` 의 성격 (오해 방지)

| action | 무엇인가 | 무엇이 **아닌가** |
|---|---|---|
| `shot` | 세션 중 **이미 회수된** PNG 5장의 서명·목록·의미 검사, `--extract` 로 외부 전달 | **새 화면 캡처가 아니다** — `ON_DEMAND_SCREEN_CAPTURE=NOT_IMPLEMENTED` |
| `tap` | 세션 중 observer 가 **1회** 수행한 탭의 **결과 조회** | **입력 주입이 아니다** — 좌표 인자 통로 없음, `INTERACTIVE_REMOTE_INPUT=NOT_IMPLEMENTED` |

## `stop` / `cleanup` 검증 범위

| 검증 | 범위 | 판정 |
|---|---|---|
| MOCK 세션에서 `stop` 신호·잔류 정리 | **실측 완료** | 확인됨 |
| MOCK 세션에서 `cleanup` workspace 회수(6.4 GB) | **실측 완료** | 확인됨 |
| **실제 Guest** 세션에서 `stop`·`cleanup` | **미시험** | **`UNVERIFIED`** |

> 실제 Guest 에 대한 종료·정리 동작은 RD-4A 에서 **검증되지 않았다**.
> MOCK 결과를 실제 Guest 결과로 일반화하지 않는다.

## 1. 범위

| 항목 | 값 |
|---|---|
| Guest 최대 | **1회** |
| CAP_SESSION(전체) | **600** 후보 (승인 §6) |
| CAP_REQ | **60** 후보 — 단, 요청 계층은 미구현이므로 **미적용** |
| CAP_IDLE | **300** 후보 — 동일 |
| 환경 | 기존 Generic Android 4.2.2 / **API 17** (변경 없음) |
| APK | `avn-shell.apk` (29,510 B, `903fe541…`, 444) |
| 격리 | `--unshare-all` / `--ro-bind` / `--die-with-parent` **불변** |
| 자동 재시험 | **금지** (§6) |

### CAP 600 의 의미 — 중요

RD-3 실측에서 Guest 는 **271 s 에 `rc=124`**(`CAP_GUEST=270` 포화)로 끝났다.
따라서 `CAP_GUEST` 를 600 으로 올리면 300 s 초과 관측이 **가능해 보이지만**,
이것만으로 "세션 지속성 확보"라고 부를 수 없다. 이유:

1. v11.7 은 **한 번의 부팅** 안에서 observer 고정 시퀀스(F0→F17)를 1회만 수행한다.
   시간을 늘려도 **새 요청을 처리하는 코드 경로가 없다**.
2. 관측 창이 늘어날 뿐, **복수 요청 처리는 발생하지 않는다**.

따라서 RD-4B 가 답할 수 있는 질문은 다음으로 한정된다:

> **Q1.** 동일 Guest 가 270 s 를 넘겨 **300 s 이상 생존**하는가?
> **Q2.** 그 시간 동안 observer 가 남기는 **회수물이 늘어나는가**, 아니면 정지하는가?
> **Q3.** 600 s 상한에서도 **정리(cleanup)가 잔류 0** 으로 완결되는가?

**Q: "동일 Guest 에서 복수 요청"은 이 계획으로 답할 수 없다.** 별도 승인(요청 계층)이 필요하다.

## 2. 실행 전 조건 (모두 충족해야 시작)

1. `./bin/dev-session.v2.sh doctor` → **PASS** (실패 시 실행 금지).
2. `sessions-v2/` 에 이전 REAL_GUEST 세션 없음 (부팅 예산 1).
3. 잔류 0: `emulator64-arm` / `fuse2fs` / fuse mount.
4. 사용자 승인: `GUEST_RUN_ACK=1` **명시 설정**.
5. `RD4_MAX_BOOTS=1` (기본값).

## 3. 실행

```bash
GUEST_RUN_ACK=1 ./bin/dev-session.v2.sh start --guest --label rd4b-1
```

- 이 명령은 **승인된 부팅 1회를 소비**한다.
- 실패 시 **재실행하지 않는다**. 결과를 보고한다.

## 4. 관측 항목

| # | 항목 | 근거 |
|---|---|---|
| 1 | `RD4_HARNESS_RC` | 10 = 상한 도달 / 11 = 비정상 / 0 = 정상 |
| 2 | `stop-reason` | `TIME_CAP_REACHED_BY_TIMEOUT` 여부 |
| 3 | 경과 시간 | `RD4_STARTED_AT` → `RD4_FINISHED_AT` |
| 4 | **300 s 초과 여부** | **핵심 질문 Q1** |
| 5 | 회수 프레임 수 | 5장이면 기존과 동일. 늘어나면 Q2 신호. |
| 6 | `observer-result.txt` | `A_DEVELOPMENT` / `F*` 판정 |
| 7 | cleanup 후 잔류 | emulator=0, fuse2fs=0, mount=0 |
| 8 | `workspace.ext4` 제거 | 디스크 회수 확인 |

### 동일 Guest 지속성 판정 기준 (승인 §6)

**단일 PID 일치만으로 재부팅이 없었다고 확정하지 않는다.** 다음 **복수 근거**를 함께 본다:

- `INNER_EMU_PID` (하네스 로그)
- 부팅 이후 경과 시간의 단조 증가
- `observer-end` 시각과 하네스 종료 시각의 일관성
- **`boot_id` 는 미검증** — API 17 에서 사용 가능 여부를 먼저 확인해야 한다.
  사용 불가면 위 3개로만 판정하고 **한계를 보고서에 명시**한다.

## 5. 성공/실패 판정

| 결과 | 판정 |
|---|---|
| 300 s 초과 + 프레임 5장 + 잔류 0 | **Q1 충족**. 단 `PERSISTENT_DEV_SESSION` 은 여전히 `NOT_AVAILABLE`. |
| 300 s 초과 + 프레임 정지 | `OBSERVER_COMPLETED_EARLY` — 관측 계층 한계 확인 |
| 271 s 에서 `rc=124` | **상한 포화**. 600 이 적용됐는지 먼저 확인 (정책 미전달 의심). |
| 잔류 ≠ 0 | **실패**. 원인 조사 전 재실행 금지. |
| `rc=43` | emulator argv 거부. Guest **미시작** → 부팅 예산 소비로 계산하지 않음. |

## 6. 하지 않는 것

- 자동 재시험, 2회차 실행.
- `CAP_SESSION=1800` 장기 안정성 시험 (승인 §6 에서 제외).
- APK 재설치 반복 (RD-5).
- 실시간 화면 스트리밍.
- 실차 연결.

## 7. 실패 시 복귀

v1 경로는 **무변경 보존**되어 있다.

```bash
./bin/dev-session.v1.sh doctor
./bin/dev-session.v1.sh start --guest   # RD-3 방식
```

`doctor` 가 23/23 (v1) / 10개 범주 (v2) PASS 면 복귀 가능하다.
