#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
leanbin="${LEAN:-lean}"
"$leanbin" --version
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
for module in 03C 04C 07C; do
  "$leanbin" -o "$tmp/CSBAD$module.olean" "lean/CSBAD$module.lean"
done
python3 experiments/run.py
