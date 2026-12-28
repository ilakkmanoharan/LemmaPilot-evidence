# SRCM-26: Observer-independent record consistency and gluing

Research ID SRCM-26-2026-12-27; companion to SRCM-III.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

Research preprint, CC BY 4.0 intended where eligible. Original motivation and research questions supplied by the author; ChatGPT assisted extensively with mathematical development, formal proof programming, experiments (synthetic computations), reference finding and manuscript preparation. No independent human review or physical experiment is asserted. The named author must review and approve before personal attestations. This is not peer reviewed.

## Abstract

This module develops the specific question, assumptions, reductions, proofs, counterexamples and open hypothesis below. It is a restricted mathematical contribution to the SRCM research program, not a physical or ontological proof.

## SRCM-26 — Observer-independent record consistency and gluing

**Question 26.** When can locally registered observations define a consistent global record?

**Definitions.** Let $I$ be a set of record keys and $V$ possible values. A partial record $r:I\to V\cup\{\bot\}$ is undefined at $\bot$. Two records agree on overlaps if wherever both have values they are equal. No metaphysical reality condition is hidden in the key set.

**26A (binary gluing).** For compatible $r,s$, define $g(i)=r(i)$ if defined, otherwise $s(i)$. For any defined value in $r$, $g$ extends it by definition. For any defined value in $s$, either $r$ is undefined or compatibility gives the same value. The construction extends both; if each key is covered, any two extensions agree pointwise and hence are equal. If a key is not covered, extensions may differ there. For any finite compatible family, induction glues records; for arbitrary family choose the unique value on the covered union. For contexts with functional constraints across keys (e.g. quantum correlations), pairwise agreement of partial functions does not establish a probability distribution over assignments obeying every context.

**26B (uncovered and inconsistent counterexamples).** With keys {a,b} and record a=0, value b may be 0 or 1; records do not identify the full history. If two contexts report opposite values at the same key, no total extension agrees with both. Compatibility itself is an empirical or model-dependent assumption. Do not identify incompatible quantum measurement contexts by the same key without operational justification.

**26C (comparison protocol).** For each region, publish context, timestamp order, basis, observer reference, and witness identity; when records are compared, track errors and avoid assuming perfect readout. In Wigner-friend scenarios later reversible operations can erase prior records; gluing requires persistent common keys and compatible assumptions.

**H26.** Establish consistent global histories for a physically defined compatible record family without assuming noncontextual simultaneous values for incompatible measurements; characterize the minimal conditions for no contradiction. Dependencies 22, 24, 26A to 27.

**Lean evidence.** `glue_left`, `glue_right`, `glue_unique_on_cover`. Actual abstract option-valued record functions and functional extensionality; no global quantum sheaf/noncontextuality theorem asserted. Synthetic checks: 7.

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
