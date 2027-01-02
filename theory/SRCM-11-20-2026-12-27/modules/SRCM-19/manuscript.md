# SRCM-19: Calibrated visibility and statistical model discrimination

Ilakkuvaselvi Manoharan — Independent Researcher; ORCID 0009-0008-8073-5416. 2026-12-27; version 1.0. CC BY 4.0 manuscript. AI-assisted research draft; not peer reviewed. The author's conceptual motivation and research questions were supplied by the author; ChatGPT assisted extensively with mathematical development, counterexamples, literature research, Lean coding, testing and drafting. No independent human review or laboratory measurements are represented.

## Abstract
A standalone supporting module of SRCM-II. The argument below states its mathematical reduction and unresolved empirical or ontological limitation. It is part of the same coordinated program, not a separate claim of independent novelty.

## Model, theorem and open objective
**Question.** How can residual phase damping be bounded independently of ordinary visibility?

**Design.** In each matched, randomized control and record-reversal arm, repeat N trials. Measure plus frequencies \(\hat p_0,\hat p_1\); define \(\hat c_i=2\hat p_i-1\). For independent trials within each arm, Hoeffding gives \(\Pr(|\hat p_i-p_i|>\epsilon_i)\le2e^{-2N_i\epsilon_i^2}\). Choose \(\epsilon_i=\sqrt{\log(4/\alpha)/(2N_i)}\). Union bound gives simultaneous coverage at least 1-alpha for both p_i. Thus radii for c_i are 2 epsilon_i; add separately justified systematic calibration bounds, not fitted from the result.

**Theorem (19A–B).** If \(c_i\in[L_i,U_i]\), then calibrated excess visibility loss \(\Delta=c_0-c_1\in[L_0-U_1,U_0-L_1]\), by interval subtraction. For positive \(L_0\), normalized loss \(d=1-c_1/c_0\) has an upper bound \(1-L_1/U_0\) if \(L_1\ge0\), and lower bound \(1-U_1/L_0\) if \(U_1\ge0\). Intersect with physical [0,1] only under the modeled damping assumption. The Lean theorem proves interval subtraction exactly on an integer common-denominator grid and incompatibility of disjoint intervals. It does not verify concentration, ratio bounds or experimental assumptions.

**Illustration (not observations).** For N0=N1=100000, alpha=.05, p uncertainty sqrt(log(80)/200000) about .00468, c uncertainty .00936. For c0=.90, c1=.89 and no systematics, Delta is about [-.00872,.02872]. It fails to establish a nonzero excess and cannot certify loss below 1%. More repetitions or cleaner calibration are needed. If \(c_1/c_0=e^{-\lambda\tau}\), the rate bound is \(-\log(1-d_{max})/\tau\) only if \(d_{max}<1\), positive calibrated c0 and tau>0. H19: collect pre-registered data and show model identifiability against environmental noise, checking drift and correlations. Synthetic exact cases establish arithmetic only.

**Formal evidence.** In SRCMAdvanced.lean:

- `incompatible_intervals`
- `calibration_difference_bound`

 This module has 2,500 exact synthetic checks. See packet audit; no physical observation.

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
