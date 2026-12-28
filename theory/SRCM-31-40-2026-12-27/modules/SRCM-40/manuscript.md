# SRCM-40: Integrated Falsifiable Single-Reality Research Framework

Research identifier: SRCM-40-2026-12-27-v1.0.

Ilakkuvaselvi Manoharan | Independent researcher | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

**Preprint status and attribution.** The author supplied the original record-centered single-reality concept and research objectives. ChatGPT assisted extensively with mathematical and statistical development, Lean implementation, literature search, independent computational analysis of published third-party measurements, synthetic design calculations, and manuscript drafting. No independent author review, laboratory experiment performed by the author, peer review, physical proof of one universe, or full formal verification of quantum field dynamics is asserted. Proposed manuscript license CC BY 4.0 where eligible; third-party materials retain their own licenses and attribution. The author must review before personal publication attestations.

## Abstract

We integrate an explicitly falsifiable phenomenological record-sensitive parameterization with conditional exclusion logic. Existing operational equivalence prevents universal ontological exclusion.

## Investigation

### 40.1 Candidate postulates and scope

P1: a physically specified instrument assigns probabilities to alternative records. P2: an actual outcome is selected with the instrument's Born weight; unique reality is a hypothesis, not deduced from a record's existence. P3: an additional off-diagonal damping factor $e^{-\lambda A}$ is proposed for a precisely defined record exposure $A\ge0$ with $\lambda\ge0$. P4: covariant transformations and commuting selective operations for spacelike regions are required (SRCM-33); P5: a declared total energy budget is required (SRCM-34). P2–P5 are not all derived from one dynamical law. At $\lambda=0$, no extra record-sensitive damping occurs. Ordinary quantum measurement produces definite observed outcomes operationally without empirically deciding whether unobserved branches exist.

### 40.2 Conditional exclusion theorem

Define $\mathcal M$ to be a declared family of physical models and $C(m)$ the set of probability laws or confidence-compatible predictions for accessible experiments. If an observed confidence region $\mathcal O$ is disjoint from each $C(m)$ for $m\in\mathcal M_{alt}$, then every specified $m$ in that family is excluded under the validity/coverage assumptions. Proof: membership of the actual data law in both sets contradicts disjointness; confidence-set reasoning provides a probabilistic exclusion conditional on the construction and assumptions. To infer membership in a single-reality family $\mathcal M_S$ one must additionally assume the universe is described by some model in $\mathcal M_S\cup\mathcal M_{alt}$ and that the two scoped alternatives exhaust the candidates. Those assumptions are not established by the experiment.

**40B (countermodel).** If an alternative has an identical empirical law to a single-record model on all accessible experiments, then any statistical test has the same rejection probabilities; a universal no-alternative theorem fails. Excluding objective-collapse rate settings cannot exclude every interpretation, multiverse or cosmological scenario. Likewise the proposed SRCM correction at zero rate is operationally compatible with conventional dynamics and cannot discriminate ontology.

### 40.3 Falsification and decision protocol

A successful positive result requires a preregistered independently calibrated excess visibility loss, replication and a quantitative held-out contrast where the physical models' allowed response regions are disjoint (31/32/35/38). A null result constrains declared rate ranges under positive exposure and bounded uncertainty (39). A positive result may favor new dynamics but is not alone evidence for the ontological postulate. A viable model must also realize the covariant instrument, energy budget and observer consistency requirements (33/34/37). The legacy data (36) establish an empirical baseline and show why calibrated record-specific arms are indispensable. Next decisive work: construct and calibrate independent randomized arms with known channel response, record actual data, and test preregistered distinguishing predictions. No empirical or formal proof of multiverse impossibility is supplied.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`:

- `excludes_family`
- `no_inference_from_compatible_alternative`
- `decision_partition`

These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31–39, SRCM-I–III.

**Open hypothesis SRCM-40.** H40: construct a complete falsifiable dynamical record-selection law satisfying P1–P5 and demonstrating model-family separation on actual calibrated data. An unconditional multiverse exclusion remains unjustified.

## References

- Manoharan, I. (2026). Single-Reality Commit Model III: Calibrated Tests, Covariant Record Dynamics and Conditional Model Exclusion. SRCM-21–30, SciLayer preprint. https://sci-layer.vercel.app/articles/single-reality-commit-model-iii

- Bassi, A., Lochan, K., Satin, S., Singh, T. P., & Ulbricht, H. (2013). Models of wave-function collapse, underlying theories, and experimental tests. Rev. Mod. Phys. 85, 471. https://doi.org/10.1103/RevModPhys.85.471

- Tumulka, R. (2006). A relativistic version of the Ghirardi-Rimini-Weber model. J. Stat. Phys. 125, 821–840. https://doi.org/10.1007/s10955-006-9227-3

- Fewster, C. J., & Verch, R. (2020). Quantum fields and local measurements. Commun. Math. Phys. 378, 851–889. https://doi.org/10.1007/s00220-020-03800-6

- Bong, K.-W. et al. (2020). A strong no-go theorem on the Wigner's friend paradox. Nat. Phys. 16, 1199–1205. https://doi.org/10.1038/s41567-020-0990-x

- Pedalino, S., Ramírez Galindo, B. E., Ferstl, R., Hornberger, K., Arndt, M., & Gerlich, S. (2025). Probing quantum mechanics with nanoparticle matter-wave interferometry — Dataset and code. Zenodo. https://doi.org/10.5281/zenodo.17502163. Related Nature 649, 866–870 (2026), https://doi.org/10.1038/s41586-025-09917-9. Source data CC BY 4.0.
