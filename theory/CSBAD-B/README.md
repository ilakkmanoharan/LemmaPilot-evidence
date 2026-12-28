# CSBAD-B — causal continuum correspondence and conserved flux

Follow-up to CSBAD v1.0 (https://doi.org/10.5281/zenodo.25704476). Author: Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416. New independent milestone, version 1.0, 2026-12-27.

- Parent [paper](Research_Paper.pdf) and [editable source](manuscript.md).
- [CSBAD-03B](modules/CSBAD-03B/Research_Paper.pdf): causal graph and clock approximation, nine Lean statements.
- [CSBAD-04B](modules/CSBAD-04B/Research_Paper.pdf): information boundary and recovery, eight Lean statements.
- [CSBAD-07B](modules/CSBAD-07B/Research_Paper.pdf): conservative weak update and continuum benchmark, eleven Lean statements.
- Source: `lean/`; tests: `tests/verify.sh`; synthetic experiments: `experiments/run.py`; evidence: `evidence/FINAL_CHECKS.log`.
- Original conceptual questions by the author; extensive ChatGPT model/proof/draft/test assistance. No independent empirical validation, external peer review or author-only verification asserted.
- All 28 final statements compiled locally on Lean 4.19.0, no sorryAx, 84,381 synthetic cases/runs passed; real quadrature, upwind and tensor analysis not Lean verified. Full physical hypotheses remain open.

Run: `bash tests/verify.sh` with Lean 4.19.0 and Python 3. Verify source files using `sha256sum -c SHA256SUMS`. The source packet is frozen before publication receipts.
