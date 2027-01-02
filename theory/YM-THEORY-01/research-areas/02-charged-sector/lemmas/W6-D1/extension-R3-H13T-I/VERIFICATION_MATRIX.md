# H13T-I verification matrix

- R01.H01: analytic center-fixed flat configuration and product Haar neighborhood argument; independent review pending, no Lean formalization of SU(2) or Haar.
- R02.H01: analytic conditional midpoint independence and product/tail bounds for exact finite neutral bridge; no Lean formalization of the conditional integral.
- P01 candidate: WilsonMidpoint.two_edge_good and WilsonMidpoint.conditional_mixture (scalar only); pinned Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; **NOT kernel checked** at initial packet creation. Actual job and axiom readback required before proof PR or reuse.
- Exact rational scalar regression: 2,200 checks passed (experiments/check.py, evidence/check.json); not Wilson simulation.
- Continuum weak-coupling uniformity: OPEN; global lower bound degenerates at physical time scale.
- Existing H13T-H predecessor job 52697439641 verified only that prior packet's three scalar declarations, not these new candidates.
