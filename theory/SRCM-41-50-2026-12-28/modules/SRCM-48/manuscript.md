# Independent Replication and Cross-Laboratory Compatibility

Research ID SRCM-48-2026-12-28 (SRCM-V).

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0.

**Status and attribution.** Proposed pre-acquisition research protocol; no new laboratory observations, enrolled laboratory, or external preregistration receipt. The author supplied the single-reality, record-centered concept and research objectives. ChatGPT extensively assisted theory, mathematical reductions, proofs, Lean implementation, protocol, statistical simulations, literature review and drafting. Author's independent review and peer review not asserted. Intended manuscript license CC BY 4.0 where eligible; third-party licenses unaffected. A public versioned protocol is not equivalent to an externally registered experiment.

## Abstract

This standalone protocol contribution examines independent replication and cross-laboratory compatibility within the author's proposed single-reality research program. It provides mathematical reductions, conditional tests, counterexamples, exact finite Lean support and specific open experimental obligations. No laboratory data or ontological exclusion is claimed.

## SRCM-48: Independent Replication and Cross-Laboratory Compatibility

### 48.1 Replication requirements

A genuinely independent second laboratory must implement the frozen endpoint with its own calibration, operators, equipment and data custody; the first lab's simulation does not count. Before either confirmatory acquisition, register the protocol and required sample size, conventional prediction, calibration transfer and criteria that distinguish a faithful replication from a modified exposure. Publish negative/inconclusive results as well as positive ones. Neither lab is enlisted; no data acquisition has started.

### 48.2 Conditional bounds

For experiment i let confidence band I_i=[L_i,U_i] cover its effect with error at most alpha_i including calibration. If both target the same physical effect, intersection covers the effect with probability at least 1-alpha_1-alpha_2 by union bound. If U_1<L_2 or U_2<L_1, no common effect satisfies both intervals on the joint coverage event; compatible apparatus effects may still differ with q,A. To compare differing exposures use the rate intervals of SRCM-45 and independent uncertainty. A conjunction claim (both labs detect) has false-positive probability no greater than either individual bound, and at most their product only under genuinely independent errors and both nulls. A shared systematic bias destroys the latter product guarantee. To claim joint 95% rate coverage, allocate no more than 0.025 total error per lab and recompute sample sizes; the current primary 95% design is not joint 95%.

### 48.3 Counterexample and gate

Apparatus A and B may have the same true lambda but different score losses because their conventional q and exposure A differ. A failure to replicate raw amplitude is not automatically a rate contradiction. Report isolated results and a preregistered heterogeneous model; avoid pooling if the estimand differs. H48: two independent qualified laboratories, real calibrated acquisitions, auditable independence and reproducible results.

### Formalization and reproduction

Declarations: `interval_intersection`, `disjoint_intervals_no_common`, `conjunction_requires_both`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.

## References

1. B. G. Englert, Fringe Visibility and Which-Way Information: An Inequality, Physical Review Letters 77, 2154 (1996), https://doi.org/10.1103/PhysRevLett.77.2154.
2. A. Bassi et al., Models of Wave-function Collapse, Underlying Theories, and Experimental Tests, Reviews of Modern Physics 85, 471 (2013), https://doi.org/10.1103/RevModPhys.85.471.
3. W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58, 13–30 (1963), https://doi.org/10.1080/01621459.1963.10500830.
4. R. Tumulka, A Relativistic GRW Flash Process With Interaction, https://arxiv.org/abs/2002.00482.
5. OSF, Registrations and Preregistrations, https://help.osf.io/article/330-welcome-to-registrations (accessed 2026-12-28).
6. I. Manoharan, SRCM-IV: Calibrated Experimental Designs, Real Interferometry and Conditional Model Exclusion, https://sci-layer.vercel.app/articles/single-reality-commit-model-iv (2026). Source https://github.com/ilakkmanoharan/ilak-conjectures/tree/c2200d35592dc3cbaf346af93a0f761d3212ace7/theory/SRCM-31-40-2026-12-27.
