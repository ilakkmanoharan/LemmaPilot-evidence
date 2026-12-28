#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
: "${MATHLIB_DIR:?Set MATHLIB_DIR to checked-out compatible Mathlib}"
cd "$MATHLIB_DIR"
git rev-parse HEAD
lake env lean --version
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
for m in 07E; do
  lake env lean -R "$root/lean" -o "$tmp/CSBAD$m.olean" "$root/lean/CSBAD$m.lean"
done
python3 "$root/experiments/run.py"
