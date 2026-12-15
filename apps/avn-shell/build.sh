#!/usr/bin/env bash
# =============================================================================
# AVN Shell 빌드 — EXP-20261211-44 (V-0)
#
# 검증된 3단계 구조 (2026-12-11 BC250 + Mac 실측)
#   [R] aapt (R.java 생성)        → ./build.sh --stage=r     # SDK 필요 (Linux)
#   [A] javac (classes)           → ./build.sh --stage=a     # JDK 필요 (Mac)
#   [B] dx → aapt → zip → align → sign  → ./build.sh --stage=b
#
# 분리 이유 (실측):
#   - BC250에는 javac이 없다(JRE 25만 존재, jdk.compiler 부재) → 컴파일은 Mac.
#   - aapt/zipalign/apksigner 는 Linux ELF → SDK 단계는 BC250.
#   - build-tools 30.0.3의 d8 2.1.7-r1은 JDK 25에서 내부 NPE로 실패한다
#     (`NullPointerException: Cannot invoke "String.length()"`).
#     같은 패키지의 dx.jar로 대체하면 정상 동작한다(DEX `dex\n035` 확인).
#
# 신규 설치·다운로드 없음. 도구가 없으면 실패하고 아무것도 만들지 않는다.
#
# 사용법:
#   ./build.sh --stage=r --work=/tmp/v0build     # BC250: R.java
#   ./build.sh --stage=a --work=/tmp/v0build     # Mac: classes
#   ./build.sh --stage=b --work=/tmp/v0build     # BC250: dex ~ 서명
#   ANDROID_SDK=... ./build.sh                    # 전체(모든 도구 보유 시)
# =============================================================================

set -euo pipefail

readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly APP_NAME="avn-shell"

STAGE="all"
WORK=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        --stage=r|--stage=a|--stage=b|--stage=all) STAGE="${1#--stage=}"; shift ;;
        --work=*) WORK="${1#--work=}"; shift ;;
        -h|--help) sed -n '2,26p' "$0"; exit 0 ;;
        *) echo "ERROR: 알 수 없는 인자: $1" >&2; exit 2 ;;
    esac
done

readonly OUT="${WORK:-${SCRIPT_DIR}/build}"
readonly OUT_CLASSES="${OUT}/classes"
readonly OUT_DEX="${OUT}/dex"
readonly OUT_APK="${OUT}/apk"
readonly OUT_GEN="${OUT}/gen"


# ── SDK 탐색: 기존 자산만 사용한다 (stage b는 SDK 불필요) ──────────────────
discover_sdk() {
    if [[ -n "${ANDROID_SDK:-}" && -d "${ANDROID_SDK}" ]]; then
        echo "${ANDROID_SDK}"; return
    fi
    if [[ -n "${ANDROID_HOME:-}" && -d "${ANDROID_HOME}" ]]; then
        echo "${ANDROID_HOME}"; return
    fi
    local candidates=(
        "${HOME}/Library/Android/sdk"
        "/tmp/stinger-app-20261206/sdk"
    )
    local c
    for c in "${candidates[@]}"; do
        if [[ -d "${c}" ]]; then echo "${c}"; return; fi
    done
    return 1
}

if ! SDK="$(discover_sdk)"; then
    echo "ERROR: Android SDK를 찾지 못했습니다." >&2
    echo "       ANDROID_SDK=<경로> 로 지정하십시오." >&2
    echo "       V-0는 신규 설치를 승인받지 않았습니다(승인 §5·§8)." >&2
    exit 2
fi

readonly BUILD_TOOLS="${SDK}/build-tools/30.0.3"
readonly PLATFORM_JAR="${SDK}/platforms/android-17/android.jar"

readonly AAPT="${BUILD_TOOLS}/aapt"
readonly ZIPALIGN="${BUILD_TOOLS}/zipalign"
readonly APKSIGNER="${BUILD_TOOLS}/apksigner"
readonly DX_JAR="${BUILD_TOOLS}/lib/dx.jar"

# ── 도구 존재 확인 (단계별 필수 도구만 검사, 하나라도 없으면 즉시 중단) ────
missing=()
need() { [[ -e "$2" ]] || missing+=("$2"); }

# 모든 단계가 android.jar 를 쓴다
need jar "${PLATFORM_JAR}"
# r: R.java 생성만 필요하다
if [[ "${STAGE}" == "r" || "${STAGE}" == "all" ]]; then
    need exe "${AAPT}"
fi
# b: DEX·패키징·정렬·서명
if [[ "${STAGE}" == "b" || "${STAGE}" == "all" ]]; then
    need exe "${AAPT}"
    need exe "${ZIPALIGN}"
    need file "${DX_JAR}"
fi

if (( ${#missing[@]} > 0 )); then
    echo "ERROR: 단계 '${STAGE}' 에 필요한 도구가 없습니다:" >&2
    printf '  - %s\n' "${missing[@]}" >&2
    echo "       신규 설치 없이 진행할 수 없습니다(승인 §5·§8)." >&2
    echo "       참고: aapt/zipalign/apksigner 는 Linux ELF → BC250 에서 실행." >&2
    exit 3
fi

echo "SDK          : ${SDK}"
echo "android.jar  : ${PLATFORM_JAR}"
echo "build-tools  : ${BUILD_TOOLS}"
echo "DEX 도구     : dx.jar (d8은 JDK 25에서 NPE — 파일 상단 주석 참조)"
echo "작업 디렉터리 : ${OUT}"
echo "단계          : ${STAGE}"

# ── 정리: 첫 단계에서만 초기화한다 (단계 간 산출물 보존) ────────────────────
if [[ "${STAGE}" == "r" || "${STAGE}" == "all" ]]; then
    rm -rf "${OUT}"
fi
mkdir -p "${OUT_CLASSES}" "${OUT_DEX}" "${OUT_APK}" "${OUT_GEN}"

# =============================================================================
# [R] aapt → R.java   (SDK 필요 — Mac에는 없음, BC250에서 실행)
# =============================================================================
stage_r() {
    echo "[R-1] aapt package (resources → R.java)"
    "${AAPT}" package -f -m \
        -J "${OUT_GEN}" \
        -M "${SCRIPT_DIR}/AndroidManifest.xml" \
        -S "${SCRIPT_DIR}/res" \
        -I "${PLATFORM_JAR}" \
        --min-sdk-version 17 \
        --target-sdk-version 17

    echo "R.java: $(find "${OUT_GEN}" -name 'R.java' | head -1)"
}

# =============================================================================
# [A] javac   (JDK 필요 — BC250에는 javac 없음, Mac에서 실행)
# =============================================================================
stage_a() {
    echo "[A-1] javac -source 8 -target 8 (bootclasspath = android.jar)"
    # 주의: --release 는 --boot-class-path 와 함께 쓸 수 없다.
    #       API 17 android.jar 를 bootclasspath 로 고정해야 Framework API 가 검증된다.
    local gen_java
    gen_java="$(find "${OUT_GEN}" -name '*.java' | sort)"
    if [[ -z "${gen_java}" ]]; then
        echo "ERROR: R.java 가 없습니다. --stage=r 를 먼저 실행하십시오." >&2
        exit 5
    fi

    # macOS 기본 bash 3.2 에는 mapfile 이 없다 → 명령 치환 사용
    javac -source 8 -target 8 \
        -encoding UTF-8 \
        -bootclasspath "${PLATFORM_JAR}" \
        -classpath "${PLATFORM_JAR}" \
        -d "${OUT_CLASSES}" \
        $(find "${SCRIPT_DIR}/src" -name '*.java' | sort) \
        ${gen_java}

    echo "classes: $(find "${OUT_CLASSES}" -name '*.class' | wc -l)"
}

# =============================================================================
# [B] dx → aapt → zip → zipalign → apksigner   (javac 불필요)
# =============================================================================
stage_b() {
    echo "[B-1] dx (DEX)"
    # macOS 기본 bash 3.2 에는 mapfile 이 없다 → 명령 치환 사용
    if [[ -z "$(find "${OUT_CLASSES}" -name '*.class' -print -quit 2>/dev/null)" ]]; then
        echo "ERROR: classes 가 없습니다. --stage=a 를 먼저 실행하십시오." >&2
        exit 5
    fi
    java -cp "${DX_JAR}" com.android.dx.command.Main \
        --dex --min-sdk-version=17 \
        --output="${OUT_DEX}/classes.dex" \
        "${OUT_CLASSES}"
    echo "dex: $(stat -c%s "${OUT_DEX}/classes.dex" 2>/dev/null \
        || stat -f%z "${OUT_DEX}/classes.dex") bytes"

    echo "[B-2] aapt package (APK)"
    local unsigned="${OUT_APK}/${APP_NAME}-unsigned.apk"
    "${AAPT}" package -f \
        -M "${SCRIPT_DIR}/AndroidManifest.xml" \
        -S "${SCRIPT_DIR}/res" \
        -I "${PLATFORM_JAR}" \
        -A "${SCRIPT_DIR}/assets" \
        -F "${unsigned}"

    echo "[B-3] dex 삽입"
    ( cd "${OUT_DEX}" && zip -q -X "${unsigned}" classes.dex )

    echo "[B-4] zipalign"
    local aligned="${OUT_APK}/${APP_NAME}-aligned.apk"
    "${ZIPALIGN}" -f -p 4 "${unsigned}" "${aligned}"

    echo "[B-5] badging 검증"
    "${AAPT}" dump badging "${aligned}" | grep -E \
        "package:|sdkVersion|targetSdkVersion|launchable-activity"

    echo "[B-6] 서명"
    # 서명 키는 기존 실험용 키를 재사용한다. 신규 키 생성 없음. 서명 정책 변경 없음.
    local keystore="${STINGER_KEYSTORE:-${HOME}/.stingerresearch/v0-test.jks}"
    local alias="${STINGER_KEY_ALIAS:-v0test}"

    if [[ ! -f "${keystore}" ]]; then
        echo "SKIP: 서명 키 없음 (${keystore})" >&2
        echo "      서명 전 산출물: ${aligned}" >&2
        echo "      STINGER_KEYSTORE / STINGER_KS_PASS / STINGER_KEY_ALIAS 로 지정." >&2
        exit 4
    fi

    local final="${OUT_APK}/${APP_NAME}.apk"
    "${APKSIGNER}" sign \
        --ks "${keystore}" \
        --ks-key-alias "${alias}" \
        --ks-pass "env:STINGER_KS_PASS" \
        --min-sdk-version 17 \
        --out "${final}" \
        "${aligned}"

    "${APKSIGNER}" verify --verbose "${final}" | grep -v WARNING

    echo
    echo "BUILT: ${final}"
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "${final}"
    else
        shasum -a 256 "${final}"
    fi
}

case "${STAGE}" in
    r) stage_r ;;
    a) stage_a ;;
    b) stage_b ;;
    all) stage_r; stage_a; stage_b ;;
esac

