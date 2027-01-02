# UQSD-12: Matched-control contrast cancellation and bias

Ilakkuvaselvi Manoharan | Independent Researcher | ORCID 0009-0008-8073-5416

Date 2026-12-28 | Version 0.1 | CC BY 4.0 manuscript | Research note, not peer reviewed

## Abstract
This note addresses objective UQSD-12: Experimentally distinguishable predictions of a universal substrate. It proves a restricted mathematical result: When b=0, C=e. In general C=e+b, so differential bias cannot be distinguished from effect by this contrast alone. The result is a supporting construction, not a proof of a universal quantum substrate; No experimental dataset or physical prediction amplitude exists yet; exact integer contrast is the only Lean result. The formal source is independently reproducible with Lean core/Std.

## 1. Background and research question
The UQSD program asks whether geometry, matter, radiation and measurement records can emerge from one microscopic quantum interaction rule. Englert (1996), https://doi.org/10.1103/PhysRevLett.77.2154; Arrighi et al. (2013), https://arxiv.org/abs/1307.3524 The present note isolates a small reviewable algebraic prerequisite. The mathematical result is a standard/model-specific supporting identity, not a claim of novelty over the cited literature. Conceptual dependencies: UQSD-04, UQSD-05, UQSD-08, UQSD-10, UQSD-11.

## 2. Definitions and assumptions
Let Y_A0=a, Y_A1=a+d+e+b; let Y_S0=s, Y_S1=s+d. Here d is common drift, e effect, b differential bias, and all are integer-scaled outcomes. Define C=(Y_A1-Y_A0)-(Y_S1-Y_S0).

## 3. Theorem (restricted) and proof
When b=0, C=e. In general C=e+b, so differential bias cannot be distinguished from effect by this contrast alone.
Substitute four observations and cancel baselines and common drift. If e=0,b=3, C=3; a false positive occurs from differential bias. The model is a deterministic identification identity, not a statistical confidence interval.

## 4. Atomic research decomposition
- UQSD-12.01 — Specify parameterized substrate correction.
- UQSD-12.02 — Choose observable and null.
- UQSD-12.03 — Prove matched drift cancellation.
- UQSD-12.04 — Identify differential bias.
- UQSD-12.05 — Independently calibrate nuisance effects.
- UQSD-12.06 — Preregister power and discrimination thresholds.
- UQSD-12.07 — Acquire blinded experimental data..
These tasks are a dependency-aware backlog, not all verified. Only the exact Lean statements and matching analytical proof in section 3 are complete in the specified restricted model; physical extensions are open.

## 5. Formalization and reproducibility
Exact source: lean/Lean.lean. Toolchain: Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release). Compiler and axiom audit: evidence/lean.log. Regression script: experiments/check.py. Result: 19208 synthetic assertions passed. Synthetic tests are not empirical evidence. Run lean lean/Lean.lean and python experiments/check.py from this directory. Audit: 2 printed theorem entries; no sorryAx or added axioms. Built-in Lean foundational axioms are listed verbatim in the log. Earlier compiler failures, if any, are preserved separately. SHA256SUMS covers the immutable payload.

## 6. Residual hypothesis and limits
H-UQSD-12: Can a unique quantitative prediction of UQSD survive a matched experiment after all conventional nuisance mechanisms are calibrated?
No experimental dataset or physical prediction amplitude exists yet; exact integer contrast is the only Lean result. No new observation, experimental result, or claim of complete unification is made. Next step: resolve the first unfinished task in section 4 by specifying the physical dynamics and exact mathematical target, then derive and formalize it.

## References
Englert (1996), https://doi.org/10.1103/PhysRevLett.77.2154; Arrighi et al. (2013), https://arxiv.org/abs/1307.3524
Rovelli and Smolin, Discreteness of area and volume in quantum gravity (1995), https://arxiv.org/abs/gr-qc/9411005; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219.

## Disclosure and metadata
Conceptual direction supplied by the named author; mathematical drafting, restricted Lean formalizations, and synthetic testing were AI-assisted. Author-specific review has not been independently attested for this new manuscript. Manuscript license CC BY 4.0 where permitted; no third-party code relicensing. DOI unassigned; no peer-review or venue acceptance claimed.
