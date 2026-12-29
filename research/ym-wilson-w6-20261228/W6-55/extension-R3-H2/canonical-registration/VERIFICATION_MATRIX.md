# W6-55 — individually identified verification matrix

Existing manuscript: [editable source](packet/manuscript.md) · [PDF](packet/Research_Paper.pdf). Original published bytes retained; this is a reconciliation supplement, not a new or duplicate preprint. Original source commit `598b9069887c699d3007f6d3d06c4910bbc69c0b`, source repository `ilakkmanoharan/YangMillsResearch`.

Historical reconciliation dated 2026-12-28. No new kernel run is asserted. A restricted arithmetic theorem is not a proof of a physical hypothesis; analytical arguments retain their exact assumptions. H90 is a manuscript formalization target; H101+ are exact companion declarations. H1, H2, etc. identify actual open hypotheses or exact historical H2 proofs. Existing receipt files remain authoritative.

| Hypothesis / proof target | Status | Lean declaration | Source blob |
|---|---|---|---|
| [R1.H90](reductions/R1/hypotheses/R1.H90.md) | Analytical statement or conditional implication; not newly kernel-verified | — | — |
| [R2.H90](reductions/R2/hypotheses/R2.H90.md) | Analytical statement or conditional implication; not newly kernel-verified | — | — |
| [R3.H90](reductions/R3/hypotheses/R3.H90.md) | Analytical statement or conditional implication; not newly kernel-verified | — | — |
| [R1.H1](reductions/R1/hypotheses/R1.H1.md) | OPEN — actual mathematical obligation | — | — |
| [R2.H1](reductions/R2/hypotheses/R2.H1.md) | OPEN — actual mathematical obligation | — | — |
| [R3.H1](reductions/R3/hypotheses/R3.H1.md) | OPEN — actual mathematical obligation | — | — |
| [R2.H101](reductions/R2/hypotheses/R2.H101.md) | RECORDED HISTORICAL LEAN CHECK — restricted declaration only | `W655.accumulation` | `125cfe58814b782d0bbba1c4804c14c49d970542` |
| [R2.H102](reductions/R2/hypotheses/R2.H102.md) | RECORDED HISTORICAL LEAN CHECK — restricted declaration only | `W655.scaled_accumulation` | `125cfe58814b782d0bbba1c4804c14c49d970542` |
| [R2.H103](reductions/R2/hypotheses/R2.H103.md) | RECORDED HISTORICAL LEAN CHECK — restricted declaration only | `W655.two_link_error` | `125cfe58814b782d0bbba1c4804c14c49d970542` |

| [R3.H2](reductions/R3/hypotheses/R3.H2.md) | CONDITIONAL ANALYTIC proof; H2 not kernel-verified, companion candidates NOT RUN; actual axioms unobserved | `W655R3H2.futureTimeChoice`, `W655R3H2.propagateRectangle` (support only) | `f64d90242003a41e0f063addf31d22c6b9742f11` |

R3.H2: every global one-field vacuum vector is in the closed span of labeled tests with support strictly inside any nonempty open ball, assuming positive-energy spectral representation and continuous translation-covariant Wightman vacuum fields with invertible label action. Dependencies: W0 diagonal positive spectrum, W1 continuity, W2 translation covariance and invariant vacuum; W6-55.R3.H1 remains open. Predecessor `2c3dcd8acf0d9f38f5d244a62fb61b0176289cac`; source [companion](extension-R3-H2/companion/proof.md) Git blob `036cd4abaf836c7b1a083532cf9e348950f3c128`, SHA256 `9ed8656ea25db5f9ad073bb9254115add0a71183f6549e73a822072563ea5c25`; [candidate Lean](extension-R3-H2/lean/LocalDensity.lean) SHA256 `a6991bb7d01c6ebd38a5e157f6302faa286166791516359af3852bd63389630a`. Exact current review commit is the PR head containing these blobs. [Evidence](extension-R3-H2/evidence/CHECKER_STATUS.md): 4 finite synthetic Python tests passed (2,401 decompositions, 3,375 pairings, 625 polarizations, 121 bookkeeping cells); no kernel/pin/axiom audit. [Proposed H2 #402841](https://github.com/lefttosolve2/open-math-agents/pull/402841) pending/unregistered; no official receipt.

[Packet verification receipt](https://github.com/ilakkmanoharan/YangMillsResearch/blob/64ebfdae786d222891bf1a0c7b9e0f9fafce76c2/theory/YM-THEORY-01/research-areas/06-relativistic-reconstruction/lemmas/W6-55/packet/LEAN_AUDIT.md). 

Pinned review-only candidate project: Lean v4.33.1 and Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`, exact dependency lock and `lake env lean lean/LocalDensity.lean` documented in the evidence. Not run; no pin compatibility, kernel or axiom verdict. One canonical paper; companion is a modular proof appendix/review artifact, not a separate paper or publication.
