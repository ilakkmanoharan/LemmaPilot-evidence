# W6-D1.R3.H9.R1.H1 — component verification
Statement: Each odd signed cube has energy >= 6-3 sqrt(3), sharp on an isolated cube; U_sigma >= (6-3 sqrt(3)) N_odd/4 under nonnegative deficits and incidence cap four. Dependencies: R1 product and reconstruction; SU(2) angle triangle inequality, convexity and Jensen; lattice incidence counting; only isolated-cube sharpness. Analytical argument in frustration.md. No full formal theorem; two helper declarations below are unexecuted.
- WilsonCube.sharp_constant_bounds: 0 < 6-3 sqrt(3) and 6-3 sqrt(3)<1. Candidate scalar interval, not full angle inequality.
- WilsonCube.incidence_energy_lower: given c*n<=s and s<=4*u, c*n/4<=u. Candidate scalar implication, assumes actual local and incidence bounds.
Exact candidate SHA256 in evidence/CHECKER_STATUS.md and H1-SHA256SUMS. Reproduction, pin, unavailable kernel, no axiom verdict, and tests documented there. Floating residual checks only, no Gibbs data.
