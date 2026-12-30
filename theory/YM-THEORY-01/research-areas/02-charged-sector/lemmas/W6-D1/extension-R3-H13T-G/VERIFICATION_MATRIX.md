# Exact verification matrix
| ID | Scope | Evidence |
|---|---|---|
| R1.H1 | Analytic full moment equivalence; exact Lean finite sector power and reciprocal comparison only | WilsonPosterior.sector_reciprocal_upper, sector_reciprocal_lower, finite_moment_comparison |
| R1.H2 | Analytic common overlap, Jensen and symmetric KL; pointwise scalar checked | WilsonPosterior.overlap_lower |
| R1.H3 | Analytic Tonelli and Markov; arithmetic helper checked; actual strong 3+1D uniform tail OPEN | WilsonPosterior.tail_budget_scalar |
| R2.H1 | Analytic finite actual Wilson half-defect bridges; exact synthetic paired endpoint/midpoint checks, floating quadrature | companion/defect-interpolation.md, experiments/check.py |
| R2.H2 | Analytic projected covariance implication; scalar contrast checked. Uniform Wilson covariance OPEN | WilsonPosterior.contrast_square |
| R2.H3 | Analytic time-cut identity, no independent tilted means | companion/defect-interpolation.md |
| R3.H1–H3 | Analytic 1+1D circle harmonic expansion and uniform criterion; actual reduced Wilson numerical coefficients, exact rational series. Full Haar/Bessel Lean not done | companion/circle-wilson.md and evidence/check.json |
| G5 | All six named Lean declarations accepted; standard axioms only (propext, Classical.choice, Quot.sound), SHA256 and blobs matched | evidence/KERNEL_RECEIPT.json |
| Physical 3+1D W6-D1 | OPEN, no continuum gap or deterministic fine-filtration budget | manuscript.md |
