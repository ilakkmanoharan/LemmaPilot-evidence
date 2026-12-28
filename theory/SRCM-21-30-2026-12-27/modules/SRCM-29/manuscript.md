# SRCM-29: Statistical model discrimination and observational equivalence

Research ID SRCM-29-2026-12-27; companion to SRCM-III.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

Research preprint, CC BY 4.0 intended where eligible. Original motivation and research questions supplied by the author; ChatGPT assisted extensively with mathematical development, formal proof programming, experiments (synthetic computations), reference finding and manuscript preparation. No independent human review or physical experiment is asserted. The named author must review and approve before personal attestations. This is not peer reviewed.

## Abstract

This module develops the specific question, assumptions, reductions, proofs, counterexamples and open hypothesis below. It is a restricted mathematical contribution to the SRCM research program, not a physical or ontological proof.

## SRCM-29 — Statistical model discrimination and observational equivalence

**Question 29.** Which models can one distinguish with record observables?

**Definitions.** A protocol yields data $x$ in finite outcomes $X$, with distributions $P,Q$ under two simple models. Equal prior decision rule $d(x)\in[0,1]$ is probability of choosing P. Define total variation $\mathrm{TV}(P,Q)=\tfrac12\sum_x|P(x)-Q(x)|$.

**29A (optimal test).** Success $s(d)=\tfrac12[\sum_x P(x)d(x)+\sum_x Q(x)(1-d(x))]=\tfrac12[1+\sum_x (P(x)-Q(x))d(x)]$. Each summand is maximized by $d=1$ when the difference is positive, zero when negative. Since signed differences sum to zero, the maximum is $\tfrac12(1+\mathrm{TV})$. This is the finite equal-prior likelihood-ratio test (known). For Bernoulli parameters $p,q$, TV is $|p-q|$; choosing the favorable outcome gives exact numerator difference $p-q$ (orientation $p\ge q$). If distributions coincide, every test succeeds with chance $1/2$. For repeated independent trials use product distributions; if one-trial laws coincide their products also coincide.

**29B (composite models).** Let $\mathcal P,\mathcal Q$ be the sets of distributions allowed by fixed nuisance envelopes. A shared distribution makes uniform discrimination impossible because the same observed law occurs under both. Even disjoint sets with zero infimum separation may preclude a uniform finite-sample error bound. Sufficient *observable* criterion: some fixed statistic's expectations have disjoint intervals with a positive gap and a concentration bound uniformly valid on the two classes. Estimate simultaneously and reject only where calibrated intervals exclude the class prediction (SRCM-21/28). Do not infer corresponding ontology from a successful likelihood test.

**29C (protocol registration).** Specify candidate collapse model and unitary noise controls before collecting data, include alternative noise-only models and holdout checks, report log likelihood or interval-based rejection and uncertainty. Do not present a synthetic power result as real data. Interpretations with identical observable laws cannot be discriminated by such data.

**H29.** Prove a nonzero uniform prediction gap for physically specified, independently calibrated competing classes and implement the matched experiment. Dependencies 21,27,28,29A to 30.

**Lean evidence.** `binary_test_advantage`, `randomized_effect_bound`, `observational_equivalence`, `robust_separation`. Exact signed-numerator binary/equal-prior arithmetic and interval separation, not general TV theorem in Lean. Synthetic checks: 5,841.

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
