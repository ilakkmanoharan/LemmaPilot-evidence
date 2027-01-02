#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
leanbin="${LEAN:-lean}"
"$leanbin" --version
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
for mod in 07D 03D 04D; do
  "$leanbin" -o "$tmp/CSBAD$mod.olean" "lean/CSBAD$mod.lean"
done
python3 experiments/run.py
