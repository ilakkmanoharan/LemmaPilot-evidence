# Reduction → hypothesis → verification register

- R01.H01: normalized pure-state trace-distance identity C²+D²=1. Analytic proof in manuscript. Lean support: rank_two_characteristic_polynomial, rank_two_complementarity. Full trace-norm identification not formalized; OPEN as an end-to-end Lean theorem.
- R01.H02: arbitrary finite complex environment partial-trace AB entry equals alpha conj(beta) times branch overlap. Exact coordinate formula kernel checked: partial_trace_off_diagonal.
- R01.H03: phase cancellation invalidates the inference from equal measurement-basis laws to retained quantum coherence. Standard supporting counterexample, not a novel claim; Lean support phase_cancellation, full vector example analytic.
- R01.H04: finite weighted moment inequality given p_i≥0, x_i≥0 and sum p_i x_i²=1: 1≤(sum p_i x_i)² (sum p_i x_i⁴). Exact kernel checked finite_affinity_second_moment; supporting affinity_second_moment_scalar.
- QICM-C01.WILSON: actual gauge-compatible branch encoding and uniform likelihood/phase premises remain OPEN. No formal proof for the physical premise is asserted.

The same checked artifacts appearing in mirrors are not extra proofs. No new external novelty claim.
