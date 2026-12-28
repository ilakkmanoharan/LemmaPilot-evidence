# UQSD-06: Constant and affine null modes of a chain Laplacian

Ilakkuvaselvi Manoharan | Independent Researcher | ORCID 0009-0008-8073-5416

Date 2026-12-28 | Version 0.1 | CC BY 4.0 manuscript | Research note, not peer reviewed

## Abstract
This note addresses objective UQSD-06: Emergence of acoustic and electromagnetic excitation models. It proves a restricted mathematical result: Every affine integer field u(x)=a*x+b is annihilated by L. The result is a supporting construction, not a proof of a universal quantum substrate; The exact scalar chain lemma does not derive electromagnetism or show photons and phonons are identical. The formal source is independently reproducible with Lean core/Std.

## 1. Background and research question
The UQSD program asks whether geometry, matter, radiation and measurement records can emerge from one microscopic quantum interaction rule. Arrighi et al. (2013), https://arxiv.org/abs/1307.3524 The present note isolates a small reviewable algebraic prerequisite. The mathematical result is a standard/model-specific supporting identity, not a claim of novelty over the cited literature. Conceptual dependencies: UQSD-02.

## 2. Definitions and assumptions
Define L u(x)=u(x-1)-2u(x)+u(x+1) on Z. For an ideal harmonic chain with positive mass m and stiffness K, m d²u/dt²=K L u; the second equation is analytical background.

## 3. Theorem (restricted) and proof
Every affine integer field u(x)=a*x+b is annihilated by L.
Expand the three terms; coefficients of a*x, a and b cancel. A quadratic field u(x)=x*x gives L u=2, so zero curvature is special to affine fields. A plane-wave ansatz in the harmonic chain gives omega²=(4K/m)sin²(ka/2), with lattice spacing denoted a in that formula; this standard analytic dispersion is not the Lean theorem.

## 4. Atomic research decomposition
- UQSD-06.01 — Define quadratic graph energy.
- UQSD-06.02 — Derive harmonic-chain equation.
- UQSD-06.03 — Prove stencil consistency.
- UQSD-06.04 — Analyze acoustic dispersion.
- UQSD-06.05 — Identify transverse gauge degrees of freedom.
- UQSD-06.06 — Derive Maxwell constraints and continuum propagation rather than identify phonons with photons..
These tasks are a dependency-aware backlog, not all verified. Only the exact Lean statements and matching analytical proof in section 3 are complete in the specified restricted model; physical extensions are open.

## 5. Formalization and reproducibility
Exact source: lean/Lean.lean. Toolchain: Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release). Compiler and axiom audit: evidence/lean.log. Regression script: experiments/check.py. Result: 1331 synthetic assertions passed. Synthetic tests are not empirical evidence. Run lean lean/Lean.lean and python experiments/check.py from this directory. Audit: 2 printed theorem entries; no sorryAx or added axioms. Built-in Lean foundational axioms are listed verbatim in the log. Earlier compiler failures, if any, are preserved separately. SHA256SUMS covers the immutable payload.

## 6. Residual hypothesis and limits
H-UQSD-06: Can one microscopic action generate both elastic acoustic modes in matter and independent massless transverse gauge excitations?
The exact scalar chain lemma does not derive electromagnetism or show photons and phonons are identical. No new observation, experimental result, or claim of complete unification is made. Next step: resolve the first unfinished task in section 4 by specifying the physical dynamics and exact mathematical target, then derive and formalize it.

## References
Arrighi et al. (2013), https://arxiv.org/abs/1307.3524
Rovelli and Smolin, Discreteness of area and volume in quantum gravity (1995), https://arxiv.org/abs/gr-qc/9411005; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219.

## Disclosure and metadata
Conceptual direction supplied by the named author; mathematical drafting, restricted Lean formalizations, and synthetic testing were AI-assisted. Author-specific review has not been independently attested for this new manuscript. Manuscript license CC BY 4.0 where permitted; no third-party code relicensing. DOI unassigned; no peer-review or venue acceptance claimed.
