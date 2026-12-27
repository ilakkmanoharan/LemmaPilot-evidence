# CCGV restricted core Lean verification receipt

**Observed result:** PASS, exact pinned source on LemmaPilot commit `fe78ff22bc9bcebb205a32e44266f115e3f0f731`. [GitHub Actions run 52182552895](https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/52182552895), [job 161363218462](https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/52182552895/job/161363218462). Lean 4.33.1, compiler commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6. Source SHA-256 `6691761072cc1e25f14e15381d452175c10fd69be476f757cd1f382ba769c5f6`; original exact [source](https://github.com/ilakkmanoharan/LemmaPilot/blob/fe78ff22bc9bcebb205a32e44266f115e3f0f731/new-conjectures-catelog/CCGV_core_candidate.lean) (private source; public same bytes in this folder). Existing proof-jobs test called real Lean, parsed each exact theorem and allowed axiom list, and passed seven tests. No workflow permissions changed.

Verified exact declarations (all report propext, Quot.sound; no sorryAx or custom axioms):
- CCGVCore.scaled_radial_recurrence: q^n r(n) = p^n r(0) under cross-multiplied step equality.
- CCGVCore.scaled_radial_bound: q^n r(n) <= p^n r(0) under cross-multiplied step inequality.
- CCGVCore.radial_scale_commutes: scalar natural multiplication commutes with scaling.

These are discrete natural-number algebraic support for CCGV-01, CCGV-04 and CCGV-10. To use a ratio p/q, q must be positive; the checked cross-multiplied statements themselves allow q=0. They do not establish capture from actual gravitational dynamics, arbitrary real or complex contraction, or universal Collatz convergence. Original Mathlib candidates remain unverified. Author and independent review are separate from the kernel check. See exact audit excerpt and source in this directory.
