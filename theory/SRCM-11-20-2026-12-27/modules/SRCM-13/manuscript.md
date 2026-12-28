# SRCM-13: Reversible recording versus irreversible selection

Ilakkuvaselvi Manoharan — Independent Researcher; ORCID 0009-0008-8073-5416. 2026-12-27; version 1.0. CC BY 4.0 manuscript. AI-assisted research draft; not peer reviewed. The author's conceptual motivation and research questions were supplied by the author; ChatGPT assisted extensively with mathematical development, counterexamples, literature research, Lean coding, testing and drafting. No independent human review or laboratory measurements are represented.

## Abstract
A standalone supporting module of SRCM-II. The argument below states its mathematical reduction and unresolved empirical or ontological limitation. It is part of the same coordinated program, not a separate claim of independent novelty.

## Model, theorem and open objective
**Question.** Can a perfect record be created while retaining quantum coherence?

**Model.** Prepare system S and apparatus A in \(|+\rangle|0\rangle\); ideal controlled-NOT U maps this state to \((|00\rangle+|11\rangle)/\sqrt2\). On computational basis states U maps \((x,y)\mapsto(x,y\oplus x)\). The apparatus is perfectly correlated with S in the Z basis. An observer who reads only Z obtains the same joint outcomes as in the classical mixture \(\rho_m=(|00\rangle\langle00|+|11\rangle\langle11|)/2\).

**Theorem (13A–B).** U is its own inverse: XOR by x twice restores y. As a permutation of basis coordinates U preserves norm and is unitary. Undo U and measure X on S. For the coherent joint state, the outcome + has probability one. For the mixture, undo U gives equal weights to |00> and |10>; either gives 1/2 under X. The probability difference is 1/2, despite identical initial Z readout statistics. In the exact-integer Lean representation, amplitude tuples have a common normalization \(1/\sqrt{N}\); the X+ numerator is \((a+c)^2+(b+d)^2\) over \(2N\). Verified involution, norm identity, and the two explicit numerator comparisons recover these ideal predictions.

**Reduction (13C).** A partially dephased state has coherences \(c/2\) and after undo yields P(+)=(1+c)/2. Thus a calibrated reversal experiment directly estimates residual coherence, but does not distinguish two models with the same c. It falsifies specified irreversible dynamics if c remains above the model bound. H13: identify a controllable condition that changes recovered coherence after ordinary noise is held fixed. A record read by a human is not necessary in the model. Real apparatus, phase noise and record leakage are open; no quantum lab data were acquired.

**Formal evidence.** In SRCMAdvanced.lean:

- `cnot_involution`
- `cnot_preserves_norm`
- `coherent_recovery`
- `collapsed_recovery`

 This module has 2,401 exact synthetic checks. See packet audit; no physical observation.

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
