# UQSD-01.03 — atomic proof map
All named Lean declarations below compiled in one batch. "Verified" refers to the exact statement in lean/QuantumLocality.lean, with listed assumptions.
- R1/H1.1: left_right_product
- R1/H1.2: right_left_product
- R1/H1.3: disjoint_commutator
- R2/H2.1: tensor_unitary, left_unitary
- R2/H2.2: unitary_product, unitary_pow, circuit_unitary
- R2/H2.3: right_observable_fixed, remote_expectation_fixed
- R3/H3.1: gram_real_probability
- R3/H3.2: gram_preserved, probability_preserved
- R3/H3.3: circuit_probability
- R4/H4.1: compose_support
- R4/H4.2: power_support, nonzero_amplitude_walk, circuit_support
- R4/H4.3: outside_distance_zero
- R5/H5.1: walk_concat, walk_single, walk_reverse, distance_attained, distance_le_walk
- R5/H5.2: distance_zero_iff, distance_symmetric, distance_triangle
- R6/H6.1: circuit_support, arrival_iff_walk (forward)
- R6/H6.2: permGate_unitary, permGate_mul_apply, swap_respects, walk_realized
- R6/H6.3: minimum_arrival, arrival_iff_walk (both directions), arrival_exists, operational_distance_eq

Proof status: 35 distinct theorem names. Elementary identities and controlled finite graph theorem, not proof of UQSD unification. The manuscript contains complete mathematical arguments, exact hypotheses and counterexamples. All six reductions are packaged with their proofs, not independent duplicate publications.
