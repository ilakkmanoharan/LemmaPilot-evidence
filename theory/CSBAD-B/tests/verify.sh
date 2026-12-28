#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
LEAN_BIN="$(command -v "${LEAN:-lean}")"
root="$PWD"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
"$LEAN_BIN" --version
cp lean/*.lean "$tmp"
cd "$tmp"
export LEAN_PATH="$tmp"
for m in CSBAD03B CSBAD04B CSBAD07B; do
  "$LEAN_BIN" -o "$m.olean" "$m.lean"
done
cd "$root"
python3 experiments/run.py
