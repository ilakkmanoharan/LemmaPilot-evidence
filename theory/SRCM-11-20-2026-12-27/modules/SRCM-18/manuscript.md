# SRCM-18: Observable equivalence of branched and single-outcome models

Ilakkuvaselvi Manoharan — Independent Researcher; ORCID 0009-0008-8073-5416. 2026-12-27; version 1.0. CC BY 4.0 manuscript. AI-assisted research draft; not peer reviewed. The author's conceptual motivation and research questions were supplied by the author; ChatGPT assisted extensively with mathematical development, counterexamples, literature research, Lean coding, testing and drafting. No independent human review or laboratory measurements are represented.

## Abstract
A standalone supporting module of SRCM-II. The argument below states its mathematical reduction and unresolved empirical or ontological limitation. It is part of the same coordinated program, not a separate claim of independent novelty.

## Model, theorem and open objective
**Question.** Which observations can distinguish branch multiplicity from a one-outcome stochastic description?

**Definitions.** Let a finite observable sample set O carry probability p(o). Introduce an unobservable label b in a finite set and any conditional probabilities q(b|o). Define joint distribution \(p'(o,b)=p(o)q(b|o)\). Compare p and p' after projection onto O.

**Theorem (18A).** For every event E contained in O, \(\sum_{o\in E,b}p'(o,b)=\sum_{o\in E}p(o)\), by normalization of q. Thus no test that reads only o can distinguish these observational laws, even if one includes latent labels. The Lean lemma splits a nonnegative integer event mass a+b into two latent labels while preserving event mass, and verifies the elementary consequence of equality of observable laws. Iterating the split gives arbitrary finite refinements. Normalization to probabilities divides by common total mass when positive.

**Counterexample and restriction (18B).** Branch-local certainty is not global uniqueness: two distinct hidden labels can share every accessible record. This simple probability construction does not reconstruct Everettian quantum dynamics; it only proves an observational non-identifiability principle. Everett's relative-state model uses a universal state and unitary dynamics, so a physically meaningful comparison requires full operational predictions, including coherent reversal when feasible. H18: specify an SRCM dynamics and a target alternative whose *observable* distribution differs. If their full accessible distributions agree, no decision rule based on those observations can discriminate them, regardless of ontological preference. No result here shows Many-Worlds true or false.

**Formal evidence.** In SRCMAdvanced.lean:

- `latent_split_mass`
- `identical_observable_test`

 This module has 200 exact synthetic checks. See packet audit; no physical observation.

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
