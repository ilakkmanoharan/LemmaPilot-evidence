# SRCM-35: Conservative Statistical Power and Detectable Visibility Loss

Research identifier: SRCM-35-2026-12-27-v1.0.

Ilakkuvaselvi Manoharan | Independent researcher | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

**Preprint status and attribution.** The author supplied the original record-centered single-reality concept and research objectives. ChatGPT assisted extensively with mathematical and statistical development, Lean implementation, literature search, independent computational analysis of published third-party measurements, synthetic design calculations, and manuscript drafting. No independent author review, laboratory experiment performed by the author, peer review, physical proof of one universe, or full formal verification of quantum field dynamics is asserted. Proposed manuscript license CC BY 4.0 where eligible; third-party materials retain their own licenses and attribution. The author must review before personal publication attestations.

## Abstract

We derive distribution-free fixed-phase sample-size sufficient conditions under independent Bernoulli outcomes, and exhibit a hard calibration floor.

## Investigation

### 35.1 Sampling assumptions

Assume independent bounded outcomes $X\in\{0,1\}$ within each arm, equal $n$ per arm, stable known phase and the positive visibility branch $V=2p-1$. A calibrated signed contrast $D=V_C-V_R$ (minus a fixed known model correction if required) has estimator $\hat D$. If phase is not fixed, use both quadratures and an independently justified simultaneous confidence region; this formula does not apply directly to fitted positive amplitudes, postselected counts, correlated runs or uncertain model correction. Assume null nuisance band $|N|\le B$.

### 35.2 Theorems

**35A (confidence radius).** Hoeffding gives $\Pr(|\hat p-p|>e)\le2e^{-2ne^2}$. Union bound over two arms gives probability at most $4e^{-2ne^2}$. Thus $e=\sqrt{\log(4/\alpha)/(2n)}$ and $|\hat D-D|\le4e=r_\alpha=\sqrt{8\log(4/\alpha)/n}$ jointly with probability at least $1-\alpha$. A one-sided rule $\hat D>B+r_\alpha$ has null false-positive probability at most $\alpha$ under these assumptions. The factor four converts two probability errors to two visibility errors.

**35B (sufficient power).** If the true calibrated contrast is at least $\delta>B$, then on the $1-\beta$ event $\hat D\ge\delta-r_\beta$. Power at least $1-\beta$ follows if $r_\alpha+r_\beta<\delta-B$. A sufficient integer sample count strictly exceeding $8(\sqrt{\log(4/\alpha)}+\sqrt{\log(4/\beta)})^2/(\delta-B)^2$ per arm ensures the inequality. The implementation uses floor plus one to ensure strict inequality. $\delta$ is true contrast, not necessarily a physical effect: a worst-case physical effect $\theta$ with adverse nuisance $-B$ requires $\delta=\theta-B$, so the gap is $\theta-2B$.

**35C (nuisance floor).** If $0\le\theta\le2B$, the alternative band $[\theta-B,\theta+B]$ overlaps the null $[-B,B]$: both can yield $D=\theta-B$. Even infinite samples cannot separate these composite models using this observable alone. Calibration and design, not simply collecting more data, are essential.

### 35.3 Synthetic sample design and counterexamples

At $\alpha=0.05$, $\beta=0.20$, $\delta=0.05$, $B=0.005$, the sufficient design requires 57,775 independent outcomes per arm. At $\delta=0.02$ and $B=0.005$, 519,969 per arm. At $\delta\le B$, this sufficient rule cannot provide finite power. These are conservative sample sizes for the stated contrast estimator, not optimal statistical bounds or actual scheduled experiments. Correlated drifts invalidate iid Hoeffding; paired/block bootstrap, cluster randomization or calibrated martingale methods would be alternatives. Pre-register alpha allocation across settings and independent confirmatory replication.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `contrast_error_bound`, `visibility_error_bound`, `sufficient_detection`, `nuisance_floor`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31, 36; 38–39.

**Open hypothesis SRCM-35.** H35: establish experimentally justified independence or concentration for real acquisition blocks, valid phase estimation and a calibrated systematic-error bound small enough for a feasible design.

## References

- Manoharan, I. (2026). Single-Reality Commit Model III: Calibrated Tests, Covariant Record Dynamics and Conditional Model Exclusion. SRCM-21–30, SciLayer preprint. https://sci-layer.vercel.app/articles/single-reality-commit-model-iii

- Hoeffding, W. (1963). Probability inequalities for sums of bounded random variables. J. Am. Stat. Assoc. 58, 13–30. https://doi.org/10.1080/01621459.1963.10500830

- Pedalino, S., Ramírez Galindo, B. E., Ferstl, R., Hornberger, K., Arndt, M., & Gerlich, S. (2025). Probing quantum mechanics with nanoparticle matter-wave interferometry — Dataset and code. Zenodo. https://doi.org/10.5281/zenodo.17502163. Related Nature 649, 866–870 (2026), https://doi.org/10.1038/s41586-025-09917-9. Source data CC BY 4.0.
