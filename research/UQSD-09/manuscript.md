# UQSD-09: Gauge invariance of additive plaquette flux

Ilakkuvaselvi Manoharan | Independent Researcher | ORCID 0009-0008-8073-5416

Date 2026-12-28 | Version 0.1 | CC BY 4.0 manuscript | Research note, not peer reviewed

## Abstract
This note addresses objective UQSD-09: Curvature from microscopic quantum interactions. It proves a restricted mathematical result: F is invariant under all vertex potential shifts; a pure gradient connection has F=0. The result is a supporting construction, not a proof of a universal quantum substrate; Additive integer flux is a discrete curvature analogue, not the Riemann tensor or full LQG holonomy. The formal source is independently reproducible with Lean core/Std.

## 1. Background and research question
The UQSD program asks whether geometry, matter, radiation and measurement records can emerge from one microscopic quantum interaction rule. Rovelli and Smolin (1995), https://arxiv.org/abs/gr-qc/9505006; Regge calculus, https://mathworld.wolfram.com/ReggeCalculus.html The present note isolates a small reviewable algebraic prerequisite. The mathematical result is a standard/model-specific supporting identity, not a claim of novelty over the cited literature. Conceptual dependencies: UQSD-01, UQSD-07.

## 2. Definitions and assumptions
An oriented square has edges a:p->q, b:q->r, c:s->r, d:p->s with integer additive connection. F=a+b-c-d. Vertex potentials shift each edge by endpoint potential minus start potential.

## 3. Theorem (restricted) and proof
F is invariant under all vertex potential shifts; a pure gradient connection has F=0.
Substitute a+q-p,b+r-q,c+r-s,d+s-p: every vertex potential appears once positively and once negatively. With a=q-p etc. the flux is zero. A connection with a=1 and b=c=d=0 gives F=1, so nonzero curvature-like flux can occur in this model.

## 4. Atomic research decomposition
- UQSD-09.01 — Define oriented edge cochain.
- UQSD-09.02 — Define plaquette coboundary.
- UQSD-09.03 — Prove gauge invariance.
- UQSD-09.04 — Prove pure gauge flatness.
- UQSD-09.05 — Extend to compact/nonabelian parallel transport.
- UQSD-09.06 — Derive continuum curvature with controlled scale normalization..
These tasks are a dependency-aware backlog, not all verified. Only the exact Lean statements and matching analytical proof in section 3 are complete in the specified restricted model; physical extensions are open.

## 5. Formalization and reproducibility
Exact source: lean/Lean.lean. Toolchain: Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release). Compiler and axiom audit: evidence/lean.log. Regression script: experiments/check.py. Result: 2000 synthetic assertions passed. Synthetic tests are not empirical evidence. Run lean lean/Lean.lean and python experiments/check.py from this directory. Audit: 2 printed theorem entries; no sorryAx or added axioms. Built-in Lean foundational axioms are listed verbatim in the log. Earlier compiler failures, if any, are preserved separately. SHA256SUMS covers the immutable payload.

## 6. Residual hypothesis and limits
H-UQSD-09: Does the graph connection arise from geometry and converge to Levi-Civita curvature with the correct tensor symmetries?
Additive integer flux is a discrete curvature analogue, not the Riemann tensor or full LQG holonomy. No new observation, experimental result, or claim of complete unification is made. Next step: resolve the first unfinished task in section 4 by specifying the physical dynamics and exact mathematical target, then derive and formalize it.

## References
Rovelli and Smolin (1995), https://arxiv.org/abs/gr-qc/9505006; Regge calculus, https://mathworld.wolfram.com/ReggeCalculus.html
Rovelli and Smolin, Discreteness of area and volume in quantum gravity (1995), https://arxiv.org/abs/gr-qc/9411005; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219.

## Disclosure and metadata
Conceptual direction supplied by the named author; mathematical drafting, restricted Lean formalizations, and synthetic testing were AI-assisted. Author-specific review has not been independently attested for this new manuscript. Manuscript license CC BY 4.0 where permitted; no third-party code relicensing. DOI unassigned; no peer-review or venue acceptance claimed.
