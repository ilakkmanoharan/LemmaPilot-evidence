# SRCM-30: Conditional exclusion theorem and ontology non-identification

Research ID SRCM-30-2026-12-27; companion to SRCM-III.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

Research preprint, CC BY 4.0 intended where eligible. Original motivation and research questions supplied by the author; ChatGPT assisted extensively with mathematical development, formal proof programming, experiments (synthetic computations), reference finding and manuscript preparation. No independent human review or physical experiment is asserted. The named author must review and approve before personal attestations. This is not peer reviewed.

## Abstract

This module develops the specific question, assumptions, reductions, proofs, counterexamples and open hypothesis below. It is a restricted mathematical contribution to the SRCM research program, not a physical or ontological proof.

## SRCM-30 — Conditional exclusion theorem and ontology non-identification

**Question 30.** What precise evidence would exclude a specified many-branch model class, and why is that weaker than proving no multiverse?

**Definitions.** Fix a protocol and statistic $T$ taking real values, a family $M$ of fully specified models, and a predicate admissible $A(m)$ including nuisance bounds and calibration conditions. Let $\theta(m)=\mathbb E_m T$. Let measurement/analysis produce confidence region $C=[L,U]$ for the true statistic, with known coverage $1-\alpha$ conditional on the specified sampling and calibration model.

**30A (conditional exclusion).** Suppose all admissible $m$ in class $M_*$ have $\theta(m)\ge b$ and $U<b$. If the true model were in $M_*$ and the interval covered its expectation, we would have $b\le\theta(m)\le U<b$, contradiction. Thus conditional on coverage the class is excluded; under repeated sampling at most $\alpha$ false exclusions for the specified procedure provided calibration/coverage assumptions hold uniformly. This does not show any alternative is correct. The exact Lean theorem uses a common rational denominator, $\text{lo}>\text{hi}$, and quantified model-bound premise, not empirical coverage.

**30B (non-identifiability theorem).** For any observational map $f:H\to R$ and any $h\in H$, extend domain to $H\times\{0,1\}$ with $f'(h,b)=f(h)$. Two labels give identical observations. For any probability law on H, assigning independent fair labels preserves every probability of observable events by summing the two weights. This artificial extension is a logical counterexample to inferring cardinality of an unspecified hidden state space from observations; it is not a physically formulated Everett model. Record separation and existence give uniqueness only relative to a specified candidate set and assumptions. Ontological exclusion requires a physical/model-class bridge theorem, not a declaration that a single record is seen.

**30C (principled conclusion).** Reversible copies and stationary quantum uncertainty invalidate the original motion-only and first-read-implies-irreversibility premises. A specified irreversible dynamics can be bounded or rejected by controlled data, and distinguishable models can be compared. Empirically equivalent interpretations, or causally inaccessible cosmological universes, are not ruled out by this argument. A global multiverse exclusion is not demonstrated.

**H30.** Construct an actual measurement law and prove a uniform, physically justified prediction gap between it and a clearly defined class, obtain independent real data, and prove why that gap excludes what the class claims. Do not assume the conclusion as the unique-realized-history axiom. Dependencies 21–29; H22/H23/H24/H25/H29 are open prerequisites.

**Lean evidence.** `class_exclusion`, `label_copy_indistinguishable`. Quantified abstract model exclusion and explicit noninjective label extension; no ontology, quantum dynamics or cosmological theorem verified. Synthetic checks: 450.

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
