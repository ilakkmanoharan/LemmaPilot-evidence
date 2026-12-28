# Record-Sensitive Discrimination from GRW and CSL

Research ID SRCM-46-2026-12-28 (SRCM-V).

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0.

**Status and attribution.** Proposed pre-acquisition research protocol; no new laboratory observations, enrolled laboratory, or external preregistration receipt. The author supplied the single-reality, record-centered concept and research objectives. ChatGPT extensively assisted theory, mathematical reductions, proofs, Lean implementation, protocol, statistical simulations, literature review and drafting. Author's independent review and peer review not asserted. Intended manuscript license CC BY 4.0 where eligible; third-party licenses unaffected. A public versioned protocol is not equivalent to an externally registered experiment.

## Abstract

This standalone protocol contribution examines record-sensitive discrimination from grw and csl within the author's proposed single-reality research program. It provides mathematical reductions, conditional tests, counterexamples, exact finite Lean support and specific open experimental obligations. No laboratory data or ontological exclusion is claimed.

## SRCM-46: Record-Sensitive Discrimination from GRW and CSL

### 46.1 Conditional comparison

For nonrelativistic ideal rigid translations, define $g(d)=1-e^{-d^2/(4r_C^2)}$. Using fixed rate convention and pointlike identical constituents, simple GRW exponent is $\lambda_G N t g(d)$; mass-proportional CSL small-body exponent is $\lambda_C N^2t g(d)$. Extended density requires the appropriate form-factor integral and actual spacetime trajectories (Bassi et al. [2]). Photon path and material marker cannot be approximated as N identical displaced nucleons without a physical geometry model; no standard CSL bound is extracted here.

Let ideal matched settings hold mass, d, t and environment constant while A differs. A log-coherence model gives $z_j=u F_j+v A_j$ with F_j the frozen integrated mass/separation signature. If F_1=F_2=F, subtraction gives $z_2-z_1=v(A_2-A_1)$. For distinct A, v is identifiable in this restricted exact model. Conversely if A_j=cF_j then $z_j=(u+cv)F_j$ and many parameter pairs produce identical observations. More generally two columns are separated iff $F_1 A_2-F_2 A_1\ne0$; multiply the first equation by A_2 and subtract the second times A_1 to solve u, similarly v. For three independent GRW/CSL/SRCM terms require three linearly independent signature rows; in practice compare each nonnested model with a shared calibrated noise family and held-out conditions.

### 46.2 Experiment and counterexample

Primary photon protocol tests record-associated residual only; secondary material-marker settings vary dwell and marker mass distribution independently with calibrated conventional channels. Predeclare parameter ranges, full geometry, loss, predictions and uncertainty. GRW and CSL effects may themselves be record-correlated through marker mass distributions; merely matching optical pulses does not hold F fixed. Null model enlarged to arbitrary phase noise reproduces proposed damping exactly. Distinguishability requires independent restrictions, not a fitted extra parameter. H46: demonstrate feasible, rank-sufficient hardware settings and bounded model predictions; open full mass-density computation.

### Formalization and reproduction

Declarations: `same_mass_terms_cancel`, `exposure_separation`, `dephasing_equivalence`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.

## References

1. B. G. Englert, Fringe Visibility and Which-Way Information: An Inequality, Physical Review Letters 77, 2154 (1996), https://doi.org/10.1103/PhysRevLett.77.2154.
2. A. Bassi et al., Models of Wave-function Collapse, Underlying Theories, and Experimental Tests, Reviews of Modern Physics 85, 471 (2013), https://doi.org/10.1103/RevModPhys.85.471.
3. W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58, 13–30 (1963), https://doi.org/10.1080/01621459.1963.10500830.
4. R. Tumulka, A Relativistic GRW Flash Process With Interaction, https://arxiv.org/abs/2002.00482.
5. OSF, Registrations and Preregistrations, https://help.osf.io/article/330-welcome-to-registrations (accessed 2026-12-28).
6. I. Manoharan, SRCM-IV: Calibrated Experimental Designs, Real Interferometry and Conditional Model Exclusion, https://sci-layer.vercel.app/articles/single-reality-commit-model-iv (2026). Source https://github.com/ilakkmanoharan/ilak-conjectures/tree/c2200d35592dc3cbaf346af93a0f761d3212ace7/theory/SRCM-31-40-2026-12-27.
