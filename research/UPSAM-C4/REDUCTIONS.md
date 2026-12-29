# UPSAM-C4-L1: named proof map
Each row is a restricted component of one coherent paper and batch PR; no unsupported physical claim is promoted to a theorem.

- R1.H1: Gram identity — `UPSAMC4.gram_identity` (integer polynomial).
- R1.H2: zero-overlap response — `UPSAMC4.orthogonal_zero_fringe`.
- R1.H3: normalized budget — `UPSAMC4.duality_budget`.
- R2.H1: quadrature reconstruction — `UPSAMC4.quadrature_midpoint_contrast`.
- R2.H2: range and normalization constraints — `UPSAMC4.port_valid`.
- R2.H3a: common additive bias cancellation — `UPSAMC4.common_bias_cancels`.
- R2.H3b: differential additive bias remains — `UPSAMC4.differential_bias`.
- R3.H1: opposite eraser classes cancel — `UPSAMC4.eraser_cancel`.
- R3.H2: exhaustive marker class count — `UPSAMC4.complete_marker_marginal`.
- R4.H1: one-sided calibration witness — `UPSAMC4.calibrated_witness_sound`.
- R4.H2: two-sided error budget — `UPSAMC4.two_sided_error_budget`.
- R4.H3: conditional box exclusion — `UPSAMC4.outside_calibration_box`.
- R5.H1: exhaustive herald count — `UPSAMC4.exhaustive_herald_count`.
- R5.H2: bounded signed score — `UPSAMC4.signed_herald_score`.
- R5.H3: missing score budget — `UPSAMC4.missing_score_budget`.

The standard complex two-path model, pure-marker trace-distance bound and Hoeffding witness are analytic under their named assumptions. They are not claimed as full Lean formalizations. C4-H1 is the open empirical question.
