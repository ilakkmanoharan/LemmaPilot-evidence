# Modular dependency and verification register
Each entry references the standalone manuscript and exact declarations in lean/ARE6Formal.lean.

- F01.01 step_even, step_odd — actual shortcut identities.
- F01.02 step_growth, iter_add, iter_growth — unconditional finite arithmetic.
- F01.03 same_step_order, same_head, same_tail — parity word decomposition.
- F01.04 same_affine_difference — actual common-word affine difference.
- F01.05 gcd_cancel, same_prefix_dvd, same_suffix_dvd, prefix_unique — endpoint cylinders.
- F02.01 finite_collision — constructive finite label compression/pigeonhole.
- F02.02 growth_threshold — all early states below the cylinder modulus.
- F02.03 factor_collision — label collision produces integer-state equality.
- F02.04 power_ge_succ, grouped_growth, mechanical_growth_cutoff — explicit cutoff L=6(n+1).
- F02.05 low_complexity_repeat, repeat_propagates, parity_periodic_orbit — conditional repeat and exact period.
- F03.01 rational_prefix_shift, rational_bit_period, rational_tail_periodic_orbit — exact period of rational lower mechanical tail; no assumption that cycle is fundamental.
- F03.02 hits_bound, hits_le, hits_equal — nested threshold counting.
- F03.03 threshold_label, threshold_complexity_repeat — conditional finite phase decoding bridge.
- F04.01 real floor/ceiling instantiation — analytic; unformalized.
- F04.02 irrational frequency contradiction — analytic; unformalized.
- F04.03 liminf lower complexity and conditional asymptotics — analytic; finite precursor checked.
- F04.04 balanced cycle representation, rotation swap construction, actual numerator identities — previous analytical argument; historic 14 supporting checks and new period step only.
- CIRAC-08,09,10 — open, not a consequence of F01–F03.
