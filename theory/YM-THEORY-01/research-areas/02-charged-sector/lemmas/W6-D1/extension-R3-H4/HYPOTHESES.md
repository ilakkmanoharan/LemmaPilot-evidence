# W6-D1.R3.H4 hypothesis index

- R1.H1: Single-link fixed-environment SU(2) Wilson conditional p_a(q) ∝ exp(a·q), normalized Haar S³. For a=ru, b=sv, exact KL is Bψ(s,r)+s A(r)(1-u·v); 0 ≤ Bψ ≤ (s-r)²/2, 0 ≤ A ≤ 1. Analytic proof in companion/local.md; requires normalized Haar and fixed staple environment, not a full physical path.
- R2.H1: For two finite common-history laws of such conditionals with common initial/residual representation and a common measurable pushforward to endpoints, endpoint KL is bounded by initial/residual KL plus expected sum of the radial/angular budgets. Analytic conditional proof in companion/chain.md. Uniform radial, angular, initial/residual and representation assumptions remain open for physical Wilson twists. At equal radius antipodal staples exhibit order-radius KL; no physical-twist counterexample claimed.
- Candidate scalar helpers: directional_bound, angular_radial_budget, equal_radius_cost. These do not prove R1.H1 or R2.H1. No executable Lean toolchain available, no axiom verdict.

Canonical scientific IDs are W6-D1.R3.H4.R1.H1 (local theorem) and W6-D1.R3.H4.R2.H1 (path theorem). The offline batch gate uses component graph node IDs W6-D1.R3.H4.R1 and W6-D1.R3.H4.R1.H2 solely as workflow aliases; they must never be used as scientific hypothesis IDs or official target identifiers. See IDENTITIES.json.
