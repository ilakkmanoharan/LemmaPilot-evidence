# UQSD-10: Oriented cube Bianchi cancellation for additive curvature

Ilakkuvaselvi Manoharan | Independent Researcher | ORCID 0009-0008-8073-5416

Date 2026-12-28 | Version 0.1 | CC BY 4.0 manuscript | Research note, not peer reviewed

## Abstract
This note addresses objective UQSD-10: Einstein equation continuum limit. It proves a restricted mathematical result: The oriented sum of six face fluxes, difference in yz faces minus difference in xz faces plus difference in xy faces, vanishes identically for arbitrary twelve integer edge values. The result is a supporting construction, not a proof of a universal quantum substrate; The Lean theorem is abelian discrete Bianchi cancellation, not contracted Einstein-Bianchi identities nor the Einstein equations. The formal source is independently reproducible with Lean core/Std.

## 1. Background and research question
The UQSD program asks whether geometry, matter, radiation and measurement records can emerge from one microscopic quantum interaction rule. Regge calculus, https://mathworld.wolfram.com/ReggeCalculus.html; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219 The present note isolates a small reviewable algebraic prerequisite. The mathematical result is a standard/model-specific supporting identity, not a claim of novelty over the cited literature. Conceptual dependencies: UQSD-09.

## 2. Definitions and assumptions
On a unit oriented cube use x_ij with (y,z) indices, y_ij with (x,z) indices and z_ij with (x,y) indices. The face flux in directions u,v is F(a,b,c,d)=a+b-c-d in positive orientation.

## 3. Theorem (restricted) and proof
The oriented sum of six face fluxes, difference in yz faces minus difference in xz faces plus difference in xy faces, vanishes identically for arbitrary twelve integer edge values.
Expand all six fluxes. Each oriented edge appears twice with opposite signs, giving zero. The theorem is the elementary coboundary-square identity on a cube; it depends on consistent orientation. Reversing only one nonzero face invalidates cancellation. It is a consistency obligation on any proposed discrete conservation structure.

## 4. Atomic research decomposition
- UQSD-10.01 — Define oriented cell complex.
- UQSD-10.02 — Prove boundary-of-boundary.
- UQSD-10.03 — Prove cube identity.
- UQSD-10.04 — Construct a discrete gravitational action.
- UQSD-10.05 — Derive variation and conserved sources.
- UQSD-10.06 — Prove nondegenerate Lorentzian convergence and identify Einstein equations..
These tasks are a dependency-aware backlog, not all verified. Only the exact Lean statements and matching analytical proof in section 3 are complete in the specified restricted model; physical extensions are open.

## 5. Formalization and reproducibility
Exact source: lean/Lean.lean. Toolchain: Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release). Compiler and axiom audit: evidence/lean.log. Regression script: experiments/check.py. Result: 1000 synthetic assertions passed. Synthetic tests are not empirical evidence. Run lean lean/Lean.lean and python experiments/check.py from this directory. Audit: 1 printed theorem entries; no sorryAx or added axioms. Built-in Lean foundational axioms are listed verbatim in the log. Earlier compiler failures, if any, are preserved separately. SHA256SUMS covers the immutable payload.

## 6. Residual hypothesis and limits
H-UQSD-10: Can an underlying quantum graph yield the Einstein-Hilbert continuum dynamics and stress-energy conservation, rather than only a discrete algebraic identity?
The Lean theorem is abelian discrete Bianchi cancellation, not contracted Einstein-Bianchi identities nor the Einstein equations. No new observation, experimental result, or claim of complete unification is made. Next step: resolve the first unfinished task in section 4 by specifying the physical dynamics and exact mathematical target, then derive and formalize it.

## References
Regge calculus, https://mathworld.wolfram.com/ReggeCalculus.html; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219
Rovelli and Smolin, Discreteness of area and volume in quantum gravity (1995), https://arxiv.org/abs/gr-qc/9411005; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219.

## Disclosure and metadata
Conceptual direction supplied by the named author; mathematical drafting, restricted Lean formalizations, and synthetic testing were AI-assisted. Author-specific review has not been independently attested for this new manuscript. Manuscript license CC BY 4.0 where permitted; no third-party code relicensing. DOI unassigned; no peer-review or venue acceptance claimed.
