#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
lake env lean lean/QuantumLocality.lean | tee /tmp/uqsd0103-lean.log
! grep -E 'sorryAx|error:' /tmp/uqsd0103-lean.log
test "$(grep -c 'depends on\|does not depend on' /tmp/uqsd0103-lean.log)" -eq 35
python experiments/check.py
sha256sum -c SHA256SUMS
