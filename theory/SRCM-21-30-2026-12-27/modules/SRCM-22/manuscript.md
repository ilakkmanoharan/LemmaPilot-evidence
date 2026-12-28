# SRCM-22: Covariant record instruments and foliation independence

Research ID SRCM-22-2026-12-27; companion to SRCM-III.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

Research preprint, CC BY 4.0 intended where eligible. Original motivation and research questions supplied by the author; ChatGPT assisted extensively with mathematical development, formal proof programming, experiments (synthetic computations), reference finding and manuscript preparation. No independent human review or physical experiment is asserted. The named author must review and approve before personal attestations. This is not peer reviewed.

## Abstract

This module develops the specific question, assumptions, reductions, proofs, counterexamples and open hypothesis below. It is a restricted mathematical contribution to the SRCM research program, not a physical or ontological proof.

## SRCM-22 — Covariant record instruments and foliation independence

**Question 22.** Can records be assigned to spacetime regions without choosing a privileged global clock?

**Definition.** On a globally hyperbolic spacetime, index instruments $\mathcal I_{R,o}$ by bounded regions $R$ and outcome $o$. They are completely positive trace-nonincreasing maps in a finite type-I approximation, whose sum is trace preserving. In AQFT use normal operations on the relevant algebra/state space rather than assume a global trace. For a covariance action $g$, impose $\alpha_g\mathcal I_{R,o}=\mathcal I_{gR,go}\alpha_g$; for spacelike separated regions impose commutation of the *selective* operations, not merely of averaged maps.

**22A (equivariance).** If two maps are equivariant, their composition is equivariant by applying the intertwining identity twice. **22B (finite causal order).** Given a finite poset of measurement regions, evaluate a linear extension as a composition of labeled selective maps. Any two linear extensions differ by a sequence of adjacent incomparable swaps: move the first element of the desired order left across earlier elements (none can be its predecessors), remove this element, and induct. Under pairwise commutation of maps for these swaps, replacement in an arbitrary prefix/suffix preserves the full composed operation. Therefore joint outcome weights (trace in the finite model) do not depend on linear extension. Postselection agrees wherever total weight is nonzero; zero-weight events have no normalized conditional state.

**22C (no signaling prerequisite).** For local Kraus operators $K_i\otimes I$ with $\sum_i K_i^\dagger K_i=I$, the marginal expectation of $I\otimes B$ after nonselective operation is unchanged by cyclicity of trace. Selective outcomes can steer conditioned remote states; the result only constrains unconditioned statistics. A counterexample to using arbitrary operations is shared-bit reset vs NOT, which fail to commute.

**H22.** Construct actual record-sensitive localized instruments satisfying covariance, causal factorization, composition, normalization and existence of a continuum limit. This finite theorem is conditional; it neither constructs AQFT instruments nor proves that relativistic collapse is feasible in general. Fewster–Verch provides precedent for local measurements without postulating ontic collapse; Tumulka provides a distinct restricted relativistic collapse approach. Dependencies: SRCM-15, 22A to 22B to H22 to 23.

**Lean evidence.** `equivariant_composition`, `run_append`, `adjacent_commute`, `schedule_independent`. General abstract maps, list composition, swap path induction. The finite-poset connectivity argument is analytical; continuum AQFT and Lorentz covariance are not kernel-checked. Synthetic checks: 48.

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
