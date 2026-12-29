# W6-D1.R3.H7 per-hypothesis verification matrix

Observed 2026-12-29 UTC; exact Git commits recorded upon staging in BATCH_REGISTRATION.json. SHA256 identifies source bytes regardless of commit. Predecessors H4 #59, H5 #64, H6 #66, whose current-head formal and stack gates must independently clear.

| Stable IDs | Exact claim and dependency | Source SHA256 | Status and scope |
|---|---|---|---|
| R1.H1 | Under positive continuous densities on a shared finite compact product, condition at the same prefix and couple the two complement laws; projected conditional KL is bounded by the paired kernel KL integral. | companion/mixture.md `964db8550e569b8c8a6b3d5e66e06e46d36a3b0bf04bd17924bcb9bf218f9ae6` | analytic density/Fubini/Jensen proof, full Lean measure theory open; discrete analog only. |
| R2.H1 | Under the signed finite SU(2) shared independent-link assumptions and R1.H1, full field KL is bounded by summed expected exact staple kernel KL; common endpoint KL is no larger. | companion/wilson.md `c58b79f5b50932c7f29fd49758118d78af5dd380f352e40584cc42ac02ea53b7` | conditional analytic; no proof of physical endpoint identification or uniform budget. |
| R3.H1 | Actual physical endpoint common-pushforward identification or necessary richer lift. | HYPOTHESES.md `7d5aa0fe19614208b57f035617a7893c9284e276d9dee2701e5b45ca2e91ec08` | open; no proof. |
| R3.H2 | Uniform expected summed couplings/staple costs, all volume/cutoff, exceptional histories retained. | same | open; no proof. |
| R3.H3 | Actual overlap, neutral and continuum/OS reconstruction implications. | same | open; no proof. |

## Named candidate declarations (separate scope)

File formal/RevealBudget.lean SHA256 `650d509e0724bddf350000517cd104782fab96e9a3e8a63895894bd5ab996957`.
- WilsonReveal.weighted_cost_le: pointwise real cost inequality and nonnegative finite weights imply weighted sum inequality. Depends only on named assumptions and Mathlib finite sums. Candidate for scalar bookkeeping supporting R1, not the KL theorem. Kernel unexecuted, axioms unobserved.
- WilsonReveal.endpoint_cost_le: given endpoint ≤ full KL, an assumed chain sum identity and individual term inequalities, conclude endpoint ≤ summed costs. Candidate for scalar bookkeeping supporting R2, not Gibbs or measure theory. Kernel unexecuted, axioms unobserved.

Pinned Lean v4.19.0 / Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; exact reproduction command in evidence/CHECKER_STATUS.md SHA256 `a0b4283072bca3640042a795b6e9a31a1213b526988ba84f1fc3d1ef4929d78a`. Actual local synthetic regression evidence/synthetic.json SHA256 `3849bbd50cf8be8f17ff886a390073bdceeb45f2b255b61b657218a540c50c26`: 180 positive categorical table pairs and 1,860 prefix cases; plus an identical Ising example. Neither experiment nor scalar candidate proves actual Wilson estimates. No checker/axiom verdict, no official receipt. See PUBLICATION_RECEIPTS.md for concrete routing and next actions.
