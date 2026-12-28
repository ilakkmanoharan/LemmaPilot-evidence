# Lean audit

Toolchain: Lean v4.19.0 x86_64 Linux, build commit 6caaee842e94. Standard library only. `bash tests/verify.sh` copies sources to a temporary directory, compiles all three in dependency order, runs `#print axioms` for 28 named theorems and executes Python regressions. Final log: `evidence/FINAL_CHECKS.log`; initial failed proof/import attempts and fixes separately preserved. Final check exit status zero. Axiom outputs contain only ordinary Lean propext, Quot.sound, Classical.choice (some statements axiom-free), no sorryAx or custom axioms.

03B 9, 04B 8, 07B 11. Real continuum and tensor statements are mathematical derivations in the manuscripts, not represented as Lean-checked. No hosted CI or independent expert review inferred. Synthetic finite regressions: 84,381 cases/runs. The code is AI-assisted.
