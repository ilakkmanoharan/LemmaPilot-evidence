# SRCM-38: Model Discrimination with Independent Calibration

Research identifier: SRCM-38-2026-12-27-v1.0.

Ilakkuvaselvi Manoharan | Independent researcher | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

**Preprint status and attribution.** The author supplied the original record-centered single-reality concept and research objectives. ChatGPT assisted extensively with mathematical and statistical development, Lean implementation, literature search, independent computational analysis of published third-party measurements, synthetic design calculations, and manuscript drafting. No independent author review, laboratory experiment performed by the author, peer review, physical proof of one universe, or full formal verification of quantum field dynamics is asserted. Proposed manuscript license CC BY 4.0 where eligible; third-party materials retain their own licenses and attribution. The author must review before personal publication attestations.

## Abstract

We formulate model discrimination as separation of calibrated predictive bands and prove the impossibility of distinguishing exact observationally equivalent laws.

## Investigation

### 38.1 Models and design

For each setting $j$, consider measured calibrated log-loss or visibility contrast $Y_j$. Let $M_0$ be conventional quantum dynamics with measured environmental nuisance; $M_G,M_C$ be GRW/CSL including realistic apparatus response; $M_R$ the conjectural record-specific dynamics. Let predicted means $\mu_j(m,\eta)$ depend on model parameters and nuisance $\eta$. Use independent calibration data to construct a simultaneous nuisance set $\mathcal N$, not a freely adjustable fit on the test set. The same raw observables and fixed inclusion rules must be used for all models.

### 38.2 Mathematical theorems

**38A (disjoint bands).** If model A predicts $Y\in[a-r_A,a+r_A]$ and model B predicts $Y\in[b-r_B,b+r_B]$ on a joint calibration/measurement event, and $a+r_A<b-r_B$, no $Y$ belongs to both bands. Proof: a common value would satisfy $b-r_B\le Y\le a+r_A$, contradiction. Generalize to vector confidence regions: disjoint intersection excludes simultaneous fit. If bands overlap, non-rejection is not proof of either model.

**38B (observational equivalence).** If two models induce identical probability laws on the full accessible data space, then every measurable decision rule has identical output law under the two models, by equality of preimage probabilities. In particular, deterministic adjudicators of identical law representations agree (Lean abstraction). Neither more trials nor stronger fitting can distinguish exact observational equivalence. A channel-level equivalent GRW/CSL or dephasing description is a genuine competing explanation.

**38C (common offset).** If $Y_1=c+a$ and $Y_2=c+b$ then $Y_1-Y_2=a-b$. A same-mass record/sham contrast may cancel common contributions, but only under the calibrated common-offset assumption. Two mass or path-length settings and sham interventions increase design rank; parameter degeneracies otherwise persist.

### 38.3 Model-selection plan

For actual data with count likelihoods, fit physically validated mean counts and noise with pre-registered nuisance and prior ranges. Use likelihood-ratio calibration or parametric bootstrap for boundaries/multiple nuisance, held-out predictive scores and sensitivity to nuisance priors. No likelihood-ratio or Bayes factor for SRCM is computed from legacy scans: the model response is not calibrated and $\eta$ remains unidentified. The outcome of SRCM-36 is a fixed-period OLS contrast check only. A positive model separation requires a replicated calibrated difference not explained by arbitrary environmental channels; a null result restricts the specific additional-coupling family but not all interpretations.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `disjoint_prediction_bands`, `identical_laws_same_test`, `fit_affine_residual_cancel`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31/32/35/36; 39/40.

**Open hypothesis SRCM-38.** H38: show predictive regions disjoint under a physically justified covariant measurement/record model and independently measured nuisance; estimate likelihoods on confirmatory data.

## References

- Manoharan, I. (2026). Single-Reality Commit Model III: Calibrated Tests, Covariant Record Dynamics and Conditional Model Exclusion. SRCM-21–30, SciLayer preprint. https://sci-layer.vercel.app/articles/single-reality-commit-model-iii

- Bassi, A., Lochan, K., Satin, S., Singh, T. P., & Ulbricht, H. (2013). Models of wave-function collapse, underlying theories, and experimental tests. Rev. Mod. Phys. 85, 471. https://doi.org/10.1103/RevModPhys.85.471

- Pedalino, S., Ramírez Galindo, B. E., Ferstl, R., Hornberger, K., Arndt, M., & Gerlich, S. (2025). Probing quantum mechanics with nanoparticle matter-wave interferometry — Dataset and code. Zenodo. https://doi.org/10.5281/zenodo.17502163. Related Nature 649, 866–870 (2026), https://doi.org/10.1038/s41586-025-09917-9. Source data CC BY 4.0.

- Hoeffding, W. (1963). Probability inequalities for sums of bounded random variables. J. Am. Stat. Assoc. 58, 13–30. https://doi.org/10.1080/01621459.1963.10500830
