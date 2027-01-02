# UQSD-02: One-step causal support for a discrete wave stencil

Ilakkuvaselvi Manoharan | Independent Researcher | ORCID 0009-0008-8073-5416

Date 2026-12-28 | Version 0.1 | CC BY 4.0 manuscript | Research note, not peer reviewed

## Abstract
This note addresses objective UQSD-02: Emergence of waves from discrete local interactions. It proves a restricted mathematical result: If u and v vanish for x>r, W vanishes for x>r+1. Local agreement at x-1,x+1 and on v(x) implies equal outputs. The result is a supporting construction, not a proof of a universal quantum substrate; The one-step stencil result is exact; extension to general interacting quantum graphs and a continuum limit is unproved. The formal source is independently reproducible with Lean core/Std.

## 1. Background and research question
The UQSD program asks whether geometry, matter, radiation and measurement records can emerge from one microscopic quantum interaction rule. Arrighi, Forets and Nesme, The Dirac equation as a quantum walk (2013), https://arxiv.org/abs/1307.3524 The present note isolates a small reviewable algebraic prerequisite. The mathematical result is a standard/model-specific supporting identity, not a claim of novelty over the cited literature. Conceptual dependencies: UQSD-01.

## 2. Definitions and assumptions
On the integer chain let u,v: Z -> Z be consecutive time slices and W(u,v)(x)=u(x-1)+u(x+1)-v(x). This is a nearest-neighbor recurrence, not a quantum unitary.

## 3. Theorem (restricted) and proof
If u and v vanish for x>r, W vanishes for x>r+1. Local agreement at x-1,x+1 and on v(x) implies equal outputs.
For x>r+1, x-1,x+1,x all exceed r. Substitution sets all three summands to zero. The bound is sharp: u(r)=1, all other values zero, v=0, gives W(r+1)=1. Repeating the lemma yields the corresponding right-moving finite cone when both initial slices lie in the same half-line.

## 4. Atomic research decomposition
- UQSD-02.01 — Define discrete time evolution.
- UQSD-02.02 — Prove one-step locality.
- UQSD-02.03 — Iterate two-sided support bounds.
- UQSD-02.04 — Derive a discrete energy.
- UQSD-02.05 — Construct a unitary quantum walk.
- UQSD-02.06 — Establish a continuum PDE limit with stability..
These tasks are a dependency-aware backlog, not all verified. Only the exact Lean statements and matching analytical proof in section 3 are complete in the specified restricted model; physical extensions are open.

## 5. Formalization and reproducibility
Exact source: lean/Lean.lean. Toolchain: Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release). Compiler and axiom audit: evidence/lean.log. Regression script: experiments/check.py. Result: 130 synthetic assertions passed. Synthetic tests are not empirical evidence. Run lean lean/Lean.lean and python experiments/check.py from this directory. Audit: 2 printed theorem entries; no sorryAx or added axioms. Built-in Lean foundational axioms are listed verbatim in the log. Earlier compiler failures, if any, are preserved separately. SHA256SUMS covers the immutable payload.

## 6. Residual hypothesis and limits
H-UQSD-02: Does a graph-changing unitary yield finite physical propagation and the observed dispersion of waves?
The one-step stencil result is exact; extension to general interacting quantum graphs and a continuum limit is unproved. No new observation, experimental result, or claim of complete unification is made. Next step: resolve the first unfinished task in section 4 by specifying the physical dynamics and exact mathematical target, then derive and formalize it.

## References
Arrighi, Forets and Nesme, The Dirac equation as a quantum walk (2013), https://arxiv.org/abs/1307.3524
Rovelli and Smolin, Discreteness of area and volume in quantum gravity (1995), https://arxiv.org/abs/gr-qc/9411005; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219.

## Disclosure and metadata
Conceptual direction supplied by the named author; mathematical drafting, restricted Lean formalizations, and synthetic testing were AI-assisted. Author-specific review has not been independently attested for this new manuscript. Manuscript license CC BY 4.0 where permitted; no third-party code relicensing. DOI unassigned; no peer-review or venue acceptance claimed.
