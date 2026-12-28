# UQSD-01 reductions

## Restricted lemma
For distinct i,j, U_j(y) U_i(x) s = U_i(x) U_j(y) s.

## Proof
Evaluate both sides at an arbitrary coordinate k. If k=i, both return x; if k=j, both return y; otherwise both return s(k). Extensionality completes the argument. Overlapping writes provide a counterexample: at i=j, x=0 and y=1, the two orders return different final values.

## Atomic next tasks
- UQSD-01.01 — Construct finite tensor factors.
- UQSD-01.02 — Define local operator support.
- UQSD-01.03 — Prove disjoint-support commutation for complex tensor operators.
- UQSD-01.04 — Define graph relabelling equivariance.
- UQSD-01.05 — Characterize graph-changing updates.
- UQSD-01.06 — Derive a universal Hamiltonian rather than assume one..
