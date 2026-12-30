# Exact verified scalar support only

Public standard Ubuntu job 163141739294, run 52713638131, audit commit 324abbedde87156c6fa2bad2420f190a509ae0ff, returned success on 2026-12-30 08:41 UTC. Exact job URL: https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52713638131/job/163141739294

Lean 4.19.0 (6caaee842e94), Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Source blob 3dddd8d3650f31e4e373616123b0c5b98fe9e74e; SHA256 eac4472cd4e4de5dd2658b056ec553e2133800ab2b0c332604c465b367cb3a49. Compiler and per-declaration axiom output observed; every declaration only propext, Classical.choice, Quot.sound. Source, toolchain, lakefile checksum verification succeeded. No approved upstream target demonstrated.

The four scalar statements are two_step_cauchy (two-term algebraic Cauchy), determinant_lower (determinant identity implies lower bound), spherical_cap_bound (square-root algebra), orthogonal_half_turns (two-axis scalar obstruction), all in namespace WilsonAxisFrustration. They do NOT formalize the graph quadratic energy, eigenvalue characterization, Haar radial law, product conditional law, or continuum gap. The four analytic hypotheses remain unformalized.

Replay with pinned Lean toolchain in formal/: sha256sum -c SHA256SUMS; lake update; lake exe cache get; lake env lean AxisFrustration.lean. Check exact Mathlib revision and every printed axiom. Run python3 experiments/check.py from packet root. No raw logs copied.
