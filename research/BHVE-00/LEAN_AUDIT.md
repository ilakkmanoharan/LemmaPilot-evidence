# Lean audit — BHVE-00

Reproduce Lean from the pinned toolchain and Mathlib checkout, using the commands below. The source contains 12 named theorems with explicit #print axioms calls. All compiled with exit code 0 on the local toolchain and all audited declarations depend only on the standard axioms propext, Classical.choice and Quot.sound. No sorry, admit, unjustified axiom or synthetic proof. The formal results are supporting statements with exact assumptions; the remaining continuum and physical claims are not formally established. The logs preserve the initial pass and, where relevant, the intermediate import error; only lean-final.log is the successful final audit. Remote CI has not yet been observed.
Run: git clone --branch v4.33.1 https://github.com/leanprover-community/mathlib4.git
In that checkout verify commit 0df444a360eaa60ab8c11dca51a86af692955474; install Lean 4.33.1 via elan; run lake exe cache get. Then run lake env lean /absolute/path/to/BHVE-00/lean/BHVE.lean (retain stdout/stderr and exit). Use Python 3 to execute experiments/run.py and tests/test_experiment.py. Verify SHA256SUMS from the research directory. See evidence/proof_matrix.json for per-atom exact declarations and LEAN_AUDIT.md for scope.

Audit record generated: 2026-12-28T10:21:45+00:00.
