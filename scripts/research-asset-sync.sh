#!/bin/sh
# Private research assets: no --delete; changed destination files are versioned.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
: "${STINGER_SYNC_HOST:?Set STINGER_SYNC_HOST (SSH host alias or user@host)}"
: "${STINGER_SYNC_ROOT:?Set STINGER_SYNC_ROOT to an absolute private server directory}"
case "$STINGER_SYNC_ROOT" in /*) ;; *) echo 'STINGER_SYNC_ROOT must be absolute' >&2; exit 2;; esac
case "$STINGER_SYNC_ROOT" in *[!A-Za-z0-9_./-]*|*..*) echo 'Unsafe server path' >&2; exit 2;; esac
case "$STINGER_SYNC_HOST" in *[!A-Za-z0-9_.@-]*|'') echo 'Unsafe SSH host' >&2; exit 2;; esac
mode=${1:-}
apply=${2:-}
case "$mode" in push|restore|restore-large) ;; *) echo 'Usage: research-asset-sync.sh push|restore|restore-large [--apply]' >&2; exit 2;; esac
case "$apply" in ''|--apply) ;; *) echo 'Only --apply is supported' >&2; exit 2;; esac
dry=--dry-run
if [ "$apply" = --apply ]; then dry=; fi
remote="$STINGER_SYNC_HOST:$STINGER_SYNC_ROOT/current/"
cd "$root"
if [ "$mode" = push ]; then
  stamp=$(date -u +%Y%m%dT%H%M%SZ)-$$
  if [ -n "$dry" ]; then echo 'DRY RUN: no data will be copied'; fi
  # The two huge firmware collections already have independently managed BC250 copies.
  # Archive changed destination versions; never delete destination-only material.
  rsync -arv $dry --backup --backup-dir="$STINGER_SYNC_ROOT/versions/$stamp" --relative \
    analysis/ upstream/ private/ private-research/ references/ manifest/ evidence/ firmware/working/ \
    scripts/research-asset-sync.sh "$remote"
  # Also capture ignored, untracked, and locally modified tracked files.
  list=$(mktemp "${TMPDIR:-/tmp}/stinger-assets.XXXXXXXX")
  trap 'rm -f "$list"' EXIT HUP INT TERM
  { git ls-files --others --ignored --exclude-standard -z; git ls-files --others --exclude-standard -z; git diff --name-only --diff-filter=ACMR -z; git diff --cached --name-only --diff-filter=ACMR -z; } | python3 -c '
import os,sys
skip=(b"analysis/",b"upstream/",b"private/",b"private-research/",b"references/",b"manifest/",b"evidence/",b"firmware/")
seen=set()
for p in sys.stdin.buffer.read().split(b"\0"):
 if not p or p.startswith(skip) or p in seen or not os.path.lexists(p): continue
 if b"\n" in p or b"\r" in p: raise SystemExit("Unsupported newline in filename")
 seen.add(p)
 sys.stdout.buffer.write(p+b"\n")
' > "$list"
  rsync -arv $dry --backup --backup-dir="$STINGER_SYNC_ROOT/versions/$stamp" --files-from="$list" ./ "$remote"
elif [ "$mode" = restore ]; then
  # Restore is non-destructive: local files win, even if the server copy differs.
  # For a full comparison use a separate empty checkout rather than overwriting work.
  if [ -n "$dry" ]; then echo 'DRY RUN: no data will be copied'; fi
  # The K3 source ZIP is retained on BC250 and deliberately not restored by default.
  rsync -arv $dry --ignore-existing --exclude='/private-research/k3-images-20261206/source.zip' "$remote" ./
  echo 'Existing local files were not overwritten; the large K3 ZIP was skipped. Compare separately before reconciling changes.'
else
  : "${STINGER_RAW_PATH:?Set STINGER_RAW_PATH to the existing BC250 RAW file}"
  : "${STINGER_EU_PATH:?Set STINGER_EU_PATH to the existing BC250 EU firmware directory}"
  for p in "$STINGER_RAW_PATH" "$STINGER_EU_PATH"; do
    case "$p" in /*) ;; *) echo 'Source paths must be absolute' >&2; exit 2;; esac
    case "$p" in *[!A-Za-z0-9_./-]*|*..*) echo 'Unsafe source path' >&2; exit 2;; esac
  done
  if [ -n "$dry" ]; then
    echo 'DRY RUN: large originals require existing local destination directories for preview.'
  else
    mkdir -p firmware/original firmware/reference/stg03-11-tucson-eu/Tucson_TLe_FL_EU
  fi
  rsync -arv $dry --ignore-existing "$STINGER_SYNC_HOST:$STINGER_RAW_PATH" firmware/original/
  rsync -arv $dry --ignore-existing "$STINGER_SYNC_HOST:$STINGER_EU_PATH/" firmware/reference/stg03-11-tucson-eu/Tucson_TLe_FL_EU/
  echo 'Large originals restored without overwriting existing files; verify against recorded manifests.'
fi
