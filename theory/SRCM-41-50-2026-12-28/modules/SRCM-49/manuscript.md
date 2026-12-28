# Falsification of Specified Model Families

Research ID SRCM-49-2026-12-28 (SRCM-V).

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0.

**Status and attribution.** Proposed pre-acquisition research protocol; no new laboratory observations, enrolled laboratory, or external preregistration receipt. The author supplied the single-reality, record-centered concept and research objectives. ChatGPT extensively assisted theory, mathematical reductions, proofs, Lean implementation, protocol, statistical simulations, literature review and drafting. Author's independent review and peer review not asserted. Intended manuscript license CC BY 4.0 where eligible; third-party licenses unaffected. A public versioned protocol is not equivalent to an externally registered experiment.

## Abstract

This standalone protocol contribution examines falsification of specified model families within the author's proposed single-reality research program. It provides mathematical reductions, conditional tests, counterexamples, exact finite Lean support and specific open experimental obligations. No laboratory data or ontological exclusion is claimed.

## SRCM-49: Falsification of Specified Model Families

### 49.1 Confidence-set test

Let model M predict a set P_M of adjusted mean scores with parameters restricted before testing. Given joint calibrated confidence interval C=[Y-B-r_s,Y+B+r_s], reject M when $C\cap P_M=\emptyset$. If the model and calibration assumptions hold, the true mean lies in P_M and in C on coverage event, so false rejection probability is bounded by the allocated error. Across multiple predeclared settings use simultaneous bands (e.g. Bonferroni); disjoint coordinate sets suffice for rejection, but pairwise overlap does not guarantee a common parameter vector. With identical nuisance bounds and sampling radii, two singleton predictions a<b have disjoint expanded bands only when $b-a>2(B+r_s)$. Even at infinite n, if b-a<=2B there is an overlap witness y=b-B when a=0.

### 49.2 Meaning of rejection

Rejecting conventional calibrated channel family is not rejecting all conventional quantum mechanics. Rejecting lambda above a lower theoretical threshold is not rejecting all single-world models. A model with unspecified rate or arbitrary noise is non-falsifiable by this observation alone. If two interpretations assign identical probabilities to every accessible experiment, each statistical test has the same law under both. Proof: push forward their common outcome distribution by the test function. A detector records one outcome in both ordinary single-outcome accounts and branch-relative accounts; that fact is not a proof of global ontological uniqueness.

### 49.3 Counterexample

Phase-flip noise at q=(1-e^{-lambda A})/2 produces exactly the off-diagonal suppression of the proposed pure-dephasing rate. Unless independent calibration excludes that conventional explanation, the two are operationally equivalent for the tested observable. H49: construct predeclared model families and independent calibrated predictions whose sets separate at feasible settings; no physical exclusion yet.

### Formalization and reproduction

Declarations: `separate_bands`, `overlapping_bands`, `distinguishability_requires_difference`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.

## References

1. B. G. Englert, Fringe Visibility and Which-Way Information: An Inequality, Physical Review Letters 77, 2154 (1996), https://doi.org/10.1103/PhysRevLett.77.2154.
2. A. Bassi et al., Models of Wave-function Collapse, Underlying Theories, and Experimental Tests, Reviews of Modern Physics 85, 471 (2013), https://doi.org/10.1103/RevModPhys.85.471.
3. W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58, 13–30 (1963), https://doi.org/10.1080/01621459.1963.10500830.
4. R. Tumulka, A Relativistic GRW Flash Process With Interaction, https://arxiv.org/abs/2002.00482.
5. OSF, Registrations and Preregistrations, https://help.osf.io/article/330-welcome-to-registrations (accessed 2026-12-28).
6. I. Manoharan, SRCM-IV: Calibrated Experimental Designs, Real Interferometry and Conditional Model Exclusion, https://sci-layer.vercel.app/articles/single-reality-commit-model-iv (2026). Source https://github.com/ilakkmanoharan/ilak-conjectures/tree/c2200d35592dc3cbaf346af93a0f761d3212ace7/theory/SRCM-31-40-2026-12-27.
