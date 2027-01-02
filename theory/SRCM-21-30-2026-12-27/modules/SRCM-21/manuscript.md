# SRCM-21: Calibrated environmental noise and collapse identifiability

Research ID SRCM-21-2026-12-27; companion to SRCM-III.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

Research preprint, CC BY 4.0 intended where eligible. Original motivation and research questions supplied by the author; ChatGPT assisted extensively with mathematical development, formal proof programming, experiments (synthetic computations), reference finding and manuscript preparation. No independent human review or physical experiment is asserted. The named author must review and approve before personal attestations. This is not peer reviewed.

## Abstract

This module develops the specific question, assumptions, reductions, proofs, counterexamples and open hypothesis below. It is a restricted mathematical contribution to the SRCM research program, not a physical or ontological proof.

## SRCM-21 — Calibrated environmental noise and collapse identifiability

**Question 21.** Can an additional commit mechanism be identified independently of ordinary noise?

**Definitions and hypotheses.** Run matched randomized control and record arms with identical pulse sequence, physical duration, readout and independently bounded environmental coupling differences. Let interference visibilities be $V_C,V_R$ in $(0,1]$; after controlling preparation and measurement biases let $D= -\log(V_R/V_C)$ be dimensionless differential log-loss. Assume *only as a proposed model* $D=N+\lambda A$, with $A>0$ a preregistered dimensionless exposure (e.g. integrated calibrated distinguishability), $\lambda\ge0$, and nuisance $N\in[n_-,n_+]$. If $V_R>V_C$, $D$ may be negative; do not clip it. For independent trials with Bernoulli outcomes and fixed phase, $V=2p_+-1$ on the positive visibility branch. If phase drifts, estimate both quadratures rather than interpret a single fringe point as visibility.

**21A (identified interval).** If $D\in[d_-,d_+]$ on a simultaneous confidence event, then
$$\max(0,(d_--n_+)/A)\le\lambda\le(d_+-n_-)/A.$$
Proof: subtract nuisance bounds from the observed bounds and divide by positive exposure. If upper endpoint is negative or below lower endpoint the specified model is infeasible. Positive lower endpoint excludes zero for this nuisance model; it does not establish collapse. If $A\in[A_-,A_+]$ with $A_->0$, divide nonnegative lower loss by $A_+$, upper loss by $A_-$.

**21B (non-identifiability).** If $D>0$ with unrestricted nuisance, $(N,\lambda)=(D,0)$ and $(0,D/A)$ predict the same differential visibility. More generally shifting $N$ by $tA$ and $\lambda$ by $-t$ leaves it invariant when permitted. Thus a reduced dephasing channel alone cannot separate collapse from unobserved environment. Fit multiple exposures with an independent nuisance design; no inference from repetitions alone.

**21C (experiment design).** Calibrate matched noise using sham record operations, randomized order, phase reference, temperature and leakage measurements. For $k$ independent Bernoulli arms each $n$ trials, Hoeffding plus union bound gives simultaneous radii $\epsilon=\sqrt{\log(2k/\alpha)/(2n)}$. Map confidence intervals through positive visibility and log; if lower visibility crosses zero, report unbounded log uncertainty. This is conditional on independence and validated error model. Example: $D=0.12$, nuisance $[-0.02,0.03]$, uncertainty $0.01$, $A=1$ implies $\lambda\in[0.08,0.15]$; synthetic, not measured. Pre-register exposure, nuisance envelope, alpha, sample stopping, and treatment of discarded runs.

**H21.** Find a physical exposure and independent nuisance bound that excludes $\lambda=0$ reproducibly. Counterexample: an ordinary controlled phase flip channel predicts exactly the same $V_R/V_C$ as proposed damping. Identification of extra loss is not identification of an ontology. Dependencies: SRCM-13/19, then 28/29/30.

**Lean evidence.** `nuisance_identified_interval`, `extra_loss_positive`, `uncalibrated_nonidentifiable`. Integer common-denominator exact interval arithmetic and distinct decompositions; real log/likelihood and calibration not compiled. Synthetic checks: 3,267.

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
