# Exact verification scope — W6-D1.R3.H4

| Declaration/result | Statement and assumptions | Source | Evidence/status |
|---|---|---|---|
| R1.H1 local KL | Normalized SU(2) Haar fixed-environment staple conditional; radial derivative bounds and directional identity | companion/local.md | Analytic conditional derivation; quadrature/synthetic independent calculations only |
| R2.H1 path budget | Finite common-history conditionals, common pushforward, initial/residual and same-history local KL terms | companion/chain.md | Analytic conditional derivation; actual physical representation and uniform budgets open |
| WilsonStapleBudget.directional_bound | 0≤A≤1, s≥0, c≤1: 0≤As(1-c)≤s(1-c) | formal/StapleBudget.lean | Candidate unexecuted; no axiom result |
| WilsonStapleBudget.angular_radial_budget | D=B+As(1-c), B≤(s-r)²/2 plus preceding assumptions imply D bound | formal/StapleBudget.lean | Candidate unexecuted; depends on directional_bound; no axiom result |
| WilsonStapleBudget.equal_radius_cost | d²=2(1-c): Ar(1-c)=Ard²/2 | formal/StapleBudget.lean | Candidate unexecuted; no axiom result |
| Numerical scope | fixed deterministic triples, quadrature and rational scalar grid, not independent lattice draws | experiments/staple.py, tests/test_staple.py | 6 unit tests pass, 12 radii, 1152 triples, 7161 rational cases; see evidence/synthetic.json |
 
Exact executable source and intended toolchain hashes: SHA256SUMS. Reproduction/limits: evidence/CHECKER_STATUS.md. No official registered match or accepted checker. No physical reconstruction or gap.

Canonical claim IDs and workflow-only batch graph aliases: IDENTITIES.json. The aliases do not change the scientific hypotheses or manuscript/PDF contents.
