# Exact verification scope — 2026-12-29T17:40Z

Analytic proof supplied in parent and companions. The full noncommutative identity, SU(2) angle, local sharpness and incidence geometry are not formalized here. The two candidate declarations below only support scalar bookkeeping.

- Lean pin: leanprover/lean4:v4.19.0.
- Mathlib revision: c44e0c8ee63ca166450922a373c7409c5d26b00b.
- Candidate source: formal/CubeBudget.lean; SHA-256 fe6476809b6ac1d188fd35b7311af4eb1cd07f21c8e876a4012bf78d94ecf7a8 (recompute against packet SHA256SUMS).
- Declarations: WilsonCube.sharp_constant_bounds and WilsonCube.incidence_energy_lower, both unexecuted. No kernel verdict or axiom list observed. Source contains explicit print-axioms commands; presence is not execution.
- Reproduce in an isolated approved runner with the pinned dependency: `lake update`, `lake exe cache get`, `lake env lean formal/CubeBudget.lean`. Inspect exact declarations and axiom output; no sorry/admit/unsafe proof or unapproved axiom accepted. Do not treat successful metadata checks as Lean verification.
- Current cloud shell has no lean/lake executable; no paid dispatch, no extra compute spend. Next: included trusted runner and formalize full six-face product/angle/summation theorems, not just scalar helpers.
- Reproduce synthetic checks via `python3 experiments/cube_check.py`; evidence/cube_check.json records actual deterministic output. 250 random cubes, 8000 odd-sign energy checks, 32 sharpness reconstructions and 4096 exact center sign parity checks. This is not Gibbs sampling, observed physical data or proof.
- No exact registered LeftToSolve target or official receipt; no formal claim of solved continuum gap.
