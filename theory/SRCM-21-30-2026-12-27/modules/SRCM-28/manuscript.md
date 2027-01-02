# SRCM-28: Macroscopic interference threshold and parameter bounds

Research ID SRCM-28-2026-12-27; companion to SRCM-III.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

Research preprint, CC BY 4.0 intended where eligible. Original motivation and research questions supplied by the author; ChatGPT assisted extensively with mathematical development, formal proof programming, experiments (synthetic computations), reference finding and manuscript preparation. No independent human review or physical experiment is asserted. The named author must review and approve before personal attestations. This is not peer reviewed.

## Abstract

This module develops the specific question, assumptions, reductions, proofs, counterexamples and open hypothesis below. It is a restricted mathematical contribution to the SRCM research program, not a physical or ontological proof.

## SRCM-28 — Macroscopic interference threshold and parameter bounds

**Question 28.** At which exposure might an objectively irreversible commit prediction differ from standard unitary evolution?

**Candidate.** For fixed physical interferometer, assume independently calibrated control coherence $V_0>0$ and additional factor $e^{-\lambda A(m,\Delta x,T)}$ with nonnegative exposure. A purely illustrative family is $A=(m/m_0)^2(1-e^{-(\Delta x/r_0)^2})T/T_0$ with positive scales; dimensionless, nonnegative and increasing with mass, separation magnitude and dwell time. This is not the CSL many-body form factor, which depends on mass density and geometry.

**28A (threshold).** For a desired fractional residual $0<r<1$, $V/V_0\le r$ iff $\lambda A\ge-\log r$ by monotonicity of log. For $A>0$ and calibrated lower residual $V/V_0\ge r_{min}>0$, the model is feasible only if $\lambda\le-\log r_{min}/A$. For $A=0$, no additional damping for any parameter; do not divide by zero. With nuisance $N$ use 21A and uncertainty on $A$. Exact finite survival $s^n$ for $0\le s\le1$ is nonincreasing by multiplication; synthetic tests cover it.

**28B (design).** To distinguish predictions whose Bernoulli probabilities differ by $\delta>0$ after systematic margins, midpoint classification under independent trials has each error at most $e^{-n\delta^2/2}$ by one-sided Hoeffding. For a fixed one-arm two-simple-hypothesis test, $n\ge2\log(1/\alpha)/\delta^2$ suffices for each error $\le\alpha$; if fitted nuisance or multiple tests, adjust. Example $\delta=0.05$, $\alpha=0.01$ requires 3685 trials after rounding upward. This is planning rather than empirical power from measured data. Vary mass and time while monitoring thermal effects, vibrations, collisions, readout and geometry.

**28C (counterexample).** If exposure rises with ordinary environmental coupling, uncalibrated extra damping and ordinary damping are indistinguishable. Matter-wave interference beyond 25 kDa reported by Fein et al. demonstrates large-system superposition, not universal absence of a collapse mechanism or a specific bound under this unfit family.

**H28.** Establish apparatus-specific exposure tied to an independently motivated instrument and match against published or new data including systematic uncertainties. Dependencies 21/23/25/27.

**Lean evidence.** `integrated_exposure_monotone`, `threshold_resolved`, `wider_nuisance_weakens`. Nonnegative discrete exposure order, exact rational-grid margins; real exponential and sample bound analytic only. Synthetic checks: 1,617.

## Reproducibility

Run `lean lean/SRCMIII.lean` (Lean 4.19.0) with the shared SRCM-III packet, then `python experiments/run.py` and `python -m unittest discover -s tests -v`. Compare evidence files and SHA256SUMS. No observational data were used.

## References and context

1. A. Bassi, K. Lochan, S. Satin, T. P. Singh and H. Ulbricht, *Models of wave-function collapse, underlying theories, and experimental tests*, Rev. Mod. Phys. 85, 471 (2013). https://arxiv.org/abs/1204.4325
2. R. Tumulka, *A relativistic version of the Ghirardi-Rimini-Weber model*, J. Stat. Phys. 125, 821–840 (2006). https://doi.org/10.1007/s10955-006-9227-3
3. C. J. Fewster and R. Verch, *Quantum fields and local measurements*, Commun. Math. Phys. (2020). https://doi.org/10.1007/s00220-020-03800-6
4. A. M. Gleason, *Measures on the closed subspaces of a Hilbert space*, J. Math. Mech. 6, 885–893 (1957). https://mathweb.ucsd.edu/~nwallach/gleasonq.pdf
5. D. Frauchiger and R. Renner, *Quantum theory cannot consistently describe the use of itself*, Nat. Commun. 9, 3711 (2018). https://arxiv.org/abs/1604.07422
6. K.-W. Bong et al., *A strong no-go theorem on the Wigner's friend paradox*, Nat. Phys. 16, 1199–1205 (2020). https://doi.org/10.1038/s41567-020-0990-x
7. Y. Y. Fein et al., *Quantum superposition of molecules beyond 25 kDa*, Nat. Phys. 15, 1242–1245 (2019). https://doi.org/10.1038/s41567-019-0663-9
8. SRCM-I, https://doi.org/10.5281/zenodo.25704142 ; SRCM-II, https://sci-layer.vercel.app/articles/single-reality-commit-model-ii . These are the author's earlier preprints, not independent confirmations.
