#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
lean --version
for f in lean/*.lean; do
  echo "Checking $f"
  output=$(lean "$f" 2>&1) || { printf '%s\n' "$output"; exit 1; }
  printf '%s\n' "$output"
  if grep -q 'sorryAx' <<< "$output"; then exit 1; fi
done
python3 tests/test_models.py
