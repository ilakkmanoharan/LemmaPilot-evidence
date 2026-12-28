# SRCM-32: Quantitative GRW, CSL and Record-Sensitive Loss Signatures

Research identifier: SRCM-32-2026-12-27-v1.0.

Ilakkuvaselvi Manoharan | Independent researcher | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

**Preprint status and attribution.** The author supplied the original record-centered single-reality concept and research objectives. ChatGPT assisted extensively with mathematical and statistical development, Lean implementation, literature search, independent computational analysis of published third-party measurements, synthetic design calculations, and manuscript drafting. No independent author review, laboratory experiment performed by the author, peer review, physical proof of one universe, or full formal verification of quantum field dynamics is asserted. Proposed manuscript license CC BY 4.0 where eligible; third-party materials retain their own licenses and attribution. The author must review before personal publication attestations.

## Abstract

We compare the idealized rigid-displacement rates of GRW and mass-proportional CSL against an explicitly proposed record-specific differential attenuation, identifying degeneracy and separating experimental designs.

## Investigation

### 32.1 Assumptions and model definitions

The GRW and CSL models modify quantum dynamics in different ways. In an idealized rigid translation of $N$ independently localized identical nucleon-mass constituents, each with separation $d$, rate convention $\lambda_G$ and localization length $r_C$, define $g(d)=1-\exp[-d^2/(4r_C^2)]$. The GRW suppression exponent is $t\lambda_G N g(d)$ in that limit, by summing independent generator contributions. For mass-proportional CSL and a pointlike mass $M=N m_0$ much smaller than $r_C$, use the mass-normalized exponent $t\lambda_C N^2 g(d)$ with the stated convention for $\lambda_C$. Extended mass density requires an integral form factor; these are not full molecular interferometer predictions. Time-varying separation requires integrating the instantaneous rate. For SRCM consider the phenomenological additional term $\lambda_R A$ when record exposure differs, with $A$ dimensionless. This neither derives the Born rule nor constructs an actual stress-energy source.

### 32.2 Reductions

**32A (limits).** $0\le g(d)<1$; at $d=0$, $g=0$. For $d/r_C\ll1$, $g(d)=d^2/(4r_C^2)+O(d^4/r_C^4)$ by the power series for the exponential. For $d/r_C\to\infty$, $g\to1$. For $N\ge1$, $N^2\ge N$ with strict inequality when $N>1$ since $N(N-1)>0$. This compares scaling only at common $\lambda$, not favored parameter values.

**32B (one-setting nonidentifiability).** With $t g>0$ and measured exponent $D\ge0$, choose $\lambda_G=D/(tNg)$ or $\lambda_C=D/(tN^2g)$. Both reproduce $D$. If $A>0$, $\lambda_R=D/A$ also reproduces it. Thus one visibility point cannot identify any such mechanism.

**32C (two masses).** In otherwise identical point-particle settings $n<m$, the ratios $L_m/L_n=m/n$ versus $(m/n)^2$ differ for a nonzero shared calibrated rate. Cross multiplication gives $nm<m^2$; a scale-factor-free test requires both noise bounds and nonzero reference response. A complementary same-mass record/sham contrast at physically matched controls tests differential exposure; ordinary GRW/CSL rates should not vary just because a label is called a record, but additional couplings may change both models' predictions.

### 32.3 Example and limitations

At $d=r_C$, $g=0.2211992$; for $N=100$, GRW exponent per $\lambda_G t$ is 22.1199, and pointlike CSL per $\lambda_C t$ is 2211.992. These are computed design values, not constraints or rates inferred from observations. The synthetic grid in sensitivity.py explores 12 combinations of mass and displacement; it includes an illustrative 170,000-nucleon cluster scaling and explicitly omits its form factor, path trajectory, velocity and laser interactions. The real Vienna experiment is not such a calibrated two-mass comparison. Physical priors and covariance of nuisance must be handled before model ranking.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `square_dominates_linear`, `square_scaling_strict`, `scaling_separates_two_masses`, `proportional_observations`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31; Bassi review; 38–39.

**Open hypothesis SRCM-32.** H32: find settings whose full calibrated predicted rate signatures for GRW, CSL and SRCM are separated over their parameter ranges, including finite-size effects and environmental channels.

## References

- Manoharan, I. (2026). Single-Reality Commit Model III: Calibrated Tests, Covariant Record Dynamics and Conditional Model Exclusion. SRCM-21–30, SciLayer preprint. https://sci-layer.vercel.app/articles/single-reality-commit-model-iii

- Bassi, A., Lochan, K., Satin, S., Singh, T. P., & Ulbricht, H. (2013). Models of wave-function collapse, underlying theories, and experimental tests. Rev. Mod. Phys. 85, 471. https://doi.org/10.1103/RevModPhys.85.471

- Fein, Y. Y. et al. (2019). Quantum superposition of molecules beyond 25 kDa. Nat. Phys. 15, 1242–1245. https://doi.org/10.1038/s41567-019-0663-9

- Pedalino, S., Ramírez Galindo, B. E., Ferstl, R., Hornberger, K., Arndt, M., & Gerlich, S. (2025). Probing quantum mechanics with nanoparticle matter-wave interferometry — Dataset and code. Zenodo. https://doi.org/10.5281/zenodo.17502163. Related Nature 649, 866–870 (2026), https://doi.org/10.1038/s41586-025-09917-9. Source data CC BY 4.0.
