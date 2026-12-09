#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
work_dir="$(mktemp -d)"
workspace="$(cd ../../.. && pwd)"
lean="${LEAN_BIN:-$workspace/lean-check/lean-4.33.1-darwin_aarch64/bin/lean}"
mathlib_path="${MATHLIB_LEAN_PATH:-$(printf '%s\n' "$workspace"/lean-check/formal/.lake/packages/*/.lake/build/lib/lean | paste -sd : -)}"
export LEAN_PATH="$work_dir:$mathlib_path"
python3 collatz_generate_certificates.py "$work_dir"
"$lean" -o "$work_dir/CollatzFourBlocks.olean" CollatzFourBlocks.lean
for source in "$work_dir"/CollatzCertificateBatch*.lean; do
  "$lean" --root="$work_dir" -o "${source%.lean}.olean" "$source"
done
"$lean" CollatzFourBlocksCertificates.lean
