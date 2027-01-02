# SRCM-24: Conditional Born-rule derivation by refinement

Research ID SRCM-24-2026-12-27; companion to SRCM-III.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

Research preprint, CC BY 4.0 intended where eligible. Original motivation and research questions supplied by the author; ChatGPT assisted extensively with mathematical development, formal proof programming, experiments (synthetic computations), reference finding and manuscript preparation. No independent human review or physical experiment is asserted. The named author must review and approve before personal attestations. This is not peer reviewed.

## Abstract

This module develops the specific question, assumptions, reductions, proofs, counterexamples and open hypothesis below. It is a restricted mathematical contribution to the SRCM research program, not a physical or ontological proof.

## SRCM-24 — Conditional Born-rule derivation by refinement

**Question 24.** Does choosing one record force the Born weights? Not by itself.

**Definitions.** A finite pure state has squared moduli $w_i=|a_i|^2\ge0$, $\sum_iw_i=1$. Postulate (P1) normalization and probability additivity for mutually exclusive records; (P2) equal probability for permutation-symmetric equally weighted orthogonal record alternatives; (P3) refinement invariance: splitting a branch into ancillary subbranches of equal squared weight leaves its coarse probability equal to their sum; (P4) availability of such refinements (controlled ancilla unitaries preserving norms); (P5) continuous probabilities in the normalized state; (P6) null branches have zero probability. These are substantive invariance assumptions, not consequences of a unique record.

**24A (rational theorem).** For $w_i=m_i/M$, nonnegative integers summing to $M>0$, use an ancilla to refine branch $i$ into $m_i$ orthogonal subbranches of weight $1/M$ (omit zeros; zero weight cannot contribute under a null branch axiom). The resulting $M$ alternatives are equiprobable by P2, each $1/M$ by P1. Coarse graining using P3 yields $p_i=m_i/M=w_i$. Multiplying all $m_i,M$ by a positive integer does not change ratio. Example amplitudes $3/5,4/5$ give $9/25$ and $16/25$. No claim of equal probability of unequal amplitude branches.

**24B (irrational extension).** Approximate probability weights by rational simplex points $w^{(j)}$ converging to $w$. Choose amplitudes $\sqrt{w_i^{(j)}}e^{i\theta_i}$ with fixed phases (arbitrary where zero); they converge in finite-dimensional norm. P5 gives $p_i(w)=\lim_j w_i^{(j)}=w_i$. This is a mathematically conditional derivation, not an independent derivation of P2/P3/P5. Gleason's theorem supplies a more general related representation theorem given additive noncontextual measures on Hilbert-space projections (dimension at least three); it is not proved here.

**24C (counterexample).** Rule $p_i=w_i^2/\sum_j w_j^2$ gives normalized single-outcome distributions but violates refinement invariance, e.g. splitting weight $1/2$ into two $1/4$ pieces changes the coarse weight from $1/2$ to $1/3$ for two originally equal branches. Thus single-outcome selection alone does not fix the rule.

**H24.** Derive P2–P5 from independently justified physical record instruments, extend to mixed states and general POVMs without circularity. Dependencies 23 marks, 24A then 24B.

**Lean evidence.** `coarse_grain`, `equiprobable_count`, `equal_weight_normalization`, `rational_amplitude_example`. Exact discrete counting/normalization (common weight numerator, total denominator n); real density and refinement physics remain analytic assumptions. Synthetic checks: 3,276.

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
