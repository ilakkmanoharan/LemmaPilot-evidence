# UQSD-04: Orthogonal detector records eliminate a cross term

Ilakkuvaselvi Manoharan | Independent Researcher | ORCID 0009-0008-8073-5416

Date 2026-12-28 | Version 0.1 | CC BY 4.0 manuscript | Research note, not peer reviewed

## Abstract
This note addresses objective UQSD-04: Wave-particle complementarity from detector-substrate interactions. It proves a restricted mathematical result: The cross term is zero for r!=s and equals a*b for r=s. The result is a supporting construction, not a proof of a universal quantum substrate; The Lean proof covers two discrete pointer labels and integer cross terms, not the full quantum measurement problem. The formal source is independently reproducible with Lean core/Std.

## 1. Background and research question
The UQSD program asks whether geometry, matter, radiation and measurement records can emerge from one microscopic quantum interaction rule. Englert, Fringe Visibility and Which-Way Information: An Inequality (1996), https://doi.org/10.1103/PhysRevLett.77.2154 The present note isolates a small reviewable algebraic prerequisite. The mathematical result is a standard/model-specific supporting identity, not a claim of novelty over the cited literature. Conceptual dependencies: UQSD-01.

## 2. Definitions and assumptions
Labels r,s are Boolean orthogonal pointer states. For real integer scalar amplitudes a,b define A_r(t)=a if t=r and zero otherwise. The cross term is the sum over t=false,true of A_r(t) B_s(t).

## 3. Theorem (restricted) and proof
The cross term is zero for r!=s and equals a*b for r=s.
Expand the two terms. Distinct labels make one factor zero at each t; identical labels leave exactly one product. This is the finite real-coordinate instance of partial tracing over orthogonal records. Equal labels preserve the cross term, so an interaction alone need not erase interference.

## 4. Atomic research decomposition
- UQSD-04.01 — Define normalized complex two-path states.
- UQSD-04.02 — Formalize pointer basis.
- UQSD-04.03 — Evaluate partial trace.
- UQSD-04.04 — Extend to nonorthogonal records.
- UQSD-04.05 — Derive visibility-distinguishability inequality under its assumptions.
- UQSD-04.06 — Compare reversible and irreversible instruments..
These tasks are a dependency-aware backlog, not all verified. Only the exact Lean statements and matching analytical proof in section 3 are complete in the specified restricted model; physical extensions are open.

## 5. Formalization and reproducibility
Exact source: lean/Lean.lean. Toolchain: Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release). Compiler and axiom audit: evidence/lean.log. Regression script: experiments/check.py. Result: 484 synthetic assertions passed. Synthetic tests are not empirical evidence. Run lean lean/Lean.lean and python experiments/check.py from this directory. Audit: 2 printed theorem entries; no sorryAx or added axioms. Built-in Lean foundational axioms are listed verbatim in the log. Earlier compiler failures, if any, are preserved separately. SHA256SUMS covers the immutable payload.

## 6. Residual hypothesis and limits
H-UQSD-04: Does an underlying graph yield apparatus records and the Born probabilities, rather than merely encoding them?
The Lean proof covers two discrete pointer labels and integer cross terms, not the full quantum measurement problem. No new observation, experimental result, or claim of complete unification is made. Next step: resolve the first unfinished task in section 4 by specifying the physical dynamics and exact mathematical target, then derive and formalize it.

## References
Englert, Fringe Visibility and Which-Way Information: An Inequality (1996), https://doi.org/10.1103/PhysRevLett.77.2154
Rovelli and Smolin, Discreteness of area and volume in quantum gravity (1995), https://arxiv.org/abs/gr-qc/9411005; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219.

## Disclosure and metadata
Conceptual direction supplied by the named author; mathematical drafting, restricted Lean formalizations, and synthetic testing were AI-assisted. Author-specific review has not been independently attested for this new manuscript. Manuscript license CC BY 4.0 where permitted; no third-party code relicensing. DOI unassigned; no peer-review or venue acceptance claimed.
