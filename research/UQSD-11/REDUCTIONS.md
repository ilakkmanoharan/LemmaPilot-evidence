# UQSD-11 reductions

## Restricted lemma
R applied twice returns the input; R(a,false)=(a,a).

## Proof
Enumerate the four Boolean inputs, or use x XOR x=false and associativity. The output records a on the blank bit, and applying the same map again restores both inputs. Extending as a linear permutation on computational basis states gives a unitary CNOT. A superposition generally becomes entangled, not cloned.

## Atomic next tasks
- UQSD-11.01 — Define reversible record update.
- UQSD-11.02 — Prove involution and injectivity.
- UQSD-11.03 — Prove basis record correctness.
- UQSD-11.04 — Extend linearly to qubits.
- UQSD-11.05 — Analyze reduced entropy and recovery.
- UQSD-11.06 — Distinguish record formation from irreversible loss..
