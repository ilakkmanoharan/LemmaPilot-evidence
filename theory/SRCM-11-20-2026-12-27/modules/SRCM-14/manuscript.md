# SRCM-14: Record information, error and conditional entropy

Ilakkuvaselvi Manoharan — Independent Researcher; ORCID 0009-0008-8073-5416. 2026-12-27; version 1.0. CC BY 4.0 manuscript. AI-assisted research draft; not peer reviewed. The author's conceptual motivation and research questions were supplied by the author; ChatGPT assisted extensively with mathematical development, counterexamples, literature research, Lean coding, testing and drafting. No independent human review or laboratory measurements are represented.

## Abstract
A standalone supporting module of SRCM-II. The argument below states its mathematical reduction and unresolved empirical or ontological limitation. It is part of the same coordinated program, not a separate claim of independent novelty.

## Model, theorem and open objective
**Question.** Does information recording necessarily eliminate all uncertainty or lower global entropy?

**Definitions.** Let X,R be binary random variables predicting an outcome and record, with joint probabilities p_ij. Decode by Xhat=R. Then error q=p_01+p_10. Let H denote Shannon entropy in bits, \(h_2(q)=-q\log_2 q-(1-q)\log_2(1-q)\), with 0 log 0=0.

**Theorem (14A–B).** Total mass splits into correct and incorrect mass. A zero error implies both nonnegative off-diagonal cells vanish. With positive total mass, X=R almost surely. Let E be the error bit, X=R XOR E. By bijection conditional on R, \(H(X\mid R)=H(E\mid R)\le H(E)=h_2(q)\). The inequality follows from concavity of h2 (or nonnegativity of mutual information). Thus the information recovered satisfies \(I(X;R)\ge H(X)-h_2(q)\). This is the binary Fano bound; it is known, not a claim of novelty. Lean verifies the finite mass split and exact zero-error consequence, not logarithms or Jensen's inequality. A zero error is a record-level prediction; other observables may remain uncertain.

**Counterexample (14C).** A pure entangled two-qubit state has global von Neumann entropy zero but reduced subsystem entropy one bit. The branch-conditioned classical uncertainty of Z becomes zero without a global entropy decrease. An irreversible physical reset may export information to an environment, but mere copying need not. H14: quantify record-conditioned uncertainty, thermodynamic costs and independent residual coherence separately. Do not identify Shannon, von Neumann and thermodynamic entropies without a specified operational map.

**Formal evidence.** In SRCMAdvanced.lean:

- `correct_error_partition`
- `perfect_error_cells`
- `perfect_correct`

 This module has 625 exact synthetic checks. See packet audit; no physical observation.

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
