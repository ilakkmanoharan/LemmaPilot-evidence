# SRCM-12: Stationary quantum states and measurement uncertainty

Ilakkuvaselvi Manoharan — Independent Researcher; ORCID 0009-0008-8073-5416. 2026-12-27; version 1.0. CC BY 4.0 manuscript. AI-assisted research draft; not peer reviewed. The author's conceptual motivation and research questions were supplied by the author; ChatGPT assisted extensively with mathematical development, counterexamples, literature research, Lean coding, testing and drafting. No independent human review or laboratory measurements are represented.

## Abstract
A standalone supporting module of SRCM-II. The argument below states its mathematical reduction and unresolved empirical or ontological limitation. It is part of the same coordinated program, not a separate claim of independent novelty.

## Model, theorem and open objective
**Question.** Is motion necessary for quantum probability? No, in standard quantum mechanics.

**Definitions.** Consider an abstract spin qubit (no position or velocity is used). Let \(H=\operatorname{diag}(E_0,E_1)\) with real energies and \(\rho=|0\rangle\langle0|\). Stationary means \(\rho(t)=\rho\) under the Hamiltonian evolution, not that all particles have zero kinetic energy. The other observable X has projectors \(P_\pm=(I\pm X)/2\).

**Theorem (12A–B).** Since H and rho commute, \(e^{-iHt/\hbar}\rho e^{iHt/\hbar}=\rho\) for all t: diagonal evolution changes the state vector only by a global phase. Born probabilities \(\operatorname{Tr}(P_+\rho)=\operatorname{Tr}(P_-\rho)=1/2\) are independent of t. The operator measurement is not jointly sharp with Z, even though the state is stationary. Thus stationary density evolution and nontrivial measurement probability coexist. Lean checks the diagonal commutator for every integer energy pair and the exact trace numerator of P+ for rho; the analytic extension to arbitrary real energies uses the same diagonal identity.

**Counterexample (12C).** A classical stopped coin can be unknown to someone who has not read its record, so probability as epistemic uncertainty does not require physical motion either. Conversely, a moving object can have a well-defined recorded position at a fixed time. Photon detection records an event, not a massive particle literally coming to rest. The distinction is between information conditioned on a record and the physical state. H12 (revised): probability changes with measurement context and accessible information, not motion as such. The original universal motion premise is rejected; the record-centered hypothesis survives as a different, testable proposition.

**Formal evidence.** In SRCMAdvanced.lean:

- `stationary_commutator_zero`
- `stationary_X_uncertain`

 This module has 121 exact synthetic checks. See packet audit; no physical observation.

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
