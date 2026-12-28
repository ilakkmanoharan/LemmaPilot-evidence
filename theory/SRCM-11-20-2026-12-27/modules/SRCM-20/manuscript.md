# SRCM-20: Conditional exclusion and limits of global ontology inference

Ilakkuvaselvi Manoharan — Independent Researcher; ORCID 0009-0008-8073-5416. 2026-12-27; version 1.0. CC BY 4.0 manuscript. AI-assisted research draft; not peer reviewed. The author's conceptual motivation and research questions were supplied by the author; ChatGPT assisted extensively with mathematical development, counterexamples, literature research, Lean coding, testing and drafting. No independent human review or laboratory measurements are represented.

## Abstract
A standalone supporting module of SRCM-II. The argument below states its mathematical reduction and unresolved empirical or ontological limitation. It is part of the same coordinated program, not a separate claim of independent novelty.

## Model, theorem and open objective
**Question.** What is the strongest valid exclusion theorem obtainable from the preceding reductions?

**Definitions.** For a specified model class M with admissibility A and scalar observable prediction f(m), suppose all admissible m imply \(f(m)\ge L\); a calibrated experiment yields \(f(m)\le U\) at stated coverage. Assume U<L.

**Theorem (20A).** No admissible m can satisfy both bounds, since transitivity would give L<=U. Lean proves this for arbitrary model type and integer scaled bounds. With a random confidence interval, this is a conditional exclusion at controlled error probability, not logical certainty about the underlying world. The exact proof does not extend to models not satisfying the lower bound.

**Reduction (20B).** A global single-reality conclusion needs (i) a fully specified physical dynamics, (ii) evidence that its distinct predictions succeed while incompatible dynamics fail, (iii) a non-circular link from the dynamics to ontology, (iv) existence of complete consistent records, and (v) separation and shared-record premises from 17. Module 18 constructs alternative latent labels producing equal observable predictions. Even if a proposed irreversible collapse model is falsified, neither that nor a successful fit proves that all multiverse hypotheses are false. Cosmological multiverses (e.g. causally disconnected regions) are distinct from quantum branches.

**Hypothesis H20 (open).** Derive independently testable, physically motivated premises that exclude every member of an explicitly specified alternative class, with causal consistency and quantitative constraints. Do not insert global uniqueness as an axiom merely to infer it. The general multiverse exclusion claim does not follow; this is a rigorous conditional model-class exclusion and a countermodel to unconstrained ontological inference. Next research: SRCM-21, identifiability of additional dephasing under independently bounded noise with a covariant record instrument.

**Formal evidence.** In SRCMAdvanced.lean:

- `bounded_class_exclusion`
- `ontology_not_identified`

 This module has 1,331 exact synthetic checks. See packet audit; no physical observation.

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
