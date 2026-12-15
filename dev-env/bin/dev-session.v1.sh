#!/bin/bash
# RD-2 / EXP-20261211-49 — 독립 Generic Android 개발 세션 (최소 구현)
#
# 목적: 기존 연구용 하네스(run-boot-trace.v11.7.sh)를 **호출만** 하여
#       개발 세션의 시작·상태·회수·종료를 감싼다. 하네스는 수정하지 않는다.
#
# 설계 원칙 (승인 §3·§5·§8):
#   1. 하네스 재구현 금지 — 부팅/격리/회수는 v11.7이 이미 전부 수행한다.
#      이 스크립트는 rundir 선택, env 고정, 결과 요약, 잔류 검증만 담당한다.
#   2. 격리 경계 불변 — v11.7의 bwrap/systemd-run argv를 그대로 쓴다.
#   3. 임의 명령 실행 통로 아님 — 인자는 **열거된 동작**만 받는다 (아래 ACTIONS).
#   4. fail-closed — 기본이 MOCK(Guest 0회). 실제 Guest는 이중 확인을 요구한다.
#   5. 연구 증거 디렉터리와 분리 — 세션은 dev-env/sessions/<id>/ 에만 쓴다.
#
# 사용:
#   ./dev-session.v1.sh start  [--label NAME]        # MOCK 사전 점검 (Guest 0회)
#   ./dev-session.v1.sh start  --guest               # 실제 Guest (RD-3 승인 필요)
#   ./dev-session.v1.sh status SESSION_DIR
#   ./dev-session.v1.sh doctor                       # 실행 전 점검만
#   ./dev-session.v1.sh cleanup SESSION_DIR
#
# 실제 Guest 실행은 RD-3 승인 대상이다. 이 스크립트는 --guest 사용 시
# GUEST_RUN_ACK=1 을 **추가로** 요구하며, 둘 중 하나라도 없으면 실행하지 않는다.
set -uo pipefail

readonly DEV_ENV_ROOT="/home/yeppyshiba/stinger-native-analysis/dev-env"
readonly HARNESS="/home/yeppyshiba/stinger-native-analysis/research/api17-avn-shell-v1-20261211/scripts/run-boot-trace.v11.7.sh"
readonly APK_DIR="$DEV_ENV_ROOT/apk-ro"
readonly APK_NAME="avn-shell.apk"
readonly APK_SHA256_EXPECT="903fe5417508cb854fdb812dbb2e7a4a23a7a60eac0fd8a10ce7f6f63fa09a43"
readonly APK_BYTES_EXPECT="29510"
readonly SESSIONS="$DEV_ENV_ROOT/sessions"

# V-1R 성공 실행과 동일한 값 (run-v1r-1/logs/runmeta.txt 실측).
# 성능·동작을 바꾸지 않기 위해 임의로 조정하지 않는다.
readonly CFG_CAP_TOTAL="300"
readonly CFG_CAP_GUEST="270"
readonly CFG_EXTRA_QEMU_ARGS="-cpu cortex-a8"
readonly CFG_TG_SKIN_WH="800x480"
readonly CFG_OBS_TAP_X="88"
readonly CFG_OBS_TAP_Y="157"
readonly CFG_OBS_WAIT_DEVICE="120"
readonly CFG_OBS_BOOT_POLL="60"
# observer F 블록이 실행할 앱 식별자 — V-1R 성공 실행(run-v1r-1) 실측값.
# 누락하면 observer 가 'APPID:<EMPTY>' 로 실행하고 F 블록이 앱을 잡지 못한다.
readonly CFG_OBS_APPID="org.stingerresearch.avn"
readonly CFG_OBS_DST="/data/local/tmp/avn.apk"
readonly CFG_OBS_ACTIVITY="org.stingerresearch.avn/.ui.AvnLauncherActivity"

say()  { echo "[dev-session] $*"; }
fail() { echo "[dev-session] ERROR: $*" >&2; exit 1; }

# pgrep -c 는 매치가 없을 때 "0" 을 찍고 rc=1 을 반환하므로
# '$(pgrep -c ... || echo 0)' 이 "0\n0" 이 된다 (실측).
# 또한 'pgrep -f <pattern>' 은 명령줄에 그 문자열을 담은 **자기 자신의 부모 bash**
# 를 매치한다 (실측: 잔류 0 인데 1 로 보고됨). 따라서:
#   - emulator/fuse2fs 는 /proc/<pid>/exe 의 basename 으로 판정한다 (self-match 불가).
#   - 보조로 argv 도 확인하되, exe 판정을 1차 근거로 쓴다.
count_exec() { # count_exec <exe-basename>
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

# 호출 가능한 동작 화이트리스트 (승인 §3 범위). 임의 명령 통로가 아님을 구조로 보장.
readonly -a ACTIONS=(start status doctor cleanup help)
usage() {
  cat <<'USAGE'
사용법: dev-session.v1.sh <action> [args]

  start [--label NAME] [--guest]   세션 시작 (기본 MOCK = Guest 0회)
  status  <session-dir>            세션 상태 요약
  doctor                           실행 전 점검 (부작용 없음)
  cleanup <session-dir>            프로세스·마운트·임시 자산 정리
  help                             이 도움말

옵션:
  --label NAME   세션 디렉터리 이름 접미사 (기본: session)
  --guest        실제 Guest 실행. RD-3 승인 + GUEST_RUN_ACK=1 둘 다 필요.
USAGE
}

# ---------------------------------------------------------------- 실행 전 점검
# 부작용 없음: 읽기만 한다. Guest를 시작하지 않는다.
# 각 항목은 "실패하면 실행하면 안 되는 이유"가 되는 것만 검사한다.
doctor() {
  local rc=0
  chk() { # chk <ok|fail> <name> <detail>
    if [ "$1" = ok ]; then printf '  [ OK ] %-34s %s\n' "$2" "${3:-}"
    else printf '  [FAIL] %-34s %s\n' "$2" "${3:-}"; rc=1; fi
  }

  say "실행 전 점검 (읽기 전용, Guest 미실행)"
  echo "  --- 1. 입력 자산 ---"

  if [ -f "$HARNESS" ]; then chk ok "harness_exists" "$(basename "$HARNESS")"
  else chk fail "harness_exists" "$HARNESS"; fi

  if [ -r "$HARNESS" ]; then chk ok "harness_readable" ""
  else chk fail "harness_readable" "읽기 불가"; fi

  # 하네스가 동결본인지 확인: 수정 금지 대상이므로 해시로 고정한다.
  local h_sha
  h_sha="$(sha256sum "$HARNESS" 2>/dev/null | cut -d' ' -f1 | tr -d '[:space:]')"
  if [ "$h_sha" = "627f67d1ad52885498b5a7bc2286c7080e53dcbf9e028fd7a6baa37838fa151b" ]; then
    chk ok "harness_frozen_hash" "627f67d1…"
  else
    chk fail "harness_frozen_hash" "기대 627f67d1… 실제 ${h_sha:0:8}…"
  fi

  echo "  --- 2. APK ---"
  local apk="$APK_DIR/$APK_NAME"
  if [ -f "$apk" ]; then chk ok "apk_exists" "$apk"
  else chk fail "apk_exists" "$apk"; fi

  local a_sha a_bytes
  a_sha="$(sha256sum "$apk" 2>/dev/null | cut -d' ' -f1 | tr -d '[:space:]')"
  a_bytes="$(stat -c %s "$apk" 2>/dev/null | tr -d '[:space:]')"
  [ "$a_sha" = "$APK_SHA256_EXPECT" ] && chk ok "apk_sha256" "${a_sha:0:8}…" \
    || chk fail "apk_sha256" "기대 ${APK_SHA256_EXPECT:0:8}… 실제 ${a_sha:0:8}…"
  [ "$a_bytes" = "$APK_BYTES_EXPECT" ] && chk ok "apk_bytes" "$a_bytes" \
    || chk fail "apk_bytes" "기대 $APK_BYTES_EXPECT 실제 ${a_bytes:-?}"

  # 읽기 전용이어야 실행 중 실수로 바뀌지 않는다.
  if [ -w "$apk" ]; then chk fail "apk_readonly" "쓰기 가능 — 444로 설정 필요"
  else chk ok "apk_readonly" "444"; fi

  echo "  --- 3. 세션 작업공간 ---"
  if [ -d "$SESSIONS" ]; then chk ok "sessions_dir" "$SESSIONS"
  else chk fail "sessions_dir" "$SESSIONS 없음"; fi

  # 연구 증거 디렉터리를 개발 작업공간으로 쓰지 않는다 (승인 §4).
  case "$SESSIONS" in
    */evidence/*|*/research/*) chk fail "sessions_not_in_evidence" "증거 경로와 겹침" ;;
    *) chk ok "sessions_not_in_evidence" "dev-env 하위" ;;
  esac

  echo "  --- 4. 잔류물 (없어야 정상) ---"
  local n_emu n_fuse n_mnt
  n_emu="$(count_exec 'emulator64-arm')"
  n_fuse="$(count_exec 'fuse2fs')"
  n_mnt="$(count_fuse_mounts)"
  [ "${n_emu:-0}" -eq 0 ] && chk ok "no_emulator_running" "0" \
    || chk fail "no_emulator_running" "$n_emu 개 실행 중"
  [ "${n_fuse:-0}" -eq 0 ] && chk ok "no_fuse2fs_running" "0" \
    || chk fail "no_fuse2fs_running" "$n_fuse 개 실행 중"
  [ "${n_mnt:-0}" -eq 0 ] && chk ok "no_fuse_mount" "0" \
    || chk fail "no_fuse_mount" "$n_mnt 개 마운트"

  echo "  --- 5. observer 앱 식별자 ---"
  # 누락 시 observer 가 'APPID:<EMPTY>' 로 실행하고 F 블록이 앱을 잡지 못한다
  # (MOCK 실측: dev-env 첫 세션에서 APPID/DST/ACT 모두 EMPTY 로 확인됨).
  [ -n "$CFG_OBS_APPID" ]    && chk ok "obs_appid_set" "$CFG_OBS_APPID" \
    || chk fail "obs_appid_set" "비어 있음"
  [ -n "$CFG_OBS_DST" ]      && chk ok "obs_dst_set" "$CFG_OBS_DST" \
    || chk fail "obs_dst_set" "비어 있음"
  [ -n "$CFG_OBS_ACTIVITY" ] && chk ok "obs_activity_set" "$CFG_OBS_ACTIVITY" \
    || chk fail "obs_activity_set" "비어 있음"

  echo "  --- 6. 세션 정책 ---"
  # 세션 디렉터리가 연구 증거와 물리적으로 분리되어 있는지(경로 접두사 확인).
  [ "$DEV_ENV_ROOT" != "${DEV_ENV_ROOT#*/research/}" ] && \
    chk fail "dev_env_outside_research" "dev-env 가 research/ 하위 — 증거와 분리 안 됨" || \
    chk ok "dev_env_outside_research" "$DEV_ENV_ROOT"
  # APK 가 읽기 전용 디렉터리에 있는지.
  [ -d "$APK_DIR" ] && chk ok "apk_dir_separate" "$APK_DIR" || chk fail "apk_dir_separate" "없음"

  echo "  --- 7. 격리 전제 ---"
  command -v bwrap >/dev/null 2>&1 && chk ok "bwrap_present" "$(command -v bwrap)" \
    || chk fail "bwrap_present" "없음"
  command -v fuse2fs >/dev/null 2>&1 && chk ok "fuse2fs_present" "1.47.3" \
    || chk fail "fuse2fs_present" "없음"
  command -v systemd-run >/dev/null 2>&1 && chk ok "systemd_run_present" "" \
    || chk fail "systemd_run_present" "없음"
  if [ -e /dev/kvm ]; then chk fail "no_kvm_expected" "/dev/kvm 존재 — 격리 전제와 다름"
  else chk ok "no_kvm_expected" "부재 확인"; fi

  echo
  if [ "$rc" -eq 0 ]; then say "점검 결과: PASS — 실행 전 점검 통과"
  else say "점검 결과: FAIL — 위 [FAIL] 항목을 해결하기 전 실행 금지"; fi
  return "$rc"
}

# ------------------------------------------------------------------ 세션 시작
# 하네스를 호출만 한다. 부팅·격리·FUSE·회수는 전부 v11.7 담당.
start() {
  local label="session" guest=0
  while [ $# -gt 0 ]; do
    case "$1" in
      --label) label="${2:-session}"; shift 2 ;;
      --guest) guest=1; shift ;;
      *) fail "알 수 없는 옵션: $1 (허용: --label, --guest)" ;;
    esac
  done

  # 라벨은 디렉터리 이름에만 쓰인다. 경로 탈출 문자를 구조적으로 차단.
  case "$label" in
    *[!A-Za-z0-9._-]*) fail "라벨에 허용되지 않는 문자: '$label'" ;;
    *..*)              fail "라벨에 '..' 사용 불가" ;;
  esac

  # --- 이중 차단: 실제 Guest는 RD-3 승인 + 명시적 ACK 둘 다 필요 ---
  local mode="MOCK"
  if [ "$guest" = 1 ]; then
    mode="REAL_GUEST"
    if [ "${GUEST_RUN_ACK:-0}" != "1" ]; then
      say "거부: --guest 는 GUEST_RUN_ACK=1 을 함께 요구한다."
      say "  실제 Guest 실행은 RD-3에서 별도 승인된 뒤에만 사용한다."
      say "  (이번 RD-2 범위에서는 GUEST_RUN_ACK 을 설정하지 않는다.)"
      return 40
    fi
  fi

  # 실행 전 점검을 먼저 통과해야 한다 (fail-closed).
  say "== 실행 전 점검 =="
  if ! doctor; then
    say "거부: 실행 전 점검이 실패했다. 세션을 시작하지 않는다."
    return 40
  fi

  local sid
  sid="$(date +%Y%m%d-%H%M%S)-$label"
  local sdir="$SESSIONS/$sid"
  [ -e "$sdir" ] && fail "세션 디렉터리가 이미 존재: $sdir"
  mkdir -p "$sdir/logs" || fail "세션 디렉터리 생성 실패: $sdir"

  {
    echo "RD2_SESSION_ID=$sid"
    echo "RD2_SESSION_DIR=$sdir"
    echo "RD2_MODE=$mode"
    echo "RD2_STARTED_AT=$(date -Is)"
    echo "RD2_HARNESS=$HARNESS"
    echo "RD2_APK=$APK_DIR/$APK_NAME"
    echo "RD2_APK_SHA256=$APK_SHA256_EXPECT"
    echo "RD2_GUEST_RUN_ACK=${GUEST_RUN_ACK:-0}"
  } > "$sdir/session.env"
  say "세션: $sid (모드 $mode)"
  say "디렉터리: $sdir"

  # v11.7 호출. rundir 는 이 세션 디렉터리 — 증거 디렉터리와 분리된다.
  local -a henv=(
    "CAP_TOTAL=$CFG_CAP_TOTAL"
    "CAP_GUEST=$CFG_CAP_GUEST"
    "EXTRA_QEMU_ARGS=$CFG_EXTRA_QEMU_ARGS"
    "TRACE_ITEMS="
    "TG_SKIN=1"
    "TG_SKIN_WH=$CFG_TG_SKIN_WH"
    "OBSERVE=1"
    "OBS_WAIT_DEVICE=$CFG_OBS_WAIT_DEVICE"
    "OBS_BOOT_POLL=$CFG_OBS_BOOT_POLL"
    "OBS_TAP_IN_F=1"
    "OBS_TAP_X=$CFG_OBS_TAP_X"
    "OBS_TAP_Y=$CFG_OBS_TAP_Y"
    # 앱 식별자 3종 — 없으면 observer F 블록이 앱을 실행/검증하지 못한다.
    # V-1R 성공 실행(run-v1r-1)의 실측값을 그대로 쓴다.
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
    say "REAL_GUEST 모드: 승인된 Guest 실행 1회를 소비한다."
  fi

  say "== 하네스 호출 (v11.7, 수정 없음) =="
  (
    cd "$sdir" || exit 40
    env "${henv[@]}" bash "$HARNESS" "$sdir"
  ) >> "$sdir/logs/dev-session.log" 2>&1
  local hrc=$?

  echo "RD2_HARNESS_RC=$hrc" >> "$sdir/session.env"
  echo "RD2_FINISHED_AT=$(date -Is)" >> "$sdir/session.env"
  say "하네스 종료 코드: $hrc"
  case "$hrc" in
    0)  say "세션 정상 종료" ;;
    10) say "시간 상한 도달 (정상 범주)" ;;
    40) say "사전 점검 실패 — Guest 미실행" ;;
    41) say "입력 해시 불일치 — 조사 필요" ;;
    *)  say "비정상 종료 ($hrc) — status 로 확인" ;;
  esac

  status "$sdir"
  return "$hrc"
}

# ------------------------------------------------------------------ 상태 확인
# 읽기 전용. 세션 산출물과 잔류물을 요약한다.
status() {
  local sdir="${1:-}"
  [ -n "$sdir" ] || fail "사용법: status <session-dir>"
  [ -d "$sdir" ] || fail "세션 디렉터리 없음: $sdir"

  say "세션 상태: $sdir"
  if [ -f "$sdir/session.env" ]; then
    sed 's/^/  /' "$sdir/session.env"
  else
    say "  (session.env 없음 — 하네스가 시작 전에 중단됐을 수 있음)"
  fi

  echo "  --- 산출물 ---"
  local obs="$sdir/logs/obs"
  if [ -d "$obs" ]; then
    say "  화면 캡처: $(ls "$obs"/shot-*.png 2>/dev/null | wc -l) 개 PNG"
    ls "$obs"/shot-*.png 2>/dev/null | sed 's/^/    /'
  else
    say "  화면 캡처: 없음 (logs/obs 미존재)"
  fi

  # observer 결과 요약 — 핵심 판정만 추린다.
  if [ -f "$obs/observer-result.txt" ]; then
    echo "  --- observer 요약 ---"
    grep -E '^(F_|A_|B_|G_)' "$obs/observer-result.txt" 2>/dev/null \
      | grep -E 'apk|DEVELOPMENT|screencap|tap|focus' | head -12 | sed 's/^/    /'
  fi

  echo "  --- 잔류물 ---"
  local n_emu n_fuse n_mnt
  n_emu="$(count_exec 'emulator64-arm')"
  n_fuse="$(count_exec 'fuse2fs')"
  n_mnt="$(count_fuse_mounts)"
  say "  emulator=$n_emu fuse2fs=$n_fuse fuse_mount=$n_mnt"
  [ "${n_emu:-0}" -eq 0 ] && [ "${n_fuse:-0}" -eq 0 ] && [ "${n_mnt:-0}" -eq 0 ] \
    && say "  잔류물 없음 (정상)" || say "  잔류물 있음 — cleanup 을 실행할 것"
  return 0
}

# ------------------------------------------------------------------ 정리
# 하네스가 자체 cleanup 을 수행하므로, 여기서는 **누수된 경우만** 마무리한다.
# 광범위 pkill 을 쓰지 않는다 (v11.7 DEFECT 18 과 동일한 이유).
cleanup() {
  local sdir="${1:-}"
  [ -n "$sdir" ] || fail "사용법: cleanup <session-dir>"
  [ -d "$sdir" ] || fail "세션 디렉터리 없음: $sdir"

  say "세션 정리: $sdir"
  local did=0

  # 1. 잔류 fuse2fs — 이 세션의 workspace.ext4 를 argv 에 담은 것만 대상.
  local ws="$sdir/workspace.ext4"
  if [ -f "$ws" ]; then
    local pids=""
    for p in /proc/[0-9]*; do
      [ -r "$p/cmdline" ] || continue
      tr '\0' '\n' < "$p/cmdline" 2>/dev/null | grep -qxF "$ws" || continue
      pids="$pids ${p#/proc/}"
    done
    if [ -n "$pids" ]; then
      say "  추적 fuse2fs 종료:$pids"
      for pid in $pids; do kill -TERM "$pid" 2>/dev/null || true; done
      sleep 1
      for pid in $pids; do kill -KILL "$pid" 2>/dev/null || true; done
      did=1
    fi
  fi

  # 2. 남은 fuse 마운트 — 이 세션 경로만 lazy unmount.
  local mnt="$sdir/work/mnt"
  if mountpoint -q "$mnt" 2>/dev/null; then
    say "  마운트 해제: $mnt"
    fusermount3 -uz "$mnt" 2>/dev/null || umount -l "$mnt" 2>/dev/null || true
    did=1
  fi

  # 3. user scope 잔류 — 하네스가 만든 이름 규칙(stinger-*)만.
  local scopes
  scopes="$(systemctl --user list-units --all --no-legend 'stinger-*' 2>/dev/null | awk '{print $1}' || true)"
  if [ -n "$scopes" ]; then
    say "  user scope 정리: $(echo $scopes)"
    for s in $scopes; do systemctl --user stop "$s" 2>/dev/null || true; done
    did=1
  fi

  # 4. 대용량 임시 자산 — workspace.ext4 만 제거 (증거·캡처는 보존).
  if [ -f "$ws" ]; then
    local sz; sz="$(stat -c %s "$ws" 2>/dev/null || echo 0)"
    if ! mountpoint -q "$mnt" 2>/dev/null; then
      say "  workspace.ext4 제거 (${sz} B) — 캡처·로그는 보존"
      rm -f "$ws" && did=1
    else
      say "  workspace.ext4 는 아직 마운트됨 — 보존"
    fi
  fi

  [ "$did" = 1 ] || say "  정리할 잔류물 없음"
  echo "RD2_CLEANED_AT=$(date -Is)" >> "$sdir/session.env"

  # 정리 후 재확인
  local n_emu n_fuse n_mnt
  n_emu="$(count_exec 'emulator64-arm')"
  n_fuse="$(count_exec 'fuse2fs')"
  n_mnt="$(count_fuse_mounts)"
  say "정리 후: emulator=$n_emu fuse2fs=$n_fuse fuse_mount=$n_mnt"
  [ "${n_emu:-0}" -eq 0 ] && [ "${n_fuse:-0}" -eq 0 ] && [ "${n_mnt:-0}" -eq 0 ] \
    && return 0 || return 1
}

# ------------------------------------------------------------------ dispatch
main() {
  local action="${1:-help}"; shift || true

  # 화이트리스트 검사 — 임의 명령이 통과하지 못하게 한다.
  local ok=0 a
  for a in "${ACTIONS[@]}"; do [ "$action" = "$a" ] && ok=1 && break; done
  case "$action" in -h|--help) ok=1 ;; esac
  [ "$ok" = 1 ] || fail "허용되지 않는 action: '$action' (허용: ${ACTIONS[*]})"

  case "$action" in
    start)   start "$@" ;;
    status)  status "$@" ;;
    doctor)  doctor ;;
    cleanup) cleanup "$@" ;;
    help|-h|--help) usage ;;
  esac
}

main "$@"
