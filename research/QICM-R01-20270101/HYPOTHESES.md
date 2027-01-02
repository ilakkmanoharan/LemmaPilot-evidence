# Reduction → hypothesis → verification register

- R01.H01: normalized pure-state trace-distance identity C²+D²=1. Analytic proof in manuscript. Lean support: rank_two_characteristic_polynomial, rank_two_complementarity. Full trace-norm identification not formalized; OPEN as an end-to-end Lean theorem.
- R01.H02: arbitrary finite complex environment partial-trace AB entry equals alpha conj(beta) times branch overlap. Exact coordinate formula kernel checked: partial_trace_off_diagonal.
- R01.H03: phase cancellation invalidates the inference from equal measurement-basis laws to retained quantum coherence. Standard supporting counterexample, not a novel claim; Lean support phase_cancellation, full vector example analytic.
- R01.H04: finite weighted moment inequality given p_i≥0, x_i≥0 and sum p_i x_i²=1: 1≤(sum p_i x_i)² (sum p_i x_i⁴). Exact kernel checked finite_affinity_second_moment; supporting affinity_second_moment_scalar.
- QICM-C01.WILSON: actual gauge-compatible branch encoding and uniform likelihood/phase premises remain OPEN. No formal proof for the physical premise is asserted.

The same checked artifacts appearing in mirrors are not extra proofs. No new external novelty claim.

## Canonical paper reuse and review mapping (2027-01-01 CST)

One integrated, reviewable mathematical unit: a finite two-path model and its likelihood-to-affinity interface. The owner’s current integrated-batch directive and the earlier two-level protocol's canonical-reuse exception both favor this single manuscript: independently republishing the established complementarity, coordinate identity, scalar counterexample, or moment calculation would duplicate supporting material and misstate novelty. Each atom has its own precise section, proof/scope and declaration(s); the actual physical conjecture remains open. No separate component PR or companion DOI is asserted or needed for these inseparable foundations. Re-evaluate if a distinct original model-specific result is established.

- R01.R01 → R01.H01 → manuscript § R01.H01; rank_two_characteristic_polynomial and rank_two_complementarity; analytic trace-norm argument, not a full Lean trace-norm proof.
- R01.R02 → R01.H02 → manuscript § R01.H02; partial_trace_off_diagonal, kernel-checked finite coordinate equality. R01.H03 → § R01.H03; phase_cancellation, scalar support for analytic counterexample.
- R01.R03 → R01.H04 → manuscript § R02 bridge preview; finite_affinity_second_moment and affinity_second_moment_scalar, finite inequality only. QICM-C01.WILSON → § Theory and conjecture; no theorem covering the physical hypothesis.
- Review unit: [YangMillsResearch #170](https://github.com/ilakkmanoharan/YangMillsResearch/pull/170), [YangMillsMassGapLab #111](https://github.com/ilakkmanoharan/YangMillsMassGapLab/pull/111), [LemmaLib #127](https://github.com/ilakkmanoharan/lemmalib/pull/127), [ilak-conjectures #122](https://github.com/ilakkmanoharan/ilak-conjectures/pull/122), [LemmaPilot-evidence #97](https://github.com/ilakkmanoharan/LemmaPilot-evidence/pull/97). These are owner mirrors of the same research unit, not independent contributions. The exact versioned manuscript, PDF, Lean source, audit and checksums are adjacent in every reviewed branch. External peer review and author scholarly review are not asserted.
