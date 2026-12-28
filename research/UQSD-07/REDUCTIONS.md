# UQSD-07 reductions

## Restricted lemma
The integer-chain distance is nonnegative, symmetric, separates points and satisfies the triangle inequality.

## Proof
Split cases according to order. Nonnegativity follows from the chosen signed difference; symmetry swaps differences; d=0 iff x=y. For the triangle inequality, each of the eight order branches reduces to linear arithmetic. A disconnected graph has no finite connecting path, so finite metric recovery requires connectivity or an extended distance.

## Atomic next tasks
- UQSD-07.01 — Define path concatenation and nonnegative cost.
- UQSD-07.02 — Prove shortest-path metric under connectivity.
- UQSD-07.03 — Recover chain distance.
- UQSD-07.04 — Define graph refinement.
- UQSD-07.05 — Establish convergence to a metric space.
- UQSD-07.06 — Recover signature and operational clock from causal data..
