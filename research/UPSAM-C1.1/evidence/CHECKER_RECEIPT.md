# C1.1 exact-source validation receipt

- Parent PR: https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/pull/5; checked PR head `4aed3a20580a13e447f3781db51715dbcfb1040f`, merge checkout `0c58a1e8a831f663486900b89e0e14db0ddfbb3d`.
- [Successful standard public runner job](https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/actions/runs/52474690961/job/162334481817), 2026-12-29T07:41:36Z. Lean 4.19.0, Mathlib v4.19.0. Exact source SHA256 `f02d4cd18278bc10a08a5991d4c277cb480d18b14a32ee504dc43ba52622543d`, Git blob `996975b474dff153401e1d601ea6388055911b1a`.
- All five declarations: interval_iff, atoms_sum, reproduce_moments, disagreement_budget, symmetric_bound. Each axiom audit contains exactly propext, Classical.choice, Quot.sound; no sorryAx.
- Exact synthetic run: 184819 moment tuples, 2957 compatible; 3002 independently enumerated histograms; 5150 symmetric rational cases. No experimental data.
- Lean verifies rational constraints, atom normalization and moment reproduction, and symmetric necessity. Converse mixture and interval existence are analytical derivations, not separate Lean declarations. No physical theory, novel upstream theorem, official submission, peer review, or DOI asserted.
- Companion review PRs: https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/pull/6 and https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/pull/7. Review-only components, not independent merges. The parent is the integration batch.
