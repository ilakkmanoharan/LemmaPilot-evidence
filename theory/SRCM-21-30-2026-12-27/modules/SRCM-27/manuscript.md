# SRCM-27: Nested-observer reversal and contextuality

Research ID SRCM-27-2026-12-27; companion to SRCM-III.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

Research preprint, CC BY 4.0 intended where eligible. Original motivation and research questions supplied by the author; ChatGPT assisted extensively with mathematical development, formal proof programming, experiments (synthetic computations), reference finding and manuscript preparation. No independent human review or physical experiment is asserted. The named author must review and approve before personal attestations. This is not peer reviewed.

## Abstract

This module develops the specific question, assumptions, reductions, proofs, counterexamples and open hypothesis below. It is a restricted mathematical contribution to the SRCM research program, not a physical or ontological proof.

## SRCM-27 — Nested-observer reversal and contextuality

**Question 27.** Does writing an observer record necessarily forbid coherent evolution?

**Definition.** Three qubits S,F,W, initially $|+00\rangle$. Let $U$ be CNOT S->F, $V$ CNOT F->W. Both are reversible permutations. After $VU$ state is $(|000\rangle+|111\rangle)/\sqrt{2}$. Interpret F,W as quantum memory bits, not conscious humans.

**27A (nested reversal).** Undo $V$ then $U$; because involutions, $UVVU=I$. Measure X on S: coherent branch gives deterministic +. If state was irreversibly dephased between the two branches, the same inverse yields equal mixture of $|000\rangle,|100\rangle$ and + probability $1/2$. If residual coherence $c$ remains (phase aligned), the probability is $(1+c)/2$. If only $U$ is reversed, state $(|000\rangle+|101\rangle)/\sqrt2$ leaves W correlated; tracing W yields equal mixture on S, + probability $1/2$, even with globally unitary evolution. Leakage must be independently understood to distinguish irreversible collapse.

**27B (joint-value constraint).** For a deterministic joint assignment $a_0,a_1,b_0,b_1\in\{-1,1\}$, CHSH combination $S=a_0(b_0+b_1)+a_1(b_0-b_1)$ equals $\pm2$: one parenthesis is zero, the other is $\pm2$. Averaging over a single setting-independent probability distribution gives $|\mathbb E S|\le2$. This is a standard local hidden-variable bound, not a new local-friendliness inequality. Quantum correlations can attain $2\sqrt2$ with appropriate entangled state and bases, so arbitrary observer-independent counterfactual values plus these joint-distribution constraints cannot all hold. It does not rule out all single-world theories. Frauchiger–Renner and Bong et al. analyze different nested-observer assumptions; no stronger result is claimed.

**27C (experimental design).** Run coherent inverse with and without spectator, intentionally skip inverse of W as positive control, estimate leakage plus phase error, preregister a margin. Candidate irreversible model predict $c\le c_*<1$ for a defined exposure. SRCM-21 specifies when loss is distinguishable. Observer-independent observations must not be conflated with a local deterministic hidden assignment.

**H27.** Derive record-sensitive dynamics predicting a distinguishable, controlled nested inverse failure while respecting appropriate causal/no-signaling constraints. Dependencies 21/22/26.

**Lean evidence.** `local_chsh`, `nested_reverse`, `residual_witness_leak`, `coherent_mixture_gap`. All 16 binary CHSH assignments, all 8 finite circuit basis inputs and exact interference numerator; no complex Hilbert-space kernel proof or lab measurement. Synthetic checks: 25.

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
