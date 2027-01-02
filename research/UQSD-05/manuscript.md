# UQSD-05: Conservative momentum transfer need not stop the system

Ilakkuvaselvi Manoharan | Independent Researcher | ORCID 0009-0008-8073-5416

Date 2026-12-28 | Version 0.1 | CC BY 4.0 manuscript | Research note, not peer reviewed

## Abstract
This note addresses objective UQSD-05: Measurement, localization and momentum conservation. It proves a restricted mathematical result: Total momentum is invariant; the postinteraction system momentum need not be zero. The result is a supporting construction, not a proof of a universal quantum substrate; Only kinematic accounting is kernel-checked. No specific detector or conservation law of a new physical model is derived. The formal source is independently reproducible with Lean core/Std.

## 1. Background and research question
The UQSD program asks whether geometry, matter, radiation and measurement records can emerge from one microscopic quantum interaction rule. Englert (1996), https://doi.org/10.1103/PhysRevLett.77.2154 The present note isolates a small reviewable algebraic prerequisite. The mathematical result is a standard/model-specific supporting identity, not a claim of novelty over the cited literature. Conceptual dependencies: UQSD-04.

## 2. Definitions and assumptions
A system with integer momentum p and apparatus momentum q exchanges k; define T_k(p,q)=(p-k,q+k). No physical dynamics or measurement postulate is assumed.

## 3. Theorem (restricted) and proof
Total momentum is invariant; the postinteraction system momentum need not be zero.
Sum the outgoing values: (p-k)+(q+k)=p+q. For p=7,q=0,k=2, output is (5,2), so a nonzero transfer does not imply rest. When k=p the system momentum vanishes; that is a special case. In physical photon absorption the photon is annihilated and momentum transferred, not a rest-frame photon.

## 4. Atomic research decomposition
- UQSD-05.01 — Define translation generator.
- UQSD-05.02 — Formalize exchange bookkeeping.
- UQSD-05.03 — Characterize stop condition.
- UQSD-05.04 — Construct a translation-invariant apparatus coupling.
- UQSD-05.05 — Distinguish detection, scattering and absorption.
- UQSD-05.06 — Prove energy and momentum conservation for a physical instrument..
These tasks are a dependency-aware backlog, not all verified. Only the exact Lean statements and matching analytical proof in section 3 are complete in the specified restricted model; physical extensions are open.

## 5. Formalization and reproducibility
Exact source: lean/Lean.lean. Toolchain: Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release). Compiler and axiom audit: evidence/lean.log. Regression script: experiments/check.py. Result: 1332 synthetic assertions passed. Synthetic tests are not empirical evidence. Run lean lean/Lean.lean and python experiments/check.py from this directory. Audit: 2 printed theorem entries; no sorryAx or added axioms. Built-in Lean foundational axioms are listed verbatim in the log. Earlier compiler failures, if any, are preserved separately. SHA256SUMS covers the immutable payload.

## 6. Residual hypothesis and limits
H-UQSD-05: Can a local instrument derived from the substrate jointly produce records and preserve conserved translation charges?
Only kinematic accounting is kernel-checked. No specific detector or conservation law of a new physical model is derived. No new observation, experimental result, or claim of complete unification is made. Next step: resolve the first unfinished task in section 4 by specifying the physical dynamics and exact mathematical target, then derive and formalize it.

## References
Englert (1996), https://doi.org/10.1103/PhysRevLett.77.2154
Rovelli and Smolin, Discreteness of area and volume in quantum gravity (1995), https://arxiv.org/abs/gr-qc/9411005; Swingle, Spacetime from Entanglement (2018), https://doi.org/10.1146/annurev-conmatphys-033117-054219.

## Disclosure and metadata
Conceptual direction supplied by the named author; mathematical drafting, restricted Lean formalizations, and synthetic testing were AI-assisted. Author-specific review has not been independently attested for this new manuscript. Manuscript license CC BY 4.0 where permitted; no third-party code relicensing. DOI unassigned; no peer-review or venue acceptance claimed.
