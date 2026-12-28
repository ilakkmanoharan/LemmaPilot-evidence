# UQSD-08: Centered stencil parity and cancellation of odd terms

Ilakkuvaselvi Manoharan | Independent Researcher | ORCID 0009-0008-8073-5416

Date 2026-12-28 | Version 0.1 | CC BY 4.0 manuscript | Research note, not peer reviewed

## Abstract
This note addresses objective UQSD-08: Emergent Lorentz symmetry. It proves a restricted mathematical result: S_f(-k)=S_f(k); if f(-k)=-f(k) and f(0)=0, then S_f(k)=0. The result is a supporting construction, not a proof of a universal quantum substrate; Only algebraic parity is kernel-checked; no Lorentz invariance is established. The formal source is independently reproducible with Lean core/Std.

## 1. Background and research question
The UQSD program asks whether geometry, matter, radiation and measurement records can emerge from one microscopic quantum interaction rule. Arrighi, Forets and Nesme (2013), https://arxiv.org/abs/1307.3524 The present note isolates a small reviewable algebraic prerequisite. The mathematical result is a standard/model-specific supporting identity, not a claim of novelty over the cited literature. Conceptual dependencies: UQSD-02, UQSD-06, UQSD-07.

## 2. Definitions and assumptions
For any integer-valued f on Z define S_f(k)=f(k)+f(-k)-2f(0). For the usual centered lattice Laplacian the Fourier symbol is 2cos(ka)-2; the algebraic lemma uses integer f.

## 3. Theorem (restricted) and proof
S_f(-k)=S_f(k); if f(-k)=-f(k) and f(0)=0, then S_f(k)=0.
Negating k swaps the first two summands and leaves the center fixed. Under oddness they sum to zero. For the centered stencil the real Taylor expansion yields (2cos(ka)-2)/a²=-k²+O(a² k⁴) at fixed k. This supplies a low-frequency consistency check, not boost invariance. A fixed lattice still singles out a microscopic frame.

## 4. Atomic research decomposition
- UQSD-08.01 — Prove parity cancellation.
- UQSD-08.02 — Formulate dispersion scaling.
- UQSD-08.03 — Bound Taylor remainder.
- UQSD-08.04 — Derive equal limiting speeds across directions.
- UQSD-08.05 — Check anisotropy.
- UQSD-08.06 — Demonstrate Lorentz-covariant dynamics and address fermion doubling..
These tasks are a dependency-aware backlog, not all verified. Only the exact Lean statements and matching analytical proof in section 3 are complete in the specified restricted model; physical extensions are open.

## 5. Formalization and reproducibility
Exact source: lean/Lean.lean. Toolchain: Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release). Compiler and axiom audit: evidence/lean.log. Regression script: experiments/check.py. Result: 2222 synthetic assertions passed. Synthetic tests are not empirical evidence. Run lean lean/Lean.lean and python experiments/check.py from this directory. Audit: 2 printed theorem entries; no sorryAx or added axioms. Built-in Lean foundational axioms are listed verbatim in the log. Earlier compiler failures, if any, are preserved separately. SHA256SUMS covers the immutable payload.

## 6. Residual hypothesis and limits
H-UQSD-08: Do all physical sectors share a Lorentz-invariant continuum limit with controlled symmetry-breaking corrections?
Only algebraic parity is kernel-checked; no Lorentz invariance is established. No new observation, experimental result, or claim of complete unification is made. Next step: resolve the first unfinished task in section 4 by specifying the physical dynamics and exact mathematical target, then derive and formalize it.

## References
Arrighi, Forets and Nesme (2013), https://arxiv.org/abs/1307.3524
Rovelli and Smolin, Discreteness of area and volume in quantum gravity (1995), https://arxiv.org/abs/gr-qc/9411005; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219.

## Disclosure and metadata
Conceptual direction supplied by the named author; mathematical drafting, restricted Lean formalizations, and synthetic testing were AI-assisted. Author-specific review has not been independently attested for this new manuscript. Manuscript license CC BY 4.0 where permitted; no third-party code relicensing. DOI unassigned; no peer-review or venue acceptance claimed.
