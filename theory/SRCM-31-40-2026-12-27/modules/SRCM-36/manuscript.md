# SRCM-36: Independent Analysis of Vienna Sodium-Cluster Interferometry

Research identifier: SRCM-36-2026-12-27-v1.0.

Ilakkuvaselvi Manoharan | Independent researcher | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

**Preprint status and attribution.** The author supplied the original record-centered single-reality concept and research objectives. ChatGPT assisted extensively with mathematical and statistical development, Lean implementation, literature search, independent computational analysis of published third-party measurements, synthetic design calculations, and manuscript drafting. No independent author review, laboratory experiment performed by the author, peer review, physical proof of one universe, or full formal verification of quantum field dynamics is asserted. Proposed manuscript license CC BY 4.0 where eligible; third-party materials retain their own licenses and attribution. The author must review before personal publication attestations.

## Abstract

We independently fit all 95 published 2025 Vienna sodium-cluster interference scans using fixed-period harmonic regression. This reproduces measured periodic contrast under a restricted regression model, not the full authors' physical analysis or an SRCM test.

## Investigation

### 36.1 Provenance and data

Download the exact 88,626-byte Na-Cluster-Interference.zip from the public Zenodo dataset DOI 10.5281/zenodo.17502163 by Pedalino et al. (CC BY 4.0), associated with Nature DOI 10.1038/s41586-025-09917-9. MD5 7917961b27676f4e9df3af6d3b01c374 matches the repository; SHA-256 recorded in the exact-byte provenance file (prefix b92355d06e06f16b, suffix 79e6a894003b9a). Parse the spreadsheet and the 95 tab-delimited scans from 22 April 2025. Each has 41 positions and nonnegative counts; all 95 have G1 power at least 1 mW. The grating period 133 nm follows the authors' analysis code. No new measurement is attributed to this author. The source archive is downloaded by a checksum-verifying script; source code is not copied.

### 36.2 Harmonic model and reductions

Fit by unweighted least squares $y_j=a+b\cos(2\pi x_j/d)+c\sin(2\pi x_j/d)+\epsilon_j$, $d=133$ nm fixed, with rank-three design. From trigonometric addition,
$V=\sqrt{b^2+c^2}/a$ for $a>0$; phase $\phi=\operatorname{atan2}(-c,b)$. **36A:** four ideal quadrature means $a+b,a+c,a-b,a-c$ give contrasts $2b,2c$ and sum $4a$. **36B:** OLS normal equations minimize residual sum of squares; for rank-three $X$, $\hat\beta=(X^TX)^{-1}X^Ty$. Delta-method standard error uses gradient $(-A/a^2,b/(aA),c/(aA))$, $A=\sqrt{b^2+c^2}>0$. Covariance is $s^2(X^TX)^{-1}$ with $s^2=RSS/(n-3)$. A model-conditional F statistic against intercept-only is $[(RSS_0-RSS)/2]/[RSS/(n-3)]$. Under independent homoskedastic Gaussian noise and fixed design, it has $F_{2,n-3}$ null law. We do not assert those noise assumptions are established for count data.

### 36.3 Empirical reanalysis outcomes

95 scans, 3,895 position/count pairs and 10,772,714 summed counts. The median fitted visibility is 2.3765%. Scan 55 at G2 power 15.252 mW has the largest fitted visibility, 9.7535%, with model-conditional delta-method SE 0.6983 percentage points; this is a maximum selected after inspecting all scans and not a simultaneous confidence interval. 52 nominal F p-values are below 0.05 and 41 below 0.05/95 (Bonferroni threshold), conditional on the Gaussian regression assumptions. Do not treat those scan counts as independent evidence of collapse. Near zero amplitude, positive amplitude bias and phase nonidentifiability require different inference. Fits are empirical computations using published third-party data; no missing record/control arms are invented.

### 36.4 What the data do and do not establish

Signal periodicity is consistent with the original interferometry experiment; full quantum-versus-classical comparison needs the apparatus's Talbot–Lau theory, velocity and mass distributions, detection normalization and noise. There are no independently randomized SRCM record/sham arms; the data do not identify $A$ or $B$ or fit an SRCM rate. Do not transform the observed maximum into a bound against GRW, CSL, or multiverse theories without a calibrated prediction. The executable source, exact raw archive hashes, 95-row derived CSV, summary JSON, figure and regression tests are included. Reproduce with Python 3.12 and pinned packages, then run the checksum-verifying analysis script. See Figure 1.

![Independent fit to the published 2025 data: all 95 fitted visibilities and selected scan 55. The selected maximum is descriptive; the measurements are not record/sham arms. Data: Pedalino et al., CC BY 4.0.](evidence/interferometry-fit.png){width=95%}

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `four_phase_cosine_contrast`, `four_phase_mean`, `two_partial_count_sums`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31, 35; 38, 39.

**Open hypothesis SRCM-36.** H36: acquire independently controlled record/sham data and per-run channel calibration; reproduce apparatus theory and fit loss parameters with uncertainty. The existing dataset is a real-data baseline, not this decisive test.

## References

- Pedalino, S., Ramírez Galindo, B. E., Ferstl, R., Hornberger, K., Arndt, M., & Gerlich, S. (2025). Probing quantum mechanics with nanoparticle matter-wave interferometry — Dataset and code. Zenodo. https://doi.org/10.5281/zenodo.17502163. Related Nature 649, 866–870 (2026), https://doi.org/10.1038/s41586-025-09917-9. Source data CC BY 4.0.

- Bassi, A., Lochan, K., Satin, S., Singh, T. P., & Ulbricht, H. (2013). Models of wave-function collapse, underlying theories, and experimental tests. Rev. Mod. Phys. 85, 471. https://doi.org/10.1103/RevModPhys.85.471

- Fein, Y. Y. et al. (2019). Quantum superposition of molecules beyond 25 kDa. Nat. Phys. 15, 1242–1245. https://doi.org/10.1038/s41567-019-0663-9

- Manoharan, I. (2026). Single-Reality Commit Model III: Calibrated Tests, Covariant Record Dynamics and Conditional Model Exclusion. SRCM-21–30, SciLayer preprint. https://sci-layer.vercel.app/articles/single-reality-commit-model-iii
