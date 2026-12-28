# AR-E6-FORMAL (2026-12-27 CT) — v0.2
Author: Ilakkuvaselvi Manoharan · ORCID 0009-0008-8073-5416 · AI-assisted preprint.

Standalone [paper](Research_Paper.pdf), [editable manuscript](manuscript.md), [Lean source](lean/ARE6Formal.lean), [audit](LEAN_AUDIT.md), [proof dependency register](REDUCTIONS.md), [open problems](OPEN_PROBLEMS.md), [publication receipts](PUBLICATION_RECEIPTS.md).

Historical AR-E6: https://ccchallenge.org/#Manoharan2026-12-25p and https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51878537341. Do not replace that historical evidence with this release. CIRAC v0.1: https://github.com/ilakkmanoharan/ilak-conjectures/blob/c2de1773a75b18cf5ca53a97a624d57937f2141c/research/CIRAC-2026-12-27/CIRAC_Irrational_Rotation_Arithmetic_Closure.pdf.

Reproduce: Lean 4.19.0 `lean lean/ARE6Formal.lean`, `python3 tests/regression.py`, `sha256sum -c SHA256SUMS`. 30 new declarations accepted locally, 96,085 finite regression cases passed. The real-phase decoding and global cycle exclusions are not kernel-checked or solved.
