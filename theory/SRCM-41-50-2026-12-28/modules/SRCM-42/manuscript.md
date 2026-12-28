# Matched Record/Sham Channels and Randomization Balance

Research ID SRCM-42-2026-12-28 (SRCM-V).

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0.

**Status and attribution.** Proposed pre-acquisition research protocol; no new laboratory observations, enrolled laboratory, or external preregistration receipt. The author supplied the single-reality, record-centered concept and research objectives. ChatGPT extensively assisted theory, mathematical reductions, proofs, Lean implementation, protocol, statistical simulations, literature review and drafting. Author's independent review and peer review not asserted. Intended manuscript license CC BY 4.0 where eligible; third-party licenses unaffected. A public versioned protocol is not equivalent to an externally registered experiment.

## Abstract

This standalone protocol contribution examines matched record/sham channels and randomization balance within the author's proposed single-reality research program. It provides mathematical reductions, conditional tests, counterexamples, exact finite Lean support and specific open experimental obligations. No laboratory data or ontological exclusion is claimed.

## SRCM-42: Matched Record/Sham Channels and Randomization Balance

### 42.1 Quantum model

Use path-marker-environment pure state $|\Psi\rangle=(|0\rangle|E_0\rangle+|1\rangle|E_1\rangle)/\sqrt2$. The path off-diagonal is $\langle E_1|E_0\rangle/2$. For balanced beam splitter the signed X score is the real part of that overlap, including detector losses in the declared score channel. Inverting an accessible marker interaction does not invert a separately exported environmental record. If the record states are orthogonal and untouched, the overlap is zero even after accessible uncomputation. This supplies a conventional counterexample to any inference that unrecovered fringes prove ontological collapse.

### 42.2 Two-slot randomization reduction

Let s_j,r_j be potential scheduled scores for sham and record at slots j=1,2 (conditional on reset, no carryover). A fair assignment gives expected paired difference $[(s_1-r_2)+(s_2-r_1)]/2=[(s_1-r_1)+(s_2-r_2)]/2$. This algebra proves unbiasedness for the two-slot average under the stated potential-outcome model. A common additive slot nuisance a,b cancels in expectation; a fixed order leaves a-b. Randomization does not eliminate assignment-dependent hardware noise or carryover. If record-first changes the subsequent sham score by c, the potential outcomes depend on the preceding assignment; the unbiased target need not hold.

### 42.3 Controls

Pilot four arms: no marker; reversible marker; record dwell with recovery; sham matched in duration and controls. Auxiliary marker-state tomography and loss control are independent of primary inference. Lock the actual control pulse sequence, hardware reset, and record-building coupling; publish the conventional predicted score with uncertainty. Direct path information entails standard decoherence (Englert [1]); an independently calibrated recoverable record is the only proposed extra-loss target. Do not equate information with motion cessation. H42: characterize carryover, leakage and conventional channel prediction with enough precision to distinguish a residual. No existing SRCM trial hardware has been configured.

### Formalization and reproduction

Declarations: `assignment_balance`, `time_offset_balance`, `unmatched_offset`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.

## References

1. B. G. Englert, Fringe Visibility and Which-Way Information: An Inequality, Physical Review Letters 77, 2154 (1996), https://doi.org/10.1103/PhysRevLett.77.2154.
2. A. Bassi et al., Models of Wave-function Collapse, Underlying Theories, and Experimental Tests, Reviews of Modern Physics 85, 471 (2013), https://doi.org/10.1103/RevModPhys.85.471.
3. W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58, 13–30 (1963), https://doi.org/10.1080/01621459.1963.10500830.
4. R. Tumulka, A Relativistic GRW Flash Process With Interaction, https://arxiv.org/abs/2002.00482.
5. OSF, Registrations and Preregistrations, https://help.osf.io/article/330-welcome-to-registrations (accessed 2026-12-28).
6. I. Manoharan, SRCM-IV: Calibrated Experimental Designs, Real Interferometry and Conditional Model Exclusion, https://sci-layer.vercel.app/articles/single-reality-commit-model-iv (2026). Source https://github.com/ilakkmanoharan/ilak-conjectures/tree/c2200d35592dc3cbaf346af93a0f761d3212ace7/theory/SRCM-31-40-2026-12-27.
