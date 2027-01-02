# UQSD-03: Antisymmetric dark mode on a three-vertex star

Ilakkuvaselvi Manoharan | Independent Researcher | ORCID 0009-0008-8073-5416

Date 2026-12-28 | Version 0.1 | CC BY 4.0 manuscript | Research note, not peer reviewed

## Abstract
This note addresses objective UQSD-03: Stable localized particle excitations. It proves a restricted mathematical result: For every a, A(0,a,-a)=0, and the vector is nonzero if a is nonzero. The result is a supporting construction, not a proof of a universal quantum substrate; The certified theorem concerns the adjacency kernel; exponential time evolution is a standard analytical consequence only, not Lean-checked. The formal source is independently reproducible with Lean core/Std.

## 1. Background and research question
The UQSD program asks whether geometry, matter, radiation and measurement records can emerge from one microscopic quantum interaction rule. Arrighi, Facchini and Forets, Quantum walking in curved spacetime (2015), https://arxiv.org/abs/1505.07023 The present note isolates a small reviewable algebraic prerequisite. The mathematical result is a standard/model-specific supporting identity, not a claim of novelty over the cited literature. Conceptual dependencies: UQSD-01, UQSD-02.

## 2. Definitions and assumptions
The adjacency action on one central site c and equal-coupled leaves l,r is A(c,l,r)=(l+r,c,c). Work over integer coordinates; the same algebra extends analytically to complex amplitudes.

## 3. Theorem (restricted) and proof
For every a, A(0,a,-a)=0, and the vector is nonzero if a is nonzero.
The leaf amplitudes sum to zero, while both outgoing values equal the zero central coordinate. For H=A regarded as a Hermitian complex matrix, a zero eigenvector is stationary under exp(-itH). Symmetry breaking, e.g. unequal central weights 1 and 2, maps (0,1,-1) to a nonzero central amplitude, so exact localization is not automatic.

## 4. Atomic research decomposition
- UQSD-03.01 — Define graph adjacency.
- UQSD-03.02 — Construct compact eigenvectors.
- UQSD-03.03 — Prove nonzero support.
- UQSD-03.04 — Quantify symmetry-breaking leakage.
- UQSD-03.05 — Prove stability under perturbed Hamiltonians.
- UQSD-03.06 — Investigate interacting excitations and emergent particle statistics..
These tasks are a dependency-aware backlog, not all verified. Only the exact Lean statements and matching analytical proof in section 3 are complete in the specified restricted model; physical extensions are open.

## 5. Formalization and reproducibility
Exact source: lean/Lean.lean. Toolchain: Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release). Compiler and axiom audit: evidence/lean.log. Regression script: experiments/check.py. Result: 401 synthetic assertions passed. Synthetic tests are not empirical evidence. Run lean lean/Lean.lean and python experiments/check.py from this directory. Audit: 2 printed theorem entries; no sorryAx or added axioms. Built-in Lean foundational axioms are listed verbatim in the log. Earlier compiler failures, if any, are preserved separately. SHA256SUMS covers the immutable payload.

## 6. Residual hypothesis and limits
H-UQSD-03: Do stable localized excitations of a universal graph reproduce masses, charges and particle statistics?
The certified theorem concerns the adjacency kernel; exponential time evolution is a standard analytical consequence only, not Lean-checked. No new observation, experimental result, or claim of complete unification is made. Next step: resolve the first unfinished task in section 4 by specifying the physical dynamics and exact mathematical target, then derive and formalize it.

## References
Arrighi, Facchini and Forets, Quantum walking in curved spacetime (2015), https://arxiv.org/abs/1505.07023
Rovelli and Smolin, Discreteness of area and volume in quantum gravity (1995), https://arxiv.org/abs/gr-qc/9411005; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219.

## Disclosure and metadata
Conceptual direction supplied by the named author; mathematical drafting, restricted Lean formalizations, and synthetic testing were AI-assisted. Author-specific review has not been independently attested for this new manuscript. Manuscript license CC BY 4.0 where permitted; no third-party code relicensing. DOI unassigned; no peer-review or venue acceptance claimed.
