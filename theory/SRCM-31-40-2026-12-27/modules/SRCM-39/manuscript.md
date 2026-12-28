# SRCM-39: Conditional Exclusion Bounds for Physical Collapse Families

Research identifier: SRCM-39-2026-12-27-v1.0.

Ilakkuvaselvi Manoharan | Independent researcher | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

**Preprint status and attribution.** The author supplied the original record-centered single-reality concept and research objectives. ChatGPT assisted extensively with mathematical and statistical development, Lean implementation, literature search, independent computational analysis of published third-party measurements, synthetic design calculations, and manuscript drafting. No independent author review, laboratory experiment performed by the author, peer review, physical proof of one universe, or full formal verification of quantum field dynamics is asserted. Proposed manuscript license CC BY 4.0 where eligible; third-party materials retain their own licenses and attribution. The author must review before personal publication attestations.

## Abstract

We derive conditional exclusion inequalities for positive attenuation families, with a transparent confidence and nuisance budget. No new numerical physical collapse bound is inferred from the uncalibrated legacy data.

## Investigation

### 39.1 Definitions and conditions

Suppose measured differential log-loss $Y=-\log(V_R/V_C)$, both visibilities positive, satisfies $Y=N+E+\lambda A$ with $|N|\le B$, $|E|\le R$ on a stated simultaneous confidence event, $\lambda\ge0$, $A>0$. Values and uncertainties in log-loss must be computed from valid visibility confidence regions, not from the fixed-phase visibility units of SRCM-35 without transformation. If numerator/denominator bands include zero, a finite log bound may fail. Define $U=Y+B+R$.

### 39.2 Bounds

**39A (upper bound).** $\lambda A\le U$, so $\lambda\le U/A$. Nonnegative $\lambda$ implies $U\ge0$ for a compatible observation. Any parameter class with $\lambda\ge\lambda_{\min}>U/A$ is excluded on the assumed event. If $U<0$, the entire nonnegative idealized model has no compatible value. For several settings take the minimum of bounds only with joint simultaneous coverage.

**39B (uncertain exposure).** If $A\ge A_{\min}>0$, then $\lambda\le U/A_{\min}$ for compatible $U\ge0$. No uniform upper bound follows if exposure can approach zero. Exact finite-grid division: for integers $a>0$, $a\ell\le u<a(\ell+1)$ implies $\lfloor u/a\rfloor=\ell$. This certifies a floor calculation, not real-valued rate inference.

**39C (contrast variants).** For the absolute visibility effect model $\theta=V_C(1-e^{-\lambda A})$ with calibrated $V_C>0$, if $0\le U<V_C$, solve $e^{-\lambda A}\ge1-U/V_C$ to obtain $\lambda\le-\log(1-U/V_C)/A$. At $U\ge V_C$ this upper bound is vacuous. This nonlinear transform is analytic only. GRW/CSL exponent bounds require full model response, $A$ equal to their own integrated rates, not an arbitrary record exposure.

### 39.3 Illustrative design

If a future log-loss measurement gives $Y=0.02$, $B=0.01$, $R=0.01$, and $A=2$, then $\lambda\le0.02$ on the assumed simultaneous confidence event. This is a hypothetical number, not derived from Vienna data or a laboratory claim. Because the legacy scans do not measure $V_R/V_C$ for randomized record/sham arms and have no independently bounded record-channel nuisance, the present manuscript reports no empirical numerical SRCM, GRW or CSL exclusion bound. Use independent uncertainty propagation, pre-registered intervals and positive exposure.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `bounded_effect_excludes_minimum`, `scaled_upper_bound`, `grid_nonnegative_bound`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31/32/35/38; 40.

**Open hypothesis SRCM-39.** H39: acquire calibrated visibility ratio intervals and strictly positive exposure lower bounds across settings and apply the above inequalities to a specified physical rate family.

## References

- Manoharan, I. (2026). Single-Reality Commit Model III: Calibrated Tests, Covariant Record Dynamics and Conditional Model Exclusion. SRCM-21–30, SciLayer preprint. https://sci-layer.vercel.app/articles/single-reality-commit-model-iii

- Bassi, A., Lochan, K., Satin, S., Singh, T. P., & Ulbricht, H. (2013). Models of wave-function collapse, underlying theories, and experimental tests. Rev. Mod. Phys. 85, 471. https://doi.org/10.1103/RevModPhys.85.471

- Pedalino, S., Ramírez Galindo, B. E., Ferstl, R., Hornberger, K., Arndt, M., & Gerlich, S. (2025). Probing quantum mechanics with nanoparticle matter-wave interferometry — Dataset and code. Zenodo. https://doi.org/10.5281/zenodo.17502163. Related Nature 649, 866–870 (2026), https://doi.org/10.1038/s41586-025-09917-9. Source data CC BY 4.0.
