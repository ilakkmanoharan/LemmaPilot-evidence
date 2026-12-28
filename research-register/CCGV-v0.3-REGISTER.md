# CCGV v0.3 publication and verification register — 2026-12-27

Eight restricted integer Lean declarations verified on pinned Lean 4.33.1 (commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6). CI run https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/52190724176; checked commit 1a6d626969d8427da9b18d5a7c86e1dcc7edb071. Axioms: propext, Quot.sound, Classical.choice (two declarations only). 305 numerical/regression assertions reported, deterministic reruns. Full physical claims remain open. No external publication accepted or DOI issued for B-stage at freeze. Original conversation link preserved; current follow-up chat link unavailable.

## CCGV-07B — Local Euler–Poisson disk waves

- [PDF](https://github.com/ilakkmanoharan/ilak-conjectures/blob/802a950e3759f6c8e1ac0ed56c5742b2354a4241/research/CCGV-07B/Research_Paper.pdf) · [Manuscript](https://github.com/ilakkmanoharan/ilak-conjectures/blob/802a950e3759f6c8e1ac0ed56c5742b2354a4241/research/CCGV-07B/manuscript.md) · [PR](https://github.com/ilakkmanoharan/ilak-conjectures/pull/21)
- Analytical conditional reduction; restricted integer Lean support verified; full physics open
- Next objective: Nonlinear Euler–Poisson and collisionless disk continuation
- External venues: pending author review, scoped eligibility and duplicate checks; no new DOI or public indexing claimed.

## CCGV-08B — Covariant interaction workload

- [PDF](https://github.com/ilakkmanoharan/ilak-conjectures/blob/fee1d89b375e8802225450656915371b3f7c8eb3/research/CCGV-08B/Research_Paper.pdf) · [Manuscript](https://github.com/ilakkmanoharan/ilak-conjectures/blob/fee1d89b375e8802225450656915371b3f7c8eb3/research/CCGV-08B/manuscript.md) · [PR](https://github.com/ilakkmanoharan/ilak-conjectures/pull/19)
- Analytical conditional reduction; restricted integer Lean support verified; full physics open
- Next objective: Covariant conserved action and independent calibration
- External venues: pending author review, scoped eligibility and duplicate checks; no new DOI or public indexing claimed.

## CCGV-11B — Double-null Yang–Mills flux thresholds

- [PDF](https://github.com/ilakkmanoharan/ilak-conjectures/blob/a806d9cc5249e6b6359eabd718827c29d3cbba54/research/CCGV-11B/Research_Paper.pdf) · [Manuscript](https://github.com/ilakkmanoharan/ilak-conjectures/blob/a806d9cc5249e6b6359eabd718827c29d3cbba54/research/CCGV-11B/manuscript.md) · [PR](https://github.com/ilakkmanoharan/ilak-conjectures/pull/18)
- Analytical conditional reduction; restricted integer Lean support verified; full physics open
- Next objective: Compatible characteristic data and trapped-sphere existence
- External venues: pending author review, scoped eligibility and duplicate checks; no new DOI or public indexing claimed.

## CCGV-12B — SLACS exploratory lensing–dynamics comparison

- [PDF](https://github.com/ilakkmanoharan/ilak-conjectures/blob/8293f6c2c7a6d7a52f1cc5996de18fe39624953e/research/CCGV-12B/Research_Paper.pdf) · [Manuscript](https://github.com/ilakkmanoharan/ilak-conjectures/blob/8293f6c2c7a6d7a52f1cc5996de18fe39624953e/research/CCGV-12B/manuscript.md) · [PR](https://github.com/ilakkmanoharan/ilak-conjectures/pull/20)
- Analytical conditional reduction; restricted integer Lean support verified; full physics open
- Next objective: Raw strong-lens data, stellar kinematics and full comparison
- External venues: pending author review, scoped eligibility and duplicate checks; no new DOI or public indexing claimed.

## Repository freeze
- book_writing PR #6: 1475867315cbb122f494e3afff4c62d7fe8a0f88
- LemmaPilot-evidence PR #7: f79c9e64f450cb52c62a5f1e2abeacc86c87740a
- ilak-conjectures PR #18: a806d9cc5249e6b6359eabd718827c29d3cbba54
- ilak-conjectures PR #21: 802a950e3759f6c8e1ac0ed56c5742b2354a4241
- ilak-conjectures PR #20: 8293f6c2c7a6d7a52f1cc5996de18fe39624953e
- ilak-conjectures PR #19: fee1d89b375e8802225450656915371b3f7c8eb3
- lemmalib PR #32: e34e460477f37df0d0431a781da4235f38dc0bad
- LemmaPilot PR #93: 1a6d626969d8427da9b18d5a7c86e1dcc7edb071
- Private backup exact head at verification: 1a6d626969d8427da9b18d5a7c86e1dcc7edb071
- SpacetimeGeometryLab: gravity-only commit 78486ea61db0cf2d80bbe65871f65d0b956d672b; 07B,11B,12B routed, 08B excluded by scope.
- FractalDynamicsAtlas excluded: this milestone is not Collatz/fractal-specific.

## SciLayer upload receipts — B stage

Four uploaded manuscript packets; each had the actual PDF and source ZIP, successful upload and reviewer-access banner. Dashboard list remained empty. Public indexing, acceptance, remote checksums and DOI unconfirmed. No duplicate retry.
- CCGV-07B: https://sci-layer.vercel.app/submissions?submitted=ccgv-07b-self-consistent-local-euler-poisson-disk-waves-and-spiral-compression-my6ift25
- CCGV-08B: https://sci-layer.vercel.app/submissions?submitted=ccgv-08b-operational-covariant-interaction-workloads-and-stress-energy-nonidentifiability-my6igfue
- CCGV-11B: https://sci-layer.vercel.app/submissions?submitted=ccgv-11b-double-null-einstein-yang-mills-flux-thresholds-for-trapped-spheres-my6ih51x
- CCGV-12B: https://sci-layer.vercel.app/submissions?submitted=ccgv-12b-exploratory-joint-lensing-dynamics-comparison-with-15-slacs-galaxies-my6ihrlc

## Venue and routing decision

Zenodo: policy prohibits AI-generated material without human research basis; human author review and accountability confirmation pending. arXiv/alphaXiv: author review, rights/originality attestations and eligibility pending. Figshare: avoid conflicting DOI; no duplicate deposit. ORCID/Google Scholar: no verified publication/index to add; profile changes pending. Formal Conjectures: research-level precise open statements require correct mathlib definitions; restricted omega lemmas are not eligible open conjectures. Formal Papers 2026: whole-paper Lean formalization missing. CSLib Frontier: physical collision rates not computer-science theory. Mathlib: no nonduplicate reusable lemma beyond elementary arithmetic established. LeftToSolve: no matching checked problem solved. TauCeti: separately scoped verified roadmap objective needed. CCChallenge: not Collatz.
