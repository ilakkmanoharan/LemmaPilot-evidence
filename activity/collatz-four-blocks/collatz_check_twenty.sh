#!/usr/bin/env bash
# Replay the exact tested depth-20 development with Lean 4.33.1.
# Set MATHLIB_DIR to a compiled Mathlib checkout at
# 0df444a360eaa60ab8c11dca51a86af692955474 (v4.33.1), or provide
# MATHLIB_LEAN_PATH and LEAN_BIN explicitly.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
lean_bin="${LEAN_BIN:-lean}"
if [[ -n "${MATHLIB_DIR:-}" ]]; then
  mathlib_path="$(cd "$MATHLIB_DIR" && lake env printenv LEAN_PATH)"
elif [[ -n "${MATHLIB_LEAN_PATH:-}" ]]; then
  mathlib_path="$MATHLIB_LEAN_PATH"
else
  echo "Set MATHLIB_DIR or MATHLIB_LEAN_PATH" >&2
  exit 2
fi
export LEAN_PATH="$tmp:$mathlib_path"
cd "$here"
"$lean_bin" --version
"$lean_bin" -o "$tmp/CollatzFourBlocks.olean" CollatzFourBlocks.lean
"$lean_bin" FastTwenty.lean
