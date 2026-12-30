# Exact checker scope - 2026-12-29

- Analytic R1: finite stationary ground-state Wilson transfer slab and exact full SU(2) gauge-quotient endpoint lift.
- Analytic R2.H1: exact distinct-cut mixed first moments and covariance cancellation, projection chi-square bound and global mixture inverse moment at p=1.
- Analytic R2.H2: single-cut variance bounds and sufficient scaling criterion; actual scaling remains OPEN. W6-D1 conditional essential-supremum budget is OPEN.
- Exact rational finite reversible transfer analog: Python standard library, executed twice with byte-identical JSON. Not a Wilson ensemble, simulation, peer review, or kernel check.
- Lean candidate: pinned Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. The environment has no Lean/Lake executable; no included trusted runner established. No execution or axiom verdict. The two declarations are scalar bookkeeping, not formalizations of R1 or R2. No paid compute or retries.
- Reproduce: python experiments/cut_score_check.py > /tmp/cut-score-replay.json; cmp /tmp/cut-score-replay.json evidence/cut-score-check.json.
- When authorized trusted runner exists: lake update; lake env lean formal/CutScoreBudget.lean; collect per-declaration axiom print and source hashes. A successful compile would not discharge the measure-theoretic or physical hypotheses.
