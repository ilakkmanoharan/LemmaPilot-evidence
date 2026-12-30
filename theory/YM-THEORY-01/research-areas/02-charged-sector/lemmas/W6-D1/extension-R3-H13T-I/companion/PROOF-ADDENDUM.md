# H13T-I.R02.H01.P01 — Lean-verified local two-edge mixture contraction
Ilakkuvaselvi Manoharan (research direction; substantially AI-assisted derivation and writing)
30 December 2026 | Verification addendum v0.2 | Finite scalar sublemmas ONLY

**Statement.** For real numbers a, b, r with 0 ≤ a, b ≤ r, a ≤ r and 0 ≤ r, we have ab ≤ r² (the actual Lean statement needs only a ≥ 0, b ≤ r, a ≤ r, r ≥ 0). For real q,p,u with p ≤ q and u ≤ 1, q u + (1−q) ≤ 1−p(1−u). These facts underlie the good-pair and conditional mixture steps of the H13T-I midpoint occupation reduction. They do not prove probability independence, SU(2) fixed configurations or Haar measures.

**Proof.** Multiplying b ≤ r by a ≥ 0 gives ab ≤ ar. Multiplying a ≤ r by r ≥ 0 gives ar ≤ r². For the second statement (q−p)(1−u) ≥ 0 by nonnegative factors, which rearranges to the result.

**Exact formal verification.** Both WilsonMidpoint.two_edge_good and WilsonMidpoint.conditional_mixture passed Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, job 163106379051, run 52702911203, checker head 806a306dd612f1a64f161005c0227fc345ad533f. Source SHA256 324ab73cb4d17eb93b25c8225eef962c54418436f23763dc55b31625bd472c99. Approved axioms: propext, Classical.choice, Quot.sound. Exact source hash and toolchain checked. Original H13T-I packet source blob 011ea4c4c4e10fb963c68c45457a7f9d105e6576f. No axiom, sorry or admit accepted. Actual check was on the audit branch with matching source and pin, not the entire parent PR head.

**Evidence:** https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52702911203/job/163106379051

**Parent and components:** H13T-I parent batch https://github.com/ilakkmanoharan/YangMillsResearch/pull/124; R01 https://github.com/ilakkmanoharan/YangMillsResearch/pull/122; R02 https://github.com/ilakkmanoharan/YangMillsResearch/pull/123. Prior H13T-H https://github.com/ilakkmanoharan/YangMillsResearch/pull/118.

**Scope and routing:** These elementary scalar inequalities are checked supporting results, not a solution to the Yang–Mills mass gap or separately novel library contributions. The actual finite Wilson analytic argument remains independently unformalized, physical scale uniformity is open, no exact eligible official upstream target established. No journal submission or human review attestation.

This addendum updates the verification status of the immutable v0.1 packet, not its mathematical claim.
