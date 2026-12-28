# SRCM-17: Separating records and global history uniqueness

Ilakkuvaselvi Manoharan — Independent Researcher; ORCID 0009-0008-8073-5416. 2026-12-27; version 1.0. CC BY 4.0 manuscript. AI-assisted research draft; not peer reviewed. The author's conceptual motivation and research questions were supplied by the author; ChatGPT assisted extensively with mathematical development, counterexamples, literature research, Lean coding, testing and drafting. No independent human review or laboratory measurements are represented.

## Abstract
A standalone supporting module of SRCM-II. The argument below states its mathematical reduction and unresolved empirical or ontological limitation. It is part of the same coordinated program, not a separate claim of independent novelty.

## Model, theorem and open objective
**Question.** Under what exact premises do definite records imply a unique compatible history?

**Definitions.** Let H be a space of candidate complete histories, and \(r_n:H\to R_n\) be all specified observations. A target record family t has compatible set \(C_t=\{h: r_n(h)=t_n\ \forall n\}\). Separation means any two distinct histories are distinguished by at least one r_n.

**Theorem (17A).** Under separation, any two h,g in C_t have identical records, so h=g by the contrapositive of separation. If C_t is nonempty it therefore has exactly one member. Lean verifies the pairwise uniqueness with common record codomain, for all indices and arbitrary types. The analytic statement for heterogeneous R_n follows by using the dependent product. This is an identification theorem, not an existence or ontological axiom.

**Counterexample (17B).** Set H={0,1}^2 and r_n(x,y)=x for every n. Both (1,0) and (1,1) match t_n=1 and differ. Perfect records can fail to separate hidden alternatives. Also, each finite initial record segment may be compatible while the infinite set is empty: take H=positive integers, r_n(h)=1 if h>n, target all ones. Every finite prefix has a history, but no integer exceeds every n. Compactness or a consistent projective extension is necessary to secure existence; the finite example does not supply it.

**H17 (open).** Identify physical histories and a sufficiently rich covariant record algebra, prove separation and existence of a global compatible history, and separately justify why every physically realized history must match the same target. The last premise is not a consequence of local conditional certainty and is central to any single-reality ontology.

**Formal evidence.** In SRCMAdvanced.lean:

- `separating_records_unique`
- `hidden_extension_nonunique`

 This module has 16 exact synthetic checks. See packet audit; no physical observation.

## Reproducibility and verification scope
Pinned toolchain: Lean 4.19.0 (Std); execute `lean lean/SRCMAdvanced.lean` from the research packet. Each named declaration has a corresponding `#print axioms` in the checked source. Standard Lean axioms propext, Quot.sound and Classical.choice only; no added postulates, sorry or admit. Run `python experiments/check_models.py` and `python tests/test_models.py`. All finite tests are exact synthetic checks, not physical data. The complete project has 28 checked declarations and 18,026 exact test cases. Analytical continuous/operator-statistical results are written proofs or cited standard results; no claim of end-to-end continuum formalization.

## References
1. Ilakkuvaselvi Manoharan, *From Quantum Potentiality to Single Reality*, v1.0, Zenodo (2026), <https://doi.org/10.5281/zenodo.25704142> (parent program).
2. W. H. Zurek, *Decoherence, einselection, and the quantum origins of the classical*, Rev. Mod. Phys. 75, 715 (2003), <https://doi.org/10.1103/RevModPhys.75.715>.
3. B.-G. Englert, *Fringe Visibility and Which-Way Information: An Inequality*, Phys. Rev. Lett. 77, 2154 (1996), <https://doi.org/10.1103/PhysRevLett.77.2154>.
4. A. Bassi et al., *Models of wave-function collapse, underlying theories, and experimental tests*, Rev. Mod. Phys. 85, 471 (2013), <https://doi.org/10.1103/RevModPhys.85.471>.
5. H. Everett III, *Relative State Formulation of Quantum Mechanics*, Rev. Mod. Phys. 29, 454 (1957), <https://doi.org/10.1103/RevModPhys.29.454>.
6. C. J. Fewster and R. Verch, *Quantum fields and local measurements*, <https://arxiv.org/abs/1810.06512>.
7. W. H. Zurek, *Quantum Darwinism*, <https://arxiv.org/abs/0903.5082>.
8. W. Hoeffding, *Probability inequalities for sums of bounded random variables*, JASA 58, 13–30 (1963), <https://doi.org/10.1080/01621459.1963.10500830>.
