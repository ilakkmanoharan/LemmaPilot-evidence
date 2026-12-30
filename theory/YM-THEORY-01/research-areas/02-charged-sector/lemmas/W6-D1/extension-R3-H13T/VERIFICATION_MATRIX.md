# Hypothesis and verification matrix

- W6-D1.R3.H13T.R1.H1: For the finite gauge-projected Wilson transfer kernel with stationary ground-state transform, the specified slab pushes exactly to its endpoint law. Analytic proof; full Lean OPEN. No extrapolation to nonstationary or finite-temperature laws.
- W6-D1.R3.H13T.R2.H1: Each cut score has unit mean and the same conditional endpoint likelihood; distinct cut products have unit expectation. Hence the endpoint chi-square is bounded by the single-cut variance divided by b, yielding the p=1 global inverse moment criterion. Analytic proof plus exact synthetic analog. Full Lean OPEN.
- W6-D1.R3.H13T.R2.H2: Exact upper/lower score variance bounds at finite cutoff and sufficient uniform v_g/b criterion. Analytic bounds; criterion along continuum scaling OPEN. Does not prove the stronger W6-D1 sum of conditional inverse-moment budgets or a lower bound on endpoint divergence.
- Scalar candidate declarations: WilsonCutScoreBudget.average_bound and WilsonCutScoreBudget.half_mixture_square. Unexecuted; actual compiler and printed axioms UNOBSERVED. Scope does not discharge any full hypothesis above.
- Dependencies: W6-D1 stationary reversible transfer setup; H7 common pushforward problem; H11/H12 exact finite center transport. No assumption of independent Wilson plaquettes or independence of distinct-cut scores.
