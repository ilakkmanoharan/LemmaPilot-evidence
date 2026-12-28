# UQSD-07: Metric axioms for the integer-chain path distance

Ilakkuvaselvi Manoharan | Independent Researcher | ORCID 0009-0008-8073-5416

Date 2026-12-28 | Version 0.1 | CC BY 4.0 manuscript | Research note, not peer reviewed

## Abstract
This note addresses objective UQSD-07: Emergent spacetime metric from quantum network connectivity. It proves a restricted mathematical result: The integer-chain distance is nonnegative, symmetric, separates points and satisfies the triangle inequality. The result is a supporting construction, not a proof of a universal quantum substrate; A spatial path metric is established only on an integer chain; it is neither emergent curvature nor a spacetime metric. The formal source is independently reproducible with Lean core/Std.

## 1. Background and research question
The UQSD program asks whether geometry, matter, radiation and measurement records can emerge from one microscopic quantum interaction rule. Arrighi, Di Molfetta and Facchini, Quantum walking in curved spacetime: discrete metric (2018), https://quantum-journal.org/papers/q-2018-08-22-84/ The present note isolates a small reviewable algebraic prerequisite. The mathematical result is a standard/model-specific supporting identity, not a claim of novelty over the cited literature. Conceptual dependencies: UQSD-01, UQSD-02.

## 2. Definitions and assumptions
On the unweighted integer line, d(x,y)=y-x if x<=y and x-y otherwise. This equals the shortest number of nearest-neighbor edges; time and Lorentzian signature are not included.

## 3. Theorem (restricted) and proof
The integer-chain distance is nonnegative, symmetric, separates points and satisfies the triangle inequality.
Split cases according to order. Nonnegativity follows from the chosen signed difference; symmetry swaps differences; d=0 iff x=y. For the triangle inequality, each of the eight order branches reduces to linear arithmetic. A disconnected graph has no finite connecting path, so finite metric recovery requires connectivity or an extended distance.

## 4. Atomic research decomposition
- UQSD-07.01 — Define path concatenation and nonnegative cost.
- UQSD-07.02 — Prove shortest-path metric under connectivity.
- UQSD-07.03 — Recover chain distance.
- UQSD-07.04 — Define graph refinement.
- UQSD-07.05 — Establish convergence to a metric space.
- UQSD-07.06 — Recover signature and operational clock from causal data..
These tasks are a dependency-aware backlog, not all verified. Only the exact Lean statements and matching analytical proof in section 3 are complete in the specified restricted model; physical extensions are open.

## 5. Formalization and reproducibility
Exact source: lean/Lean.lean. Toolchain: Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release). Compiler and axiom audit: evidence/lean.log. Regression script: experiments/check.py. Result: 5324 synthetic assertions passed. Synthetic tests are not empirical evidence. Run lean lean/Lean.lean and python experiments/check.py from this directory. Audit: 4 printed theorem entries; no sorryAx or added axioms. Built-in Lean foundational axioms are listed verbatim in the log. Earlier compiler failures, if any, are preserved separately. SHA256SUMS covers the immutable payload.

## 6. Residual hypothesis and limits
H-UQSD-07: Can quantum correlations and causal connectivity dynamically select a nondegenerate Lorentzian metric, including proper time?
A spatial path metric is established only on an integer chain; it is neither emergent curvature nor a spacetime metric. No new observation, experimental result, or claim of complete unification is made. Next step: resolve the first unfinished task in section 4 by specifying the physical dynamics and exact mathematical target, then derive and formalize it.

## References
Arrighi, Di Molfetta and Facchini, Quantum walking in curved spacetime: discrete metric (2018), https://quantum-journal.org/papers/q-2018-08-22-84/
Rovelli and Smolin, Discreteness of area and volume in quantum gravity (1995), https://arxiv.org/abs/gr-qc/9411005; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219.

## Disclosure and metadata
Conceptual direction supplied by the named author; mathematical drafting, restricted Lean formalizations, and synthetic testing were AI-assisted. Author-specific review has not been independently attested for this new manuscript. Manuscript license CC BY 4.0 where permitted; no third-party code relicensing. DOI unassigned; no peer-review or venue acceptance claimed.
