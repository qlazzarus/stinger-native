#!/bin/bash
# RD-4A / EXP-20261211-51 — 독립 Generic Android 개발 세션 (수명·정책 계층)
#
# 승인 범위 (RD-4A §2·§3·§4·§8):
#   1. 기존 연구용 하네스(run-boot-trace.v11.7.sh)는 **호출만** 한다. 수정하지 않는다.
#   2. v11.7 의 수명 제어(timeout/CAP)와 격리 보호(--unshare-all/--die-with-parent)를
#      제거·우회하지 않는다. 이 스크립트는 그 위에 **정책 계층**만 얹는다.
#   3. 부모 프로세스 교체로 수명 제한을 바꾸지 않는다 (승인 §2 제외 항목).
#   4. 임의 명령 통로가 아니다 — action 화이트리스트(아래 ACTIONS).
#   5. fail-closed — 기본 MOCK(Guest 0회). 실제 Guest 는 2단 게이트 통과 시에만.
#   6. 세션은 dev-env/sessions-v2/ 에만 쓴다 (연구 증거와 분리).
#
# 세션 지속성에 대한 명시 (승인 §2 — 가정하지 말라는 지시):
#   v11.7 전체 호출 1회 = Guest 부팅 1회 = observer 고정 시퀀스 1회다.
#   한 부팅 안에서 **복수 요청**을 처리하려면 내부 INNER_TARGET 을 바꿔야 하는데
#   그것은 v11.7 수정이고, 부모 프로세스 교체 방식은 승인 §2 에서 제외됐다.
#   (또한 adb 서버는 샌드박스 netns 안에만 있어 host 요청이 도달하지 못한다 — EXP-35)
#   따라서 이 스크립트는 PERSISTENT_DEV_SESSION 을 **제공하지 않는다**.
#   부팅 1회당 회수 프레임은 최대 5장(단계별)이며, 새 프레임이 필요하면 새 세션이다.
#   이 사실을 매 세션 session.env 에 PERSISTENCE=NOT_AVAILABLE 로 기록한다.
#
# 사용:
#   ./dev-session.v2.sh doctor                     # 실행 전 점검 (Guest 0회)
#   ./dev-session.v2.sh start [--label N]          # MOCK 세션 (Guest 0회)
#   ./dev-session.v2.sh start --guest              # 실제 Guest (2단 게이트 필요)
#   ./dev-session.v2.sh status  <sdir>             # 읽기 전용 요약
#   ./dev-session.v2.sh shot    <sdir> [--extract D]  # 회수 프레임 확인 (Guest 0회)
#   ./dev-session.v2.sh stop    <sdir>             # 명시적 종료 (수명 관리)
#   ./dev-session.v2.sh cleanup <sdir>             # 잔류 정리
set -uo pipefail

readonly DEV_ENV_ROOT="/home/yeppyshiba/stinger-native-analysis/dev-env"
readonly HARNESS="/home/yeppyshiba/stinger-native-analysis/research/api17-avn-shell-v1-20261211/scripts/run-boot-trace.v11.7.sh"
readonly HARNESS_SHA256_EXPECT="627f67d1ad52885498b5a7bc2286c7080e53dcbf9e028fd7a6baa37838fa151b"
readonly APK_DIR="$DEV_ENV_ROOT/apk-ro"
readonly APK_NAME="avn-shell.apk"
readonly APK_SHA256_EXPECT="903fe5417508cb854fdb812dbb2e7a4a23a7a60eac0fd8a10ce7f6f63fa09a43"
readonly APK_BYTES_EXPECT="29510"
readonly SESSIONS="$DEV_ENV_ROOT/sessions-v2"
readonly LOCK="$SESSIONS/.active"

# ---- 실행 정책 (승인 §2 "명시적인 실행 정책과 종료 책임") ----
# V-1R 성공 실행과 동일값. RD-4B 에서 상향 여부를 별도 승인받는다.
readonly POLICY_VERSION="1"
readonly POL_CAP_TOTAL="300"
readonly POL_CAP_GUEST="270"
readonly POL_CAP_REQ="60"          # 예약값 — 요청 계층 미구현이라 현재 미사용
readonly POL_CAP_IDLE="300"        # 예약값 — 동일
readonly POL_MAX_SESSIONS="1"
readonly POL_PERSISTENCE="NOT_AVAILABLE"
readonly POL_TERMINATION_OWNER="harness"   # 정상 종료는 하네스가 소유. v2 는 검증·보완만.

# observer/F 블록 값 — v1 과 동일 (V-1R 실측). 신규 기능 아님, 재사용.
readonly CFG_EXTRA_QEMU_ARGS="-cpu cortex-a8"
readonly CFG_TG_SKIN_WH="800x480"
readonly CFG_OBS_TAP_X="88"
readonly CFG_OBS_TAP_Y="157"
readonly CFG_OBS_WAIT_DEVICE="120"
readonly CFG_OBS_BOOT_POLL="60"
readonly CFG_OBS_APPID="org.stingerresearch.avn"
readonly CFG_OBS_DST="/data/local/tmp/avn.apk"
readonly CFG_OBS_ACTIVITY="org.stingerresearch.avn/.ui.AvnLauncherActivity"

# 회수 프레임의 단계 의미 — observer 가 남기는 고정 순서.
readonly -a FRAME_ORDER=(before app ui-before ui-after after)
frame_meaning() {
  case "$1" in
    before)    echo "부팅 직후 (앱 설치 전)" ;;
    app)       echo "앱 실행 직후" ;;
    ui-before) echo "UI 탭 직전 기준 프레임" ;;
    ui-after)  echo "UI 탭 직후 프레임" ;;
    after)     echo "정리(uninstall) 후" ;;
    *)         echo "알 수 없는 단계" ;;
  esac
}

say()  { echo "[dev-session.v2] $*"; }
fail() { echo "[dev-session.v2] ERROR: $*" >&2; exit 1; }

# ---------------------------------------------------------------- 잔류 판정
# pgrep -f 는 자기 부모를 매치하므로 /proc/<pid>/exe basename 으로만 판정한다.
count_exec() {
  local n=0 p e
  for p in /proc/[0-9]*; do
    [ -e "$p/exe" ] || continue
    e="$(readlink -f "$p/exe" 2>/dev/null)" || continue
    [ "${e##*/}" = "$1" ] && n=$((n+1))
  done
  echo "$n"
}
count_fuse_mounts() {
  local n
  n="$(mount 2>/dev/null | grep -c 'fuse2fs')"
  echo "${n:-0}" | tr -d '[:space:]'
}
# 파일 크기 — 대상은 BC250(Linux, GNU coreutils)이지만 로컬 점검에서도 동작하도록
# 두 형식을 모두 지원한다. 실패 시 빈 문자열.
fsize() {
  stat -c %s "$1" 2>/dev/null || stat -f %z "$1" 2>/dev/null || echo ""
}
count_guest_sessions() { # 실제 Guest 를 소비한 세션 수 (부팅 예산 계산용)
  local n=0 d
  [ -d "$SESSIONS" ] || { echo 0; return 0; }
  for d in "$SESSIONS"/*/; do
    [ -f "${d}session.env" ] || continue
    grep -qx 'RD4_MODE=REAL_GUEST' "${d}session.env" 2>/dev/null && n=$((n+1))
  done
  echo "$n"
}
active_session() { # 살아있는 세션이 있으면 그 디렉터리를 출력
  [ -f "$LOCK" ] || return 1
  local sdir pid
  sdir="$(sed -n 's/^SESSION_DIR=//p' "$LOCK" 2>/dev/null)"
  pid="$(sed -n 's/^OWNER_PID=//p' "$LOCK" 2>/dev/null)"
  [ -n "$sdir" ] && [ -n "$pid" ] || return 1
  kill -0 "$pid" 2>/dev/null || return 1
  echo "$sdir"
}

# ---------------------------------------------------------------- 실행 전 점검
# 승인 §5 의 10개 항목을 순서대로 검사한다. 읽기 전용 — Guest 를 시작하지 않는다.
doctor() {
  local rc=0
  chk() {
    if [ "$1" = ok ]; then printf '  [ OK ] %-32s %s\n' "$2" "${3:-}"
    else printf '  [FAIL] %-32s %s\n' "$2" "${3:-}"; rc=1; fi
  }
  note() { printf '  [note] %-32s %s\n' "$1" "${2:-}"; }

  say "실행 전 점검 (읽기 전용, Guest 미실행)"
  echo "  --- 1. 스크립트 문법 ---"
  # 자기 자신과 v1 을 bash -n 으로 검사한다. 실행하지 않으므로 부작용 없음.
  if bash -n "${BASH_SOURCE[0]}" 2>/dev/null; then chk ok "syntax_self" "bash -n"
  else chk fail "syntax_self" "문법 오류"; fi
  if [ -f "$DEV_ENV_ROOT/bin/dev-session.v1.sh" ]; then
    if bash -n "$DEV_ENV_ROOT/bin/dev-session.v1.sh" 2>/dev/null; then
      chk ok "syntax_v1_preserved" "bash -n"
    else chk fail "syntax_v1_preserved" "v1 문법 오류 — 복귀 경로 손상"; fi
  else chk fail "syntax_v1_preserved" "v1 없음 — 롤백 경로 상실"; fi

  echo "  --- 2. 기존 성공 자산 무결성 (§7 동결) ---"
  if [ -f "$HARNESS" ]; then
    local h_sha
    h_sha="$(sha256sum "$HARNESS" 2>/dev/null | cut -d' ' -f1 | tr -d '[:space:]')"
    [ "$h_sha" = "$HARNESS_SHA256_EXPECT" ] && chk ok "harness_frozen" "627f67d1…" \
      || chk fail "harness_frozen" "기대 627f67d1… 실제 ${h_sha:0:8}…"
  else chk fail "harness_frozen" "없음"; fi

  local v16="/home/yeppyshiba/stinger-native-analysis/research/api17-boot-trace-20261208/scripts/run-boot-trace.v11.6.sh"
  if [ -f "$v16" ]; then
    local s16; s16="$(sha256sum "$v16" 2>/dev/null | cut -d' ' -f1 | tr -d '[:space:]')"
    [ "$s16" = "766a8f9724ab1ec6c389ed2f845a71925ba950bac30966c14784738f3c0fb3fa" ] \
      && chk ok "v11_6_frozen" "766a8f97…" || chk fail "v11_6_frozen" "해시 불일치"
  else chk fail "v11_6_frozen" "$v16 없음"; fi

  local apk="$APK_DIR/$APK_NAME"
  if [ -f "$apk" ]; then
    local a_sha a_bytes
    a_sha="$(sha256sum "$apk" 2>/dev/null | cut -d' ' -f1 | tr -d '[:space:]')"
    a_bytes="$(fsize "$apk" | tr -d '[:space:]')"
    [ "$a_sha" = "$APK_SHA256_EXPECT" ] && chk ok "apk_sha256" "${a_sha:0:8}…" \
      || chk fail "apk_sha256" "기대 ${APK_SHA256_EXPECT:0:8}… 실제 ${a_sha:0:8}…"
    [ "$a_bytes" = "$APK_BYTES_EXPECT" ] && chk ok "apk_bytes" "$a_bytes" \
      || chk fail "apk_bytes" "기대 $APK_BYTES_EXPECT 실제 ${a_bytes:-?}"
    [ -w "$apk" ] && chk fail "apk_readonly" "쓰기 가능 — 444 필요" || chk ok "apk_readonly" "444"
  else chk fail "apk_sha256" "$apk 없음"; fi

  # 기존 실행 증거 디렉터리 (개수만 확인 — 재해시 반복은 §5 금지).
  local ev; ev="$(dirname "$HARNESS")/../evidence"
  if [ -d "$ev" ]; then
    chk ok "evidence_dir_intact" "$(ls -d "$ev"/run-* 2>/dev/null | wc -l) run dirs"
  else chk fail "evidence_dir_intact" "$ev 없음"; fi

  echo "  --- 3. 작업공간 분리 (§3) ---"
  if [ -d "$SESSIONS" ]; then chk ok "sessions_v2_dir" "$SESSIONS"
  else chk fail "sessions_v2_dir" "$SESSIONS 없음"; fi
  case "$SESSIONS" in
    */evidence/*|*/research/*) chk fail "sessions_not_in_evidence" "증거 경로와 중첩" ;;
    *) chk ok "sessions_not_in_evidence" "dev-env 하위" ;;
  esac
  case "$SESSIONS" in
    */sessions-v2) chk ok "sessions_v1_untouched" "sessions/ 와 분리" ;;
    *) chk fail "sessions_v1_untouched" "sessions-v2 아님" ;;
  esac

  echo "  --- 4. 세션 중복 실행 방지 (§5) ---"
  if active_session >/dev/null 2>&1; then
    chk fail "no_active_session" "진행 중: $(active_session)"
  else chk ok "no_active_session" "잠금 없음"; fi
  note "guest_sessions_consumed" "$(count_guest_sessions) / 예산 ${RD4_MAX_BOOTS:-1}"

  echo "  --- 5. 명시적 시간 제한 (§5) ---"
  if [ "$POL_CAP_GUEST" -le "$POL_CAP_TOTAL" ]; then
    chk ok "cap_order" "GUEST=$POL_CAP_GUEST <= TOTAL=$POL_CAP_TOTAL"
  else chk fail "cap_order" "GUEST > TOTAL"; fi
  case "$POL_CAP_TOTAL$POL_CAP_GUEST" in
    ''|*[!0-9]*) chk fail "cap_numeric" "비수치" ;;
    *) chk ok "cap_numeric" "정수" ;;
  esac
  note "cap_saturation_risk" "GUEST=$POL_CAP_GUEST — RD-3 실측 271 s 는 270 상한 포화였다"

  echo "  --- 6. 종료·정리 정책 (§2·§5) ---"
  chk ok "termination_owner" "$POL_TERMINATION_OWNER (v2 는 검증·보완만)"
  chk ok "persistence_policy" "$POL_PERSISTENCE (명시적 미제공)"
  command -v fusermount3 >/dev/null 2>&1 && chk ok "fusermount3_present" "" \
    || chk fail "fusermount3_present" "없음"

  echo "  --- 7. Host 사용자 홈 변경 방지 (§5) ---"
  # 승인 §5 는 "Host 사용자 홈 변경 방지"를 요구한다. 세션 경로 자체가 프로젝트
  # 루트 하위라 HOME 하위인 것은 정상이다. 검사해야 하는 것은 **v2 가 HOME 내부의
  # 다른 경로에 쓰지 않는가** 이므로, HOME 직계 설정 디렉터리와의 충돌만 본다.
  # (예: ~/.config, ~/.local, ~/.android, ~/.ssh 에 세션을 만들면 안 된다.)
  local d bad=0
  for d in "$HOME/.config" "$HOME/.local" "$HOME/.android" "$HOME/.ssh" "$HOME/.cache"; do
    case "$SESSIONS" in
      "$d"/*) bad=1; chk fail "sessions_avoid_home_cfg" "$d 하위" ;;
    esac
  done
  [ "$bad" = 0 ] && chk ok "sessions_avoid_home_cfg" "HOME 설정 디렉터리와 무관"
  # 프로젝트 루트 하위인지 — HOME 전체가 아니라 **허용된 프로젝트 루트** 하위여야 한다.
  case "$SESSIONS" in
    /home/yeppyshiba/stinger-native-analysis/dev-env/*) chk ok "sessions_in_project_root" "dev-env 하위" ;;
    *) chk fail "sessions_in_project_root" "프로젝트 루트 밖: $SESSIONS" ;;
  esac
  if [ -n "${XDG_CONFIG_HOME:-}" ]; then
    case "$SESSIONS" in
      "$XDG_CONFIG_HOME"/*) chk fail "sessions_outside_xdg" "XDG 하위" ;;
      *) chk ok "sessions_outside_xdg" "XDG 밖" ;;
    esac
  else chk ok "sessions_outside_xdg" "XDG 미설정"; fi

  echo "  --- 8. 잔류물 (없어야 정상) ---"
  local n_emu n_fuse n_mnt
  n_emu="$(count_exec 'emulator64-arm')"
  n_fuse="$(count_exec 'fuse2fs')"
  n_mnt="$(count_fuse_mounts)"
  [ "${n_emu:-0}" -eq 0 ]  && chk ok "no_emulator_running" "0" || chk fail "no_emulator_running" "$n_emu"
  [ "${n_fuse:-0}" -eq 0 ] && chk ok "no_fuse2fs_running" "0"  || chk fail "no_fuse2fs_running" "$n_fuse"
  [ "${n_mnt:-0}" -eq 0 ]  && chk ok "no_fuse_mount" "0"       || chk fail "no_fuse_mount" "$n_mnt"

  echo "  --- 9. 격리 전제 ---"
  command -v bwrap >/dev/null 2>&1 && chk ok "bwrap_present" "" || chk fail "bwrap_present" "없음"
  command -v fuse2fs >/dev/null 2>&1 && chk ok "fuse2fs_present" "" || chk fail "fuse2fs_present" "없음"
  command -v systemd-run >/dev/null 2>&1 && chk ok "systemd_run_present" "" || chk fail "systemd_run_present" "없음"
  if [ -e /dev/kvm ]; then chk fail "no_kvm_expected" "/dev/kvm 존재 — 격리 전제 위반"
  else chk ok "no_kvm_expected" "부재 확인"; fi

  echo "  --- 10. Guest 실행 게이트 (§5) ---"
  if [ "${GUEST_RUN_ACK:-0}" = "1" ]; then
    note "guest_gate_state" "ACK 설정됨 — start --guest 사용 가능"
  else chk ok "guest_gate_closed" "ACK 미설정 → Guest 0회 보장"; fi
  note "boot_budget_env" "RD4_MAX_BOOTS=${RD4_MAX_BOOTS:-1}"

  echo
  if [ "$rc" -eq 0 ]; then say "점검 결과: PASS"; else say "점검 결과: FAIL — 실행 금지"; fi
  return "$rc"
}

# ------------------------------------------------------------------ 세션 시작
start() {
  local label="session" guest=0 tap=1
  while [ $# -gt 0 ]; do
    case "$1" in
      --label)  label="${2:-session}"; shift 2 ;;
      --guest)  guest=1; shift ;;
      --no-tap) tap=0; shift ;;
      *) fail "알 수 없는 옵션: $1 (허용: --label, --guest, --no-tap)" ;;
    esac
  done

  # 경로 탈출 구조적 차단 — 라벨은 디렉터리 이름 일부다.
  case "$label" in
    *[!A-Za-z0-9._-]*) fail "라벨 허용 문자 위반: '$label'" ;;
    *..*)              fail "라벨에 '..' 불가" ;;
  esac

  # ---- 게이트 1: 세션 중복 실행 방지 (§5) ----
  if active_session >/dev/null 2>&1; then
    fail "이미 진행 중인 세션이 있다: $(active_session) — stop 후 재시도"
  fi
  # 오래된 잠금(소유자 사망)은 여기서 정리된다.
  [ -f "$LOCK" ] && rm -f "$LOCK"

  # ---- 게이트 2: Guest 실행 2단 승인 (§5·§8) ----
  local mode="MOCK"
  if [ "$guest" = 1 ]; then
    mode="REAL_GUEST"
    if [ "${GUEST_RUN_ACK:-0}" != "1" ]; then
      say "거부: --guest 는 GUEST_RUN_ACK=1 을 함께 요구한다 (게이트 1/2)."
      return 40
    fi
    # 부팅 예산: 승인된 횟수를 넘기면 실행하지 않는다 (자동 재시험 금지 §6).
    local max_boots="${RD4_MAX_BOOTS:-1}"
    case "$max_boots" in ''|*[!0-9]*) fail "RD4_MAX_BOOTS 비수치: '$max_boots'" ;; esac
    local used; used="$(count_guest_sessions)"
    if [ "$used" -ge "$max_boots" ]; then
      say "거부: Guest 부팅 예산 소진 ($used/$max_boots) — 자동 재시험하지 않는다 (§6)."
      return 40
    fi
    say "게이트 통과: Guest 부팅 $((used+1))/$max_boots 를 소비한다."
  fi

  # ---- 실행 전 점검을 먼저 통과해야 한다 (fail-closed) ----
  say "== 실행 전 점검 =="
  if ! doctor; then
    say "거부: 실행 전 점검 실패 — 세션 디렉터리도 만들지 않는다."
    return 40
  fi

  local sid sdir
  sid="$(date +%Y%m%d-%H%M%S)-$label"
  sdir="$SESSIONS/$sid"
  [ -e "$sdir" ] && fail "세션 디렉터리 이미 존재: $sdir"
  mkdir -p "$sdir/logs" || fail "세션 디렉터리 생성 실패: $sdir"

  {
    echo "RD4_SESSION_ID=$sid"
    echo "RD4_SESSION_DIR=$sdir"
    echo "RD4_MODE=$mode"
    echo "RD4_POLICY_VERSION=$POLICY_VERSION"
    echo "RD4_STARTED_AT=$(date -Is)"
    echo "RD4_HARNESS=$HARNESS"
    echo "RD4_HARNESS_SHA256=$HARNESS_SHA256_EXPECT"
    echo "RD4_APK=$APK_DIR/$APK_NAME"
    echo "RD4_APK_SHA256=$APK_SHA256_EXPECT"
    echo "RD4_CAP_TOTAL=$POL_CAP_TOTAL"
    echo "RD4_CAP_GUEST=$POL_CAP_GUEST"
    echo "RD4_CAP_REQ=$POL_CAP_REQ (reserved)"
    echo "RD4_CAP_IDLE=$POL_CAP_IDLE (reserved)"
    echo "RD4_PERSISTENCE=$POL_PERSISTENCE"
    echo "RD4_TERMINATION_OWNER=$POL_TERMINATION_OWNER"
    echo "RD4_OBS_TAP=$tap"
    echo "RD4_GUEST_RUN_ACK=${GUEST_RUN_ACK:-0}"
    echo "RD4_OWNER_PID=$$"
  } > "$sdir/session.env"

  # 잠금 — 세션 중복 실행을 구조적으로 막는다 (start 종료 시 해제).
  {
    echo "SESSION_DIR=$sdir"
    echo "OWNER_PID=$$"
  } > "$LOCK" 2>/dev/null || say "경고: 잠금 파일 생성 실패 (진행은 계속)"

  say "세션: $sid (모드 $mode, 지속성 $POL_PERSISTENCE)"
  say "디렉터리: $sdir"

  # v11.7 호출 — 수정 없음. rundir 만 이 세션 디렉터리로 준다.
  # 수명 제어(timeout/CAP)·격리(--unshare-all/--die-with-parent)는 v11.7 소유.
  local -a henv=(
    "CAP_TOTAL=$POL_CAP_TOTAL"
    "CAP_GUEST=$POL_CAP_GUEST"
    "EXTRA_QEMU_ARGS=$CFG_EXTRA_QEMU_ARGS"
    "TRACE_ITEMS="
    "TG_SKIN=1"
    "TG_SKIN_WH=$CFG_TG_SKIN_WH"
    "OBSERVE=1"
    "OBS_WAIT_DEVICE=$CFG_OBS_WAIT_DEVICE"
    "OBS_BOOT_POLL=$CFG_OBS_BOOT_POLL"
    "OBS_TAP_IN_F=$tap"
    "OBS_TAP_X=$CFG_OBS_TAP_X"
    "OBS_TAP_Y=$CFG_OBS_TAP_Y"
    "OBS_APPID=$CFG_OBS_APPID"
    "OBS_DST=$CFG_OBS_DST"
    "OBS_ACTIVITY=$CFG_OBS_ACTIVITY"
    "APK_DIR=$APK_DIR"
    "APK_NAME=$APK_NAME"
    "APK_SHA256_EXPECT=$APK_SHA256_EXPECT"
    "OBS_APK_BUDGET=50"
  )
  if [ "$mode" = "MOCK" ]; then
    henv+=("MOCK=1")
    say "MOCK 모드: 실제 에뮬레이터를 시작하지 않는다 (Guest 0회)."
  else
    henv+=("GUEST_RUN_ACK=1")
    say "REAL_GUEST 모드: 승인된 Guest 부팅 1회를 소비한다."
  fi

  say "== 하네스 호출 (v11.7, 수정 없음) =="
  (
    cd "$sdir" || exit 40
    env "${henv[@]}" bash "$HARNESS" "$sdir"
  ) >> "$sdir/logs/dev-session-v2.log" 2>&1
  local hrc=$?

  echo "RD4_HARNESS_RC=$hrc" >> "$sdir/session.env"
  echo "RD4_FINISHED_AT=$(date -Is)" >> "$sdir/session.env"
  [ -f "$LOCK" ] && rm -f "$LOCK"
  say "하네스 종료 코드: $hrc"
  case "$hrc" in
    0)  say "세션 정상 종료 (guest rc=0)" ;;
    10) say "시간 상한 도달 — Guest rc=124 (설계된 상한, 회귀 아님)" ;;
    11) say "Guest 비정상 종료 — status 로 확인" ;;
    20) say "Host 정지 조건" ;;
    30) say "신호 종료" ;;
    40) say "사전 점검 실패 — Guest 미실행" ;;
    41) say "입력 해시 불일치 — 조사 필요" ;;
    42) say "trace 상한 초과" ;;
    43) say "emulator argv 거부 — Guest 미시작" ;;
    *)  say "비정상 종료 ($hrc)" ;;
  esac

  status "$sdir"
  return "$hrc"
}

# ------------------------------------------------------------------ 상태 확인
status() {
  local sdir="${1:-}"
  [ -n "$sdir" ] || fail "사용법: status <sdir>"
  [ -d "$sdir" ] || fail "세션 디렉터리 없음: $sdir"

  say "세션 상태: $sdir"
  if [ -f "$sdir/session.env" ]; then sed 's/^/  /' "$sdir/session.env"
  else say "  (session.env 없음)"; fi

  echo "  --- 회수 프레임 ---"
  local obs="$sdir/logs/obs" n=0 f
  if [ -d "$obs" ]; then
    for f in "${FRAME_ORDER[@]}"; do
      if [ -s "$obs/shot-$f.png" ]; then
        printf '    %-12s %7s B  %s\n' "shot-$f" "$(fsize "$obs/shot-$f.png")" "$(frame_meaning "$f")"
        n=$((n+1))
      fi
    done
    printf '    총 %d / %d 장\n' "$n" "${#FRAME_ORDER[@]}"
  else
    say "    없음 (logs/obs 미존재)"
  fi

  if [ -f "$obs/observer-result.txt" ]; then
    echo "  --- observer 핵심 판정 ---"
    grep -E '^(A_DEVELOPMENT|F[0-9]+_)' "$obs/observer-result.txt" 2>/dev/null \
      | grep -E 'apk|DEVELOPMENT|screencap|tap|focus|action|png_delta' | head -14 | sed 's/^/    /'
  fi
  if [ -f "$sdir/logs/stop-reason" ]; then
    say "  stop-reason: $(cat "$sdir/logs/stop-reason" 2>/dev/null)"
  fi

  echo "  --- 정책 ---"
  say "    persistence=$POL_PERSISTENCE (동일 부팅 복수 요청 미제공)"
  say "    termination_owner=$POL_TERMINATION_OWNER"

  echo "  --- 잔류물 ---"
  local n_emu n_fuse n_mnt
  n_emu="$(count_exec 'emulator64-arm')"
  n_fuse="$(count_exec 'fuse2fs')"
  n_mnt="$(count_fuse_mounts)"
  say "    emulator=$n_emu fuse2fs=$n_fuse fuse_mount=$n_mnt"
  [ "${n_emu:-0}" -eq 0 ] && [ "${n_fuse:-0}" -eq 0 ] && [ "${n_mnt:-0}" -eq 0 ] \
    && say "    잔류물 없음 (정상)" || say "    잔류물 있음 — stop 또는 cleanup 실행"
  return 0
}


# ------------------------------------------- 회수 프레임 확인 (Guest 0회)
# shot 은 새 화면을 만들지 않는다. 이미 회수된 프레임을 검사·전달만 한다.
# 동일 부팅 복수 요청이 없으므로(PERSISTENCE=NOT_AVAILABLE) 프레임은 세션당 최대 5장이다.
shot() {
  local sdir="" out=""
  while [ $# -gt 0 ]; do
    case "$1" in
      --extract) out="${2:-}"; shift 2 ;;
      -*) fail "알 수 없는 옵션: $1" ;;
      *) sdir="$1"; shift ;;
    esac
  done
  [ -n "$sdir" ] || fail "사용법: shot <sdir> [--extract DIR]"
  [ -d "$sdir" ] || fail "세션 디렉터리 없음: $sdir"

  local obs="$sdir/logs/obs"
  [ -d "$obs" ] || fail "회수된 프레임 없음: $obs (MOCK 세션이거나 미완료)"

  if [ -n "$out" ]; then
    mkdir -p "$out" || fail "출력 디렉터리 생성 실패: $out"
    case "$out" in
      "$sdir"/*) fail "'--extract' 가 세션 디렉터리 내부다: $out" ;;
    esac
  fi

  say "회수 프레임: $obs"
  local f png n=0 bad=0 sig
  for f in "${FRAME_ORDER[@]}"; do
    png="$obs/shot-$f.png"
    [ -s "$png" ] || { printf '  [ -- ] %-12s %s\n' "shot-$f" "없음"; continue; }
    # PNG 시그니처 확인 — 잘린 파일을 화면 증거로 오인하지 않게 한다.
    sig="$(od -An -tx1 -N8 "$png" 2>/dev/null | tr -d ' \n')"
    if [ "$sig" = "89504e470d0a1a0a" ]; then
      printf '  [ OK ] %-12s %7s B  %s\n' "shot-$f" "$(fsize "$png")" "$(frame_meaning "$f")"
      n=$((n+1))
      [ -n "$out" ] && cp -f "$png" "$out/" 2>/dev/null
    else
      printf '  [BAD ] %-12s %s\n' "shot-$f" "PNG 시그니처 불일치"
      bad=$((bad+1))
    fi
  done
  say "유효 프레임 $n / ${#FRAME_ORDER[@]} (불량 $bad)"
  [ -n "$out" ] && say "전달 위치: $out"
  say "참고: 새 화면이 필요하면 새 세션이 필요하다 (동일 부팅 복수 요청 미제공)."
  { [ "$bad" -eq 0 ] && [ "$n" -gt 0 ]; } && return 0 || return 1
}

# --------------------------------------------- 단일 UI 탭 결과 확인 (읽기 전용)
# tap 은 **입력을 보내지 않는다**. 세션 중 observer 가 수행한 탭 1회의 결과를 읽는다.
# 임의 좌표 입력 통로를 만들지 않기 위한 구조적 제한이다 (승인 §4).
tap() {
  local sdir="${1:-}"
  [ -n "$sdir" ] || fail "사용법: tap <sdir>"
  [ -d "$sdir" ] || fail "세션 디렉터리 없음: $sdir"

  local res="$sdir/logs/obs/observer-result.txt"
  say "세션의 단일 UI 탭 결과: $sdir"
  if [ ! -f "$res" ]; then
    say "  observer 결과 없음 (MOCK 세션이거나 탭 미실행)"
    say "  정책: v2 는 임의 탭을 보내지 않는다. 탭은 observer F 블록 1회뿐이다."
    return 1
  fi
  grep -E '^(F2[0-9]_|F3[0-9]_|F_ui|OBS_TAP)' "$res" 2>/dev/null | sed 's/^/  /' || true
  say "  정책: 좌표는 세션 시작 시 고정($CFG_OBS_TAP_X,$CFG_OBS_TAP_Y), 사후 변경 불가."
  return 0
}

# -------------------------------------------------------- 세션/하네스 정밀 추적
# 이름·정규식 전역 sweep 을 쓰지 않는다 (v11.7 DEFECT 18 선례).
# argv 에 **이 세션 디렉터리**를 온전한 원소로 담고, argv 원소 basename 이 harness 인
# 프로세스만 대상으로 한다.
harness_pids_for_session() {
  local sdir="${1:-}" pid a hit is_h
  [ -n "$sdir" ] || return 0
  for pid in $(ls /proc 2>/dev/null | grep -E '^[0-9]+$'); do
    [ -r "/proc/$pid/cmdline" ] || continue
    hit=0; is_h=0
    while IFS= read -r -d '' a; do
      case "${a##*/}" in run-boot-trace.v11.*) is_h=1 ;; esac
      [ "$a" = "$sdir" ] && hit=1
    done < "/proc/$pid/cmdline" 2>/dev/null
    [ "$is_h" = 1 ] && [ "$hit" = 1 ] && echo "$pid"
  done
}

# ------------------------------------------------------------------ 명시적 종료
# v11.7 은 INT/TERM 트랩에서 스스로 cleanup 하고 stop-reason=SIGNAL 로 남긴다.
# 즉 **정리 책임은 계속 하네스 소유**이며, v2 는 종료 신호 전달과 검증만 한다.
stop() {
  local sdir="${1:-}"
  [ -n "$sdir" ] || fail "사용법: stop <sdir>"
  [ -d "$sdir" ] || fail "세션 디렉터리 없음: $sdir"

  say "세션 종료 요청: $sdir"
  local pids pid did=0
  pids="$(harness_pids_for_session "$sdir")"
  if [ -n "$pids" ]; then
    say "  추적 하네스 pid: $(echo $pids)"
    for pid in $pids; do kill -TERM "$pid" 2>/dev/null || true; done
    local i
    for i in 1 2 3 4 5 6 7 8 9 10; do
      pids="$(harness_pids_for_session "$sdir")"
      [ -z "$pids" ] && break
      sleep 1
    done
    if [ -n "$pids" ]; then
      say "  TERM 미종료 → KILL: $(echo $pids)"
      for pid in $pids; do kill -KILL "$pid" 2>/dev/null || true; done
    fi
    did=1
  else
    say "  진행 중인 하네스 없음"
  fi

  if [ -f "$LOCK" ]; then
    local lsdir; lsdir="$(sed -n 's/^SESSION_DIR=//p' "$LOCK" 2>/dev/null)"
    [ "$lsdir" = "$sdir" ] && { rm -f "$LOCK"; say "  잠금 해제"; did=1; }
  fi

  echo "RD4_STOPPED_AT=$(date -Is)" >> "$sdir/session.env"
  [ "$did" = 1 ] || say "  종료할 대상 없음"
  cleanup "$sdir"
  return $?
}

# ------------------------------------------------------------------ 잔류 정리
cleanup() {
  local sdir="${1:-}"
  [ -n "$sdir" ] || fail "사용법: cleanup <sdir>"
  [ -d "$sdir" ] || fail "세션 디렉터리 없음: $sdir"

  say "세션 정리: $sdir"
  local did=0

  # 1. 이 세션 workspace.ext4 를 argv 에 담은 fuse2fs 만.
  local ws="$sdir/workspace.ext4" pids="" p
  if [ -f "$ws" ]; then
    for p in /proc/[0-9]*; do
      [ -r "$p/cmdline" ] || continue
      tr '\0' '\n' < "$p/cmdline" 2>/dev/null | grep -qxF "$ws" || continue
      pids="$pids ${p#/proc/}"
    done
    if [ -n "$pids" ]; then
      say "  추적 fuse2fs 종료:$pids"
      for p in $pids; do kill -TERM "$p" 2>/dev/null || true; done
      sleep 1
      for p in $pids; do kill -KILL "$p" 2>/dev/null || true; done
      did=1
    fi
  fi

  # 2. 이 세션 마운트만 lazy unmount.
  local mnt="$sdir/work/mnt"
  if mountpoint -q "$mnt" 2>/dev/null; then
    say "  마운트 해제: $mnt"
    fusermount3 -uz "$mnt" 2>/dev/null || umount -l "$mnt" 2>/dev/null || true
    did=1
  fi

  # 3. user scope — 다른 세션이 살아 있으면 건드리지 않는다 (오살 방지).
  if active_session >/dev/null 2>&1; then
    say "  다른 세션 진행 중 — scope 정리 생략"
  else
    local scopes
    scopes="$(systemctl --user list-units --all --no-legend 'stinger-*' 2>/dev/null | awk '{print $1}' || true)"
    if [ -n "$scopes" ]; then
      say "  user scope 정리: $(echo $scopes)"
      local s
      for s in $scopes; do systemctl --user stop "$s" 2>/dev/null || true; done
      did=1
    fi
  fi

  # 4. 대용량 임시 자산만 제거 — 캡처·로그는 보존.
  if [ -f "$ws" ]; then
    local sz; sz="$(fsize "$ws")"; [ -n "$sz" ] || sz=0
    if mountpoint -q "$mnt" 2>/dev/null; then
      say "  workspace.ext4 는 아직 마운트됨 — 보존"
    else
      say "  workspace.ext4 제거 (${sz} B) — 캡처·로그 보존"
      rm -f "$ws" && did=1
    fi
  fi

  [ "$did" = 1 ] || say "  정리할 잔류물 없음"
  echo "RD4_CLEANED_AT=$(date -Is)" >> "$sdir/session.env"

  local n_emu n_fuse n_mnt
  n_emu="$(count_exec 'emulator64-arm')"
  n_fuse="$(count_exec 'fuse2fs')"
  n_mnt="$(count_fuse_mounts)"
  say "정리 후: emulator=$n_emu fuse2fs=$n_fuse fuse_mount=$n_mnt"
  { [ "${n_emu:-0}" -eq 0 ] && [ "${n_fuse:-0}" -eq 0 ] && [ "${n_mnt:-0}" -eq 0 ]; } && return 0 || return 1
}



# 호출 가능한 동작 화이트리스트 (RD-4A §4). 임의 명령 통로가 아님을 구조로 보장.
# key 는 승인 §4 에 따라 "필요성 미확인" → 구현하지 않는다.
# install 은 RD-5 시험 대상 → APK_HOT_REINSTALL=UNVERIFIED, 여기서 제외.
readonly -a ACTIONS=(start status shot tap stop cleanup doctor help)

usage() {
  cat <<'USAGE'
사용법: dev-session.v2.sh <action> [args]


  start  [--label N] [--guest] [--no-tap]  세션 시작 (기본 MOCK = Guest 0회)
  status <sdir>                            세션 상태 요약 (읽기 전용)
  shot   <sdir> [--extract DIR]            회수 프레임 목록·의미 (Guest 0회)
  tap    <sdir>                            수행된 단일 UI 탭 결과 확인 (읽기 전용)
  stop   <sdir>                            진행 중 세션 종료 + 잔류 정리
  cleanup <sdir>                           잔류 프로세스·마운트·workspace 제거
  doctor                                   실행 전 점검 (부작용 없음)
  help                                     이 도움말

옵션:
  --label N   세션 디렉터리 접미사 (기본: session)
  --guest     실제 Guest 실행. GUEST_RUN_ACK=1 + RD4_MAX_BOOTS 예산 게이트 필요.
  --no-tap    observer 의 단일 UI 탭을 끈다 (OBS_TAP_IN_F=0).

정책 (POLICY_VERSION=1):
  CAP_TOTAL=300 CAP_GUEST=270  PERSISTENCE=NOT_AVAILABLE
  동일 부팅 내 복수 요청은 제공하지 않는다 — v11.7 전체 호출 1회 = 부팅 1회.
USAGE
}

# ------------------------------------------------------------------ dispatch
# 화이트리스트 검사 — 임의 명령이 통과하지 못하게 구조로 막는다 (승인 §4·§8).
main() {
  local action="${1:-help}"; shift || true

  # 1) 화이트리스트를 **가장 먼저** 검사한다 — 허용되지 않은 작업은 다른 조건과
  #    무관하게 거부되어야 한다 (승인 §5 "허용되지 않은 작업 거부").
  local ok=0 a
  for a in "${ACTIONS[@]}"; do [ "$action" = "$a" ] && ok=1 && break; done
  case "$action" in -h|--help) ok=1 ;; esac
  [ "$ok" = 1 ] || fail "허용되지 않는 action: '$action' (허용: ${ACTIONS[*]})"

  [ -n "$SESSIONS" ] || fail "SESSIONS 경로가 비어 있다 — 스크립트 손상"

  # 2) 세션 루트가 필요한 action 만 존재를 요구한다 (doctor/help 는 부작용 없음).
  case "$action" in
    doctor|help|-h|--help) : ;;
    *) [ -d "$SESSIONS" ] || fail "세션 루트 없음: $SESSIONS (mkdir 로 만들 것)" ;;
  esac

  case "$action" in
    doctor)  doctor ;;
    start)   start "$@" ;;
    status)  status "$@" ;;
    shot)    shot "$@" ;;
    tap)     tap "$@" ;;
    stop)    stop "$@" ;;
    cleanup) cleanup "$@" ;;
    help|-h|--help) usage ;;
  esac
}

main "$@"

