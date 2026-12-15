# ACTIONS — dev-session.v2.sh 허용 동작 정의

EXP-20261211-51 RD-4A 승인 §4 에 따른 **완전한 동작 목록**이다.
이 문서에 없는 동작은 **구현되지 않았고, 구현해서도 안 된다.**

> **2026-12-11 판정 반영**: `RD4A_STATUS=COMPLETED_WITH_LIMITATIONS`,
> `RD4_PERSISTENCE_OBJECTIVE=NOT_ACHIEVED`, `RD4B_STATUS=DEFERRED`,
> `REMOTE_DEV_ENV_RESEARCH=PAUSED_WITH_LIMITATIONS`.
> 이 문서는 **화이트리스트 계약**으로 보존하며, **동작 추가는 별도 승인** 대상이다.
>
> **`shot`·`tap`은 "기존 증거 조회" 기능이다** — 새 화면을 만들지 않고 입력을 주입하지도 않는다.

## 원칙

1. **화이트리스트 구조** — 스크립트의 `ACTIONS` 배열에 없는 action 은
   다른 조건과 무관하게 `rc=1` 로 거부된다. 검사가 dispatch 보다 먼저 온다.
2. **임의 명령 통로 아님** — 인자는 열거된 action 과 소수의 고정 옵션만 받는다.
   `--shell`, `--exec`, `--cmd` 같은 옵션은 존재하지 않는다.
3. **입력 주입 없음** — `tap` 은 좌표를 받지 않는다. 탭은 observer 가 세션 중
   **1회** 수행하는 고정 좌표(`OBS_TAP_X/Y`)뿐이며, v2 는 그 **결과를 읽기만** 한다.
4. **게스트 조작은 observer 소유** — v2 는 게스트 안에서 명령을 실행하지 않는다.

## 허용 동작

| action | 인자 | 게스트 실행 | 쓰기 | 설명 |
|---|---|---|---|---|
| `doctor` | 없음 | **없음** | 없음 | 실행 전 점검 10개 범주. 부작용 없음. |
| `start` | `--label N` `--guest` `--no-tap` | `--guest` 시 1회 | 세션 디렉터리 | 세션 시작. 기본은 MOCK(Guest 0회). |
| `status` | `<sdir>` | 없음 | 없음 | session.env·프레임·잔류물 요약. |
| `shot` | `<sdir>` `--extract DIR` | 없음 | `DIR` 만 | 회수된 PNG 5장 검사·전달. 새 화면 아님. |
| `tap` | `<sdir>` | 없음 | 없음 | 세션 중 수행된 탭 1회의 결과 조회. |
| `stop` | `<sdir>` | 없음 | 세션 디렉터리 | 진행 세션에 TERM 전달 + 잔류 정리. |
| `cleanup` | `<sdir>` | 없음 | 세션 디렉터리 | 잔류 프로세스·마운트·workspace 제거. |
| `help` | 없음 | 없음 | 없음 | 사용법. |

## 명시적으로 **구현하지 않은** 동작

| 항목 | 이유 |
|---|---|
| `key` | 승인 §4 — "필요성이 확인되지 않으면 구현하지 않는다". |
| `install` / APK 재설치 | 승인 §4 — **RD-5 시험 대상**. `APK_HOT_REINSTALL=UNVERIFIED`. |
| `shell` / `exec` / `cmd` | 승인 §8 — 임의 명령 실행 채널 금지. |
| `tap <x> <y>` | 승인 §4 — UI 조작은 자체 앱 한정·최소. 좌표 입력 통로 미개설. |
| `pull <경로>` | 승인 §8 — 임의 파일 접근 금지. 회수는 `shot` 이 정해진 5장만. |
| `apps` / `about` 화면 전환 | 이번 범위 밖. |
| UNIX Socket 계열 | `UNIX_SOCKET_APPROACH=DEFERRED`. 소켓·리스너 코드 0줄. |
| 실시간 화면 스트리밍 | 목표 아님. `LIVE_REMOTE_DISPLAY=UNVERIFIED`. |

## 종료 코드

| rc | 의미 |
|---|---|
| 0 | 정상 |
| 1 | 인자 오류·미허용 action·경로 오류 |
| 40 | 게이트 거부 (ACK 없음 / 부팅 예산 소진 / 사전 점검 실패) |
| 10 | 하네스: 시간 상한 도달 (Guest `rc=124`) — **설계된 상한** |
| 11 | 하네스: Guest 비정상 종료 |
| 42 / 43 | 하네스: trace 상한 / emulator argv 거부 (Guest 미시작) |

## 보안 불변식 (구현으로 보장)

- 세션 경로는 `dev-env/sessions-v2/` 하위로 고정. 라벨의 `/`, `..` 는 거부.
- `shot --extract` 대상이 세션 디렉터리 내부면 거부.
- 프로세스 정리는 **argv 에 이 세션 경로를 담은 것**만 대상 (`pkill`/정규식 sweep 없음).
- 종료·정리 **책임은 계속 v11.7 하네스 소유**. v2 는 신호 전달과 검증만 한다.
- v11.7 수정 0줄, 격리 플래그(`--unshare-all` / `--ro-bind` / `--die-with-parent`) 불변.
