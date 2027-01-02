# Atomic reduction and hypothesis matrix

- R1.H1: repetition on a surviving prefix forces perpetual survival; repeat_persists (proved).
- R2.H1: finite interval injection bound; nodup_subset_length, interval_injective_bound (proved).
- R2.H2: finite-window trichotomy; finite_window_trichotomy (proved).
- R3.H1: polynomial escape exclusion (OPEN).
- R3.H2: survivor cycle exclusion (OPEN).
- R3.H3: conditional polynomial prefix clearance; conditional_prefix_bound (proved implication only).
- R3.H4: finite universal descent implies arrival at 1; descent_implies_collatz (proved implication).
- R4.H1: all-odd seed exact iteration and survival; odd_step, odd_prefix, odd_seed_survives (proved).
- R4.H2: control of fall rate and extended survival; half_bound, fall_bound, odd_seed_extended_survival, all_odd_linear_lower (proved).
- R5.H1: executable finite certificate soundness/completeness and D_5=59; clearB_correct, prefixB_correct, exact_prefix_32, lower_prefix_32 (proved).
- Helpers: orbit_add, step_pos, orbit_pos, survive_iff_not_clear (proved).
All named theorems checked in evidence/lean-final.log. For assumptions and derivations see manuscript.md and exact Lean statements. No unproved antecedent is asserted as verified.
