#!/usr/bin/env bash
# Kernel-only replay without the native-decide certificate.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
out="${KERNEL_BUILD_DIR:-$here/kernel-generated}"
mkdir -p "$out"
out="$(cd "$out" && pwd)"
lean_bin="${LEAN_BIN:-lean}"
if [[ -n "${MATHLIB_DIR:-}" ]]; then
  mathlib_path="$(cd "$MATHLIB_DIR" && lake env printenv LEAN_PATH)"
elif [[ -n "${MATHLIB_LEAN_PATH:-}" ]]; then
  mathlib_path="$MATHLIB_LEAN_PATH"
else
  echo "Set MATHLIB_DIR or MATHLIB_LEAN_PATH" >&2; exit 2
fi
export LEAN_PATH="$out:$mathlib_path"
export KERNEL_LEAN_BIN="$lean_bin"
prepare() {
  "$lean_bin" --version
  python3 "$here/generate_depth20_kernel.py" "$out"
  mkdir -p "$out/logs"
  for f in CollatzFourBlocks FastChecker KernelFast KernelFastSound Depth20Kernel; do
    "$lean_bin" -j 1 -DElab.async=false -E warning -o "$out/$f.olean" "$here/$f.lean" | tee "$out/logs/$f.log"
  done
}
batch() {
  local start="$1" end="$2" i name
  for ((i=start;i<=end;i++)); do
    printf -v name 'Depth20KernelBatch%03d' "$i"
    cd "$out"
    "$lean_bin" -j 1 -DElab.async=false -E warning -o "$name.olean" "$name.lean" > "logs/$name.log" 2>&1
    echo "PASS $name"
  done
}
final() {
  cd "$out"
  for ((i=0;i<256;i++)); do
    printf -v name 'Depth20KernelBatch%03d' "$i"
    test -s "$name.olean" || { echo "Missing $name.olean" >&2; exit 1; }
  done
  "$lean_bin" -j 1 -DElab.async=false -E warning -o Depth20KernelFinal.olean Depth20KernelFinal.lean | tee logs/final.log
  python3 - <<'PY'
from pathlib import Path
import re
log=Path("logs/final.log").read_text()
allowed={"propext","Classical.choice","Quot.sound"}
for name in ("strictExactCertificate20","strictExactMinimum20"):
    m=re.search(r"'" + r"CollatzFourBlocks\." + name + r"' depends on axioms: \[([^\]]*)\]",log)
    if m is None:
        if f"'CollatzFourBlocks.{name}' does not depend on any axioms" in log:
            continue
        raise SystemExit("Missing axiom audit: "+name)
    axioms={x.strip() for x in m.group(1).split(",") if x.strip()}
    if not axioms <= allowed:
        raise SystemExit("Unexpected axioms: "+str(axioms-allowed))
print("PASS strict depth-20 kernel axiom audit")
PY
}
case "${1:-all}" in
  prepare) prepare ;;
  batch) batch "$2" "$3" ;;
  final) final ;;
  all)
    prepare
    cd "$out"
    printf '%s\n' Depth20KernelBatch*.lean | xargs -P "${JOBS:-4}" -I{} bash -c 'set -e; f="$1"; "$KERNEL_LEAN_BIN" -j 1 -DElab.async=false -E warning -o "${f%.lean}.olean" "$f" > "logs/${f%.lean}.log" 2>&1; echo "PASS $f"' _ {}
    final ;;
  *) echo 'Usage: check_depth20_kernel.sh [prepare|batch START END|final|all]' >&2; exit 2 ;;
esac
