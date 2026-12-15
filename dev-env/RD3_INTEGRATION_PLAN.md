# RD-3 통합 검증 계획 (제안 — 승인 대상)

RD-2에서 구현한 `dev-env/bin/dev-session.v1.sh`의 **실제 통합 검증** 계획이다.
**아직 승인되지 않았다.** 이 문서는 승인 요청 근거이며 실행 허가가 아니다.

## 1. 현재 상태

| 항목 | 값 |
|---|---|
| `REMOTE_DEV_ENV_IMPLEMENTATION` | **`MINIMAL_COMPLETE`** (RD-2) |
| `FILE_EXCHANGE_COMPONENTS` | `PARTIALLY_VALIDATED` — 각 요소는 기존 실행에서 검증됨 |
| `FILE_EXCHANGE_INTEGRATION` | **`UNVERIFIED`** — 개발 세션으로 조합 실행한 적 없음 |
| 실행 전 점검 | **PASS 23/23** |
| MOCK 세션 | **rc=0** × 2회, 잔류 0, Guest **0회** |
| 신규 Guest 실행 | **0회** (RD-2 전 기간) |

**RD-2에서 실제로 잡은 결함 3건** (MOCK·doctor가 검출):
1. `pgrep -c` 실패 시 `"0\n0"` → 정수 비교 오류
2. `pgrep -f 'emulator64-arm'` **자기 매치 오탐** → 잔류 0을 1로 보고
3. **`OBS_APPID`/`OBS_DST`/`OBS_ACTIVITY` 누락** → F 블록이 앱을 실행하지 못함

3번은 **RD-3에서 실제 실행했으면 앱 실행 실패로 이어졌을 결함**이다.

## 2. RD-3 목표

**하나의 질문만** 답한다: *개발 세션이 실제 Guest에서 앱 실행 + 화면 회수를 끝까지 수행하는가?*

성능·편의성·장기 안정성은 이번 목표가 아니다.

## 3. 예상 Guest 실행 횟수

| 항목 | 값 |
|---|---|
| **최소** | **1회** |
| **권장 승인** | **2회** (1회 실패 시 재시도 여유) |
| 최대 (승인 상한) | **2회** — 초과 시 중단하고 보고 |

**1회로 충분한 근거**: V-1R이 동일 인자·동일 APK로 성공했고 `OBS_ENV_VERIFY=MATCH`까지
MOCK에서 확인했다. RD-3는 "새 기능 검증"이 아니라 **"조합 검증"** 이다.

**2회를 요청하는 이유**: 세션 스크립트 경유라는 **새 실행 경로**가 유일한 변수다.
경로 문제(예: 상대경로·stdin)로 1회가 무효화될 수 있다.

## 4. 개발 세션 시간 제한

| 항목 | 값 | 근거 |
|---|---|---|
| `CAP_GUEST` | **270 s** | V-1R 실측 유지 |
| `CAP_TOTAL` | **300 s** | V-1R 실측 유지 |
| 세션 1회 벽시계 (승인 상한) | **330 s** | CAP_TOTAL + 정리 여유 30 s |
| **RD-3 전체 상한** | **2회 × 330 s = 660 s (11분)** | 승인 요청치 |

V-1R 실측: 부팅 완료 45.3 s, observer 전 구간이 270 s 안에 종료(`GUEST_EXITED rc=0`).

## 5. 검증 항목 (판정 기준)

각 항목은 **독립 판정**한다. 하나가 실패해도 나머지를 계속 수집한다.

| # | 항목 | 통과 기준 |
|---|---|---|
| 1 | 세션 시작 | `start` rc=0 또는 10 |
| 2 | 실행 전 점검 | 23/23 PASS |
| 3 | APK 인증 | `APK_TRIAL_RESOLVED=1`, 해시 `903fe541…` |
| 4 | observer env 전달 | `OBS_ENV_VERIFY=MATCH`, APPID/DST/ACT 비어 있지 않음 |
| 5 | 부팅 완료 | `sys.boot_completed=1` 관측 |
| 6 | APK 설치 | `F_apk_install_rc=0` (또는 설치 성공 표기) |
| 7 | Activity 시작 | `F27_ui_focus_after`에 `AvnLauncherActivity` 포함 |
| 8 | 화면 캡처 | `screencap_rc=0`, PNG ≥ 2개 |
| 9 | **화면 회수 (FUSE→host)** | `sessions/<id>/logs/obs/shot-*.png` 실제 존재 |
| 10 | **MacBook 도달** | `scp` 로 로컬 회수 성공 |
| 11 | 입력 전달 | `F21_ui_input_tap_rc=0` |
| 12 | 세션 종료 | `cleanup` rc=0, 잔류 0 |
| 13 | 증거 분리 | `research/.../evidence/` **무변경** (75/75 유지) |

**핵심 신규 항목은 9·10**이다 — 이 두 개가 `FILE_EXCHANGE_INTEGRATION`의 실제 판정이다.

## 6. 실행 순서

```bash
# 0) 사전: 동결 자산 해시 재확인 (변경 없음 증명)
sha256sum research/.../scripts/run-boot-trace.v11.7.sh   # 627f67d1…

# 1) 점검
./bin/dev-session.v1.sh doctor                            # 23/23 PASS 기대

# 2) 실제 세션 (1회차)
GUEST_RUN_ACK=1 ./bin/dev-session.v1.sh start --guest --label rd3-1

# 3) 회수 확인
./bin/dev-session.v1.sh status sessions/*rd3-1
scp -P 2222 'bc250:.../sessions/*rd3-1/logs/obs/shot-*.png' ./local/

# 4) 정리
./bin/dev-session.v1.sh cleanup sessions/*rd3-1

# 5) 실패 시에만 2회차
```

## 7. 실패 시 처리

| 실패 지점 | 조치 |
|---|---|
| 점검 실패 | **실행하지 않는다.** 원인 보고 |
| 부팅 실패 | 1회차 소모. 로그 보존 후 2회차 판단 |
| 앱 설치/실행 실패 | V-1R 증거와 **비교**해 회귀 여부 판정 |
| 화면 회수 실패 | `FUSE_MNT/obs` 경로 확인. 소켓 방식으로 **전환하지 않는다** |
| 잔류 발생 | `cleanup` 재실행. 그래도 남으면 즉시 보고 |

**공통**: 2회 소진 후에도 실패하면 **추가 실행 없이** 원인 분석 보고로 종료한다.

## 8. 안전 조건 (승인 §8 준수)

- 격리 경계 **불변** (`--unshare-all` 그대로)
- 하네스 **무수정** (해시 검증으로 강제)
- 외부 ADB 노출 **없음**, 소켓 **미사용**
- 실차 연결 **없음**, `VEHICLE_*=NO_GO` 유지
- 신규 다운로드·패키지·키 **0건**, 비용 **0원**
- commit/push **없음**

## 9. 승인 요청 사항

| 항목 | 요청값 |
|---|---|
| Guest 실행 | **2회** (상한) |
| 전체 시간 상한 | **660 s** |
| 범위 | 위 §5의 13개 항목 |
| 산출물 | 세션 로그 + PNG + 판정표 |

**승인 없이는 `--guest` 실행을 하지 않는다.** (RD-2에서 `GUEST_RUN_ACK` 미설정 유지)
