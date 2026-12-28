# Physical Rate Estimation and Confidence Bounds

Research ID SRCM-45-2026-12-28 (SRCM-V).

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0.

**Status and attribution.** Proposed pre-acquisition research protocol; no new laboratory observations, enrolled laboratory, or external preregistration receipt. The author supplied the single-reality, record-centered concept and research objectives. ChatGPT extensively assisted theory, mathematical reductions, proofs, Lean implementation, protocol, statistical simulations, literature review and drafting. Author's independent review and peer review not asserted. Intended manuscript license CC BY 4.0 where eligible; third-party licenses unaffected. A public versioned protocol is not equivalent to an externally registered experiment.

## Abstract

This standalone protocol contribution examines physical rate estimation and confidence bounds within the author's proposed single-reality research program. It provides mathematical reductions, conditional tests, counterexamples, exact finite Lean support and specific open experimental obligations. No laboratory data or ontological exclusion is claimed.

## SRCM-45: Physical Rate Estimation and Confidence Bounds

### 45.1 Identified set

Suppose record-arm conventional signed score $q\in(0,1]$ is independently known after loss and recovery calibration, sham exposure is zero, and additional pure dephasing damps record score as $q\exp(-\lambda A)$ for a fixed positive exposure A. This candidate law assumes a fixed positive phase quadrature, no population/loss change, and no extra sham effect. Define A operationally as the dwell-time integral of squared independently calibrated classical marker-readout distinguishability divided by a predeclared reference duration, with no untested identification as physical record complexity. Exposure uncertainty or extra sham effect must be added to the model / interval; do not fit A from primary loss.

Then $\theta=q(1-e^{-\lambda A})$ with $\lambda\ge0$. This map is strictly increasing for finite lambda, differentiating to $qA e^{-\lambda A}>0$, with range [0,q). At observed Y, on the joint confidence event $L=Y-B-r_s\le\theta\le U=Y+B+r_s$. Intersect [L,U] with [0,q). If U<0 or L>=q, no finite compatible rate. Otherwise inversion gives lower $-\log(1-\max(0,L)/q)/A$ and upper $-\log(1-\max(0,U)/q)/A$ if U<q, infinity if U>=q. The formulas use log1p numerically. With uncertain q,A, take the union over their independently certified range or profile the nuisance; single plug-in inversion is not coverage-valid.

### 45.2 Proof and interpretation

Monotonicity and substitution prove the interval. If conventional score q is zero, all lambdas predict theta=0: identification fails. If A=0, same degeneracy. A finite confidence upper bound excludes only rates beyond that bound within this phenomenological model. In a no-signal result, rates arbitrarily close to zero remain compatible. The synthetic q in the computation is a design input, not a measured q. H45: physically validate fixed exposure and q with independent uncertainty, then infer lambda using actual blinded data.

### Formalization and reproduction

Declarations: `effect_interval`, `bounded_reference_excludes`, `monotone_interval_transport`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.

## References

1. B. G. Englert, Fringe Visibility and Which-Way Information: An Inequality, Physical Review Letters 77, 2154 (1996), https://doi.org/10.1103/PhysRevLett.77.2154.
2. A. Bassi et al., Models of Wave-function Collapse, Underlying Theories, and Experimental Tests, Reviews of Modern Physics 85, 471 (2013), https://doi.org/10.1103/RevModPhys.85.471.
3. W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58, 13–30 (1963), https://doi.org/10.1080/01621459.1963.10500830.
4. R. Tumulka, A Relativistic GRW Flash Process With Interaction, https://arxiv.org/abs/2002.00482.
5. OSF, Registrations and Preregistrations, https://help.osf.io/article/330-welcome-to-registrations (accessed 2026-12-28).
6. I. Manoharan, SRCM-IV: Calibrated Experimental Designs, Real Interferometry and Conditional Model Exclusion, https://sci-layer.vercel.app/articles/single-reality-commit-model-iv (2026). Source https://github.com/ilakkmanoharan/ilak-conjectures/tree/c2200d35592dc3cbaf346af93a0f761d3212ace7/theory/SRCM-31-40-2026-12-27.
