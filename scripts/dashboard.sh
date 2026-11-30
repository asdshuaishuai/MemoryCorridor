#!/bin/sh
# One-command standalone observability dashboard.
# Usage:
#   scripts/dashboard.sh --vault /abs/vault --serve --port 8766
#   scripts/dashboard.sh --vault /abs/vault --workspace <id>   # write HTML only
# The live server binds 127.0.0.1 only; each request re-reads status/logs.
set -eu
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CLI="$ROOT/_build/native/debug/build/cli/cli.exe"
if [ ! -f "$CLI" ] && [ ! -f "$CLI.exe" ]; then
  echo "== building native CLI" >&2
  (cd "$ROOT" && moon build --target native cli >/dev/null)
fi
if [ -f "$CLI" ]; then
  exec python3 -I "$ROOT/scripts/dashboard.py" --cli "$CLI" "$@"
else
  exec python3 -I "$ROOT/scripts/dashboard.py" --cli "$CLI.exe" "$@"
fi
