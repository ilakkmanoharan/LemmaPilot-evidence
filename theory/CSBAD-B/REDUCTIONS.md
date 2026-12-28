# Tiny reduction dependency register

The 28 Lean statements are scoped exactly to their source signatures. Analytic claims are handwritten proofs in the linked module manuscripts; they are not kernel checked.

- 03B.1 order: causal_trans, causal_antisymm.
- 03B.2 soundness: reach_sound.
- 03B.3 completeness: reach_offset, reach_complete, reach_iff.
- 03B.4 cone: cone_iff.
- 03B.5 snapping: analytical mesh comparison, no Lean proof.
- 03B.6 clock accumulation: cumulative_error, clock_concat.
- 03B.7 real Lipschitz quadrature: analytical.
- 03B.8 ratio perturbation: analytical.
- 04B.1 closure: cut_forward_closed (depends on 03B.2).
- 04B.2 two directions: no_escape, enter_cut (depends on 03B.3).
- 04B.3 bracket: bracket_error; real floor and coordinate Hausdorff estimate analytical.
- 04B.4 collision: collision_persists.
- 04B.5 decoding: no_exact_recovery (depends on 04B.4).
- 04B.6 reversible counterexample: swap_involution, coarse_swap_collision.
- 04B.7 finite cardinality and Shannon entropy: analytical known identities.
- 07B.1 constructive ledger: ledger_update, ledger_is_weak_update.
- 07B.2 linearity: work_add, work_append, compose_update.
- 07B.3 conservation: work_const, total_conserved, ledger_total_conserved.
- 07B.4 regional balance: discrete_gauss, region_balance, reverse_pair_cancels.
- 07B.5 real conservative upwind scheme: analytical.
- 07B.6 quantitative binomial/Taylor convergence: analytical; empirical synthetic test only.
- 07B.7 scalar stress tensor divergence: analytical standard identity.
- 07B.8 Bianchi consistency: analytical necessary condition only.

No restriction to finite observed cases is substituted for the formal universal statements. No claim of a new full physical theory.
