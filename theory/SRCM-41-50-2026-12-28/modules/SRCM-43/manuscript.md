# Independent Environmental Calibration and Error Budget

Research ID SRCM-43-2026-12-28 (SRCM-V).

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0.

**Status and attribution.** Proposed pre-acquisition research protocol; no new laboratory observations, enrolled laboratory, or external preregistration receipt. The author supplied the single-reality, record-centered concept and research objectives. ChatGPT extensively assisted theory, mathematical reductions, proofs, Lean implementation, protocol, statistical simulations, literature review and drafting. Author's independent review and peer review not asserted. Intended manuscript license CC BY 4.0 where eligible; third-party licenses unaffected. A public versioned protocol is not equivalent to an externally registered experiment.

## Abstract

This standalone protocol contribution examines independent environmental calibration and error budget within the author's proposed single-reality research program. It provides mathematical reductions, conditional tests, counterexamples, exact finite Lean support and specific open experimental obligations. No laboratory data or ontological exclusion is claimed.

## SRCM-43: Independent Environmental Calibration and Error Budget

### 43.1 Operational requirement

Let $\Phi_a$ be the standard physical channel on the accessible system, including environment-driven losses and optical readout, for arm a. Let $\widehat\Phi_a$ be the frozen conventional prediction, constructed from independent process calibration and measured environment parameters. For any score observable $M$ with operator norm at most one, $|\operatorname{tr} M(\rho_a-\hat\rho_a)|\le\|\rho_a-\hat\rho_a\|_1$ by trace-norm duality. If independently justified bounds on state/channel errors for the fixed input are b_S,b_R, the score-contrast error is at most their sum. Diamond norm bounds are sufficient but not necessary; finite tomography of an inaccessible environment is not assumed to establish such a bound automatically.

### 43.2 Calibration budget and protocol

Allocate B=0.005 across channel/leakage (0.002), phase/timing (0.0015), and loss/detector drift (0.0015). These component caps are design targets. Before primary runs, separate calibration experiment: marker process tomography with conventional preparation states, phase quadrature calibration, dark counts and detector efficiencies, loss and herald accounting, vibration/thermal/logged pulse drift, reset/carryover pilot. Use a joint confidence guarantee at least 97.5%; individual components can split 0.025/3 by Bonferroni with no assumed independence. Validate transfer of calibration to confirmatory time window; retain pre/post monitoring samples independent of condition labels. A validated bound can fail due to hidden modes or drift. If any component is not justified, abort inference and amend before new data. Do not estimate B by tuning to the primary contrast.

### 43.3 Proof and counterexample

If residuals $\nu_j$ obey $|\nu_j|\le b_j$, triangle inequality gives $|\sum\nu_j|\le\sum b_j$. A phase-flip ordinary channel can always mimic exponential damping using phase-flip probability $(1-e^{-k})/2$. If omitted conventional phase noise is unbounded, the same residual can be explained without new physics; a calibration certificate is not a universal statement about all conceivable environments. H43: furnish independent joint channel and noise certificates for a real apparatus.

### Formalization and reproduction

Declarations: `component_budget`, `calibrated_contrast`, `calibration_failure_not_hidden`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.

## References

1. B. G. Englert, Fringe Visibility and Which-Way Information: An Inequality, Physical Review Letters 77, 2154 (1996), https://doi.org/10.1103/PhysRevLett.77.2154.
2. A. Bassi et al., Models of Wave-function Collapse, Underlying Theories, and Experimental Tests, Reviews of Modern Physics 85, 471 (2013), https://doi.org/10.1103/RevModPhys.85.471.
3. W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58, 13–30 (1963), https://doi.org/10.1080/01621459.1963.10500830.
4. R. Tumulka, A Relativistic GRW Flash Process With Interaction, https://arxiv.org/abs/2002.00482.
5. OSF, Registrations and Preregistrations, https://help.osf.io/article/330-welcome-to-registrations (accessed 2026-12-28).
6. I. Manoharan, SRCM-IV: Calibrated Experimental Designs, Real Interferometry and Conditional Model Exclusion, https://sci-layer.vercel.app/articles/single-reality-commit-model-iv (2026). Source https://github.com/ilakkmanoharan/ilak-conjectures/tree/c2200d35592dc3cbaf346af93a0f761d3212ace7/theory/SRCM-31-40-2026-12-27.
