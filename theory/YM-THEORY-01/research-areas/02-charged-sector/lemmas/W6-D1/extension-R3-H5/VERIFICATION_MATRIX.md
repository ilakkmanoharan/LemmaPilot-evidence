# Exact proof scope — 2026-12-29

Packet commit is to be identified by the immutable registration; no self-referential SHA guessed. Candidate file `formal/CurvatureBudget.lean` SHA256 `c464e3cfaf105c36eb257600a57ea6d2e8afcfbbb833cbf9b379526842179994`; Lean 4.19.0 / Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, all candidate declarations unexecuted and axioms unobserved. See HYPOTHESES for complete quantitative statements.

| Scientific ID | Statement / dependency | Proof status | Lean scope / evidence |
|---|---|---|---|
| W6-D1.R3.H5.R1 | Bregman integral Taylor reduction under Hessian bound, bounded support | analytic reduction | no declaration; companion/reduction-local.md |
| W6-D1.R3.H5.R1.H1 | Sharp Haar SU(2) Hessian envelope (R1) | analytic proof; no full Lean formalization | global_cost only: D<=d2/8 implies D<=d2/2; synthetic 512 radii, 4 antipodes, 6 tests; companion/curvature.md |
| W6-D1.R3.H5.R2 | Signed quaternion difference and good/bad local KL bound (R1.H1) | analytic | bad_staple_cost only: beta,S,k nonnegative, S<=2k, D<=beta^2*S^2/8 implies D<=beta^2*k^2/2; 12,288 synthetic product tests; companion/reduction-staple.md |
| W6-D1.R3.H5.R2.H1 | Finite common-history chain KL budget with actual local factors and shared endpoint map (R2) | conditional analytic proof; physical assumptions open | aggregate_budget only: if D<=I+R+G+P, G<=good, P<=bad then D<=I+R+good+bad; 2,048 synthetic local cases are not path samples; companion/history.md |

All three candidates scoped real arithmetic only. No new official target, checker receipt or axiom audit. Numerical evidence `evidence/synthetic.json`; exact file hashes `SHA256SUMS`. Initial/residual, physical shared endpoint and uniform bad-staple/perturbation budgets open. Do not promote conditional status or merge without applicable review and check gates.
