# SRCM-23: Lorentz-invariant stochastic commit-event reduction

Research ID SRCM-23-2026-12-27; companion to SRCM-III.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

Research preprint, CC BY 4.0 intended where eligible. Original motivation and research questions supplied by the author; ChatGPT assisted extensively with mathematical development, formal proof programming, experiments (synthetic computations), reference finding and manuscript preparation. No independent human review or physical experiment is asserted. The named author must review and approve before personal attestations. This is not peer reviewed.

## Abstract

This module develops the specific question, assumptions, reductions, proofs, counterexamples and open hypothesis below. It is a restricted mathematical contribution to the SRCM research program, not a physical or ontological proof.

## SRCM-23 — Lorentz-invariant stochastic commit-event reduction

**Question 23.** What minimal invariant event law can serve as a candidate trigger without introducing a preferred frame?

**Definition.** On Minkowski spacetime in units $c=1$, let $\mu(R)=\int_R d^4x$ for bounded measurable regions. A homogeneous Poisson random measure of scalar intensity $\kappa\ge0$ (inverse four-volume) assigns count $N(R)$ with $\Pr(N(R)=k)=e^{-\kappa\mu(R)}(\kappa\mu(R))^k/k!$, independent across disjoint regions. This is a *trigger process*, not a dynamical state-collapse law.

**23A (invariant finite-dimensional law).** A proper Lorentz map has determinant $+1$ (absolute determinant one also for improper maps). Translation and such linear changes preserve volume. For any finite list of regions, partition their union into the disjoint atoms of the membership pattern. The joint counts are sums of independent Poisson counts for these atoms; their laws depend only on atom volumes, which are invariant. This proves covariance in law, not invariance of each random realization. For disjoint $R,S$, the no-event probability multiplies: $e^{-\kappa(\mu(R)+\mu(S))}=e^{-\kappa\mu(R)}e^{-\kappa\mu(S)}$. Locally finite intensity is required; do not sample uniformly on all infinite Minkowski space.

**23B (marking).** A marked process would need outcome probabilities $p(o|R,\rho,\text{past})$ normalized for each event and covariance of that kernel. Merely choosing an outcome with a scalar probability does not imply causal consistency or Born-rule compliance. Even independent trigger times can give noncommuting update maps. Combine 22B with a consistent joint state/outcome law and prove its existence as a projective family before claiming a stochastic measurement theory. On curved spacetime use invariant metric volume, and demand naturality between admissible embeddings; this is not a claim of global Lorentz symmetry there.

**23C (counterexample).** A trigger intensity defined by coordinate time in an arbitrary inertial frame is generally not invariant. A scalar Poisson process without marks leaves all quantum predictions unchanged. Tumulka's flash model is a prior concrete relativistic proposal under restricted dynamics, not equivalent to this candidate.

**H23.** Establish covariant instrument-valued marked point processes on interacting fields, normalized consistent predictions, local no-signaling and energy budget. Construct the actual distribution; this paper supplies a finite-measure symmetry reduction only. Dependencies: 22, 24, 25.

**Lean evidence.** `finite_mass_permutation`, `split_probability_mass`, `two_cell_independent_zero`. Generic finite mass permutation, redistribution and product identity, not a Lean proof of Lorentz invariance or Poisson process existence. Synthetic checks: 1,134.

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
