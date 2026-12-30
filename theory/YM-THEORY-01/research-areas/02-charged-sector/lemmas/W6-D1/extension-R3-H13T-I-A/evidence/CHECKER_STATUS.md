# Exact scoped Lean verification — accepted
- Audit commit: f8bce71c35a40e7f4af6d6d852cfe8a3b0bc0f38
- [Successful exact audit](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52705164680/job/163113757197), public included runner.
- Lean 4.19.0; Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b.
- Source blob d0ea0eb80e82836c3fe8bda0ab9278a955f2bfa2; SHA256 d512b0705f8e4b3dc5e46a0cc759fca004b1642b692325ce7f928a10c6b8b4cc. Toolchain and lake config exact audit blobs 7aca1d8a939cc24c413eddd793671cdce7070b74 and 8d547266043f216cd9df1961f50036cf32045591.
- Eight exact declarations in WilsonBoundaryCrossRatio: twist_double, finite_cross_ratio_minorization, weighted_square, finite_stationary_L2, centered_action, finite_centered_contraction, normalized_residual, finite_cross_ratio_L2. Each depends only on propext, Classical.choice, Quot.sound. No sorryAx or user-added axioms. Linter reports one redundant ring tactic; kernel accepted all declarations. 
- Scope: finite weighted arrays, stationary residual, centered L2 contraction, twist scalar identity. Continuous Haar integrations, Wilson Gibbs comparison, weak-coupling bounds and continuum limits are NOT Lean-verified. Analytic proofs are supplied separately.
- Exact synthetic experiment replay: 60 stationary kernels, 27288 rectangles, 600 centered contractions, 225 twist rectangles, six rare-state counterexamples; two combinatorial geometries, 3003 plaquettes. Byte-identical JSON. Not Wilson sampling.
