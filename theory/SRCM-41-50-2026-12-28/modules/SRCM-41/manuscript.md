# Preregistered Pair-Randomized Record-Commit Interferometry

Research ID SRCM-41-2026-12-28 (SRCM-V).

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0.

**Status and attribution.** Proposed pre-acquisition research protocol; no new laboratory observations, enrolled laboratory, or external preregistration receipt. The author supplied the single-reality, record-centered concept and research objectives. ChatGPT extensively assisted theory, mathematical reductions, proofs, Lean implementation, protocol, statistical simulations, literature review and drafting. Author's independent review and peer review not asserted. Intended manuscript license CC BY 4.0 where eligible; third-party licenses unaffected. A public versioned protocol is not equivalent to an externally registered experiment.

## Abstract

This standalone protocol contribution examines preregistered pair-randomized record-commit interferometry within the author's proposed single-reality research program. It provides mathematical reductions, conditional tests, counterexamples, exact finite Lean support and specific open experimental obligations. No laboratory data or ontological exclusion is claimed.

## SRCM-41: Preregistered Pair-Randomized Record-Commit Interferometry

Can a specific record-sensitive extra-loss law survive an independently calibrated comparison with ordinary quantum mechanics? We propose a pre-acquisition fixed design whose primary observable is a signed score, not postselected visibility. No new experiment exists.

### 41.1 Apparatus and sequence

Proposed platform: two-path single-photon interferometer with a controllable path-marker qubit, two output detectors, a predetermined clock and an independently calibrated source. A local material qubit coupled coherently to path is an alternative implementation only after a separate pilot and registered amendment. A trial begins on a predeclared herald (before assignment-dependent operations). Prepare a balanced path state; coherently correlate marker with path; dwell for a fixed local interval T (the calibration pilot sets T, optical phase and marker gate durations before registration); apply record or sham operations; reverse accessible marker gates; recombine and detect. Record arm stores a local marker bit using a physically specified memory channel and subsequently attempts recovery; sham runs a reversible marker sequence with matched control pulses, duration and thermal load. A persistent exported copy cannot be reversed locally and conventionally removes coherence. The standard channel calculation must include it; it must not be treated as a matched identity. A viable primary implementation requires a conventional record-arm score q_R>0 and detectable headroom; if all coherence is conventionally lost, redesign rather than claim a null test. During pilot, characterize the physical memory, record fidelity and survival before choosing device and T. No apparatus parameters are represented as measured.

One pair consists of two consecutive scheduled trials after successful hardware reset with random order (record/sham or sham/record), chosen by a fair independent bit. Each trial has output X=+1, -1, or 0 (no usable output including ambiguous double click). Store all raw events, detector codes and herald identifiers; phase-lock the X quadrature independently. Do not discard low counts, loss, failed readout or negative scores. Report herald rate and assignment-dependence separately. Require measured independent pair resets; if temporal dependence survives, this design's Hoeffding bound is invalid and a new cluster-level registration is needed.

### 41.2 Primary estimator and proof

For independent pairs D_i=X_{S,i}-X_{R,i} in [-2,2], define $Y= n^{-1}\sum_i D_i-D_0$, with D_0 the independently frozen conventional prediction for the tested mixture of conditions. Let $E[Y]=\theta+\nu$ with additional record-sensitive loss $\theta\ge0$ and calibrated $|\nu|\le B$. The calibration target is B=0.005 absolute score units and target effect 0.05; these are design targets, not fitted values. Use two-sided statistical error $\alpha_s=0.025$, calibration failure allocation $\alpha_c=0.025$, and $\beta=0.20$. Hoeffding for range length 4 gives $\Pr(|Y-EY|>r)\le 2\exp(-nr^2/8)$, so $r_s=\sqrt{8\log(2/\alpha_s)/n}$. Reject the calibrated no-extra-loss null only if calibration passed and $Y>B+r_s$. Union bound gives total false-positive probability at most 0.05 provided both guarantees hold. For power, worst-case mean under target is $\theta-B$. The lower-tail radius is $r_\beta=\sqrt{8\log(1/\beta)/n}$. Sufficient power condition $r_s+r_\beta<\theta-2B$ yields $n>8(\sqrt{\log(2/\alpha_s)}+\sqrt{\log(1/\beta)})^2/(\theta-2B)^2$. At chosen values minimum integer is 56,515 pairs (113,030 trials); conditional statistical power at least 80%, joint success at least 77.5% if the calibration event has probability 97.5% and the statistical guarantee applies conditional on independent frozen calibration. A failed calibration is inconclusive, not evidence against collapse.

### 41.3 Frozen choices and open obligations

Stop at exactly 56,515 scheduled pairs; aborted session remains reported; do not substitute trials after assignment. Safety stop/calibration failure prevents a confirmatory claim. All apparatus-specific values, calibration artifacts, randomization custodian and immutable protocol hash must be fixed before collecting confirmatory data. The versioned design can be archived now; a lab-specific OSF registration is a future action, not an accomplished registration. Counterexample: if correlated pair outcomes are duplicated n times from one Bernoulli draw, nominal n grows without information; the bound fails. Open H41: demonstrate reset independence and a record-sensitive score with separately calibrated B. No physical measurement has been made.

### Formalization and reproduction

Declarations: `paired_score_range`, `loss_included`, `score_numerator_bound`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.

## References

1. B. G. Englert, Fringe Visibility and Which-Way Information: An Inequality, Physical Review Letters 77, 2154 (1996), https://doi.org/10.1103/PhysRevLett.77.2154.
2. A. Bassi et al., Models of Wave-function Collapse, Underlying Theories, and Experimental Tests, Reviews of Modern Physics 85, 471 (2013), https://doi.org/10.1103/RevModPhys.85.471.
3. W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58, 13–30 (1963), https://doi.org/10.1080/01621459.1963.10500830.
4. R. Tumulka, A Relativistic GRW Flash Process With Interaction, https://arxiv.org/abs/2002.00482.
5. OSF, Registrations and Preregistrations, https://help.osf.io/article/330-welcome-to-registrations (accessed 2026-12-28).
6. I. Manoharan, SRCM-IV: Calibrated Experimental Designs, Real Interferometry and Conditional Model Exclusion, https://sci-layer.vercel.app/articles/single-reality-commit-model-iv (2026). Source https://github.com/ilakkmanoharan/ilak-conjectures/tree/c2200d35592dc3cbaf346af93a0f761d3212ace7/theory/SRCM-31-40-2026-12-27.
