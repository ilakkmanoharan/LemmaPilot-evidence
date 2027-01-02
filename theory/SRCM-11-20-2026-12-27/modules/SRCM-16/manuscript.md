# SRCM-16: Redundant records and macroscopic reliability

Ilakkuvaselvi Manoharan — Independent Researcher; ORCID 0009-0008-8073-5416. 2026-12-27; version 1.0. CC BY 4.0 manuscript. AI-assisted research draft; not peer reviewed. The author's conceptual motivation and research questions were supplied by the author; ChatGPT assisted extensively with mathematical development, counterexamples, literature research, Lean coding, testing and drafting. No independent human review or laboratory measurements are represented.

## Abstract
A standalone supporting module of SRCM-II. The argument below states its mathematical reduction and unresolved empirical or ontological limitation. It is part of the same coordinated program, not a separate claim of independent novelty.

## Model, theorem and open objective
**Question.** When do multiple records stabilize a common observed outcome?

**Definitions.** Let n copies encode bit X; a majority decoder outputs one exactly when more than n/2 records are one. Suppose at most b copies differ from X, with 2b<n.

**Theorem (16A).** If X=1, at least n-b>n/2 ones remain. If X=0, at most b<n/2 ones occur. Hence majority recovers X regardless of correlations, provided the deterministic budget holds. Lean proves both inequalities for arbitrary natural n,b. The same model with a shared failure gives n zero records when X=1: the majority decoder fails for every positive n.

**Theorem (16B).** Under independent identically distributed bit errors of probability p<1/2 and odd n, majority failure is
\[
B_n(p)=\sum_{k=(n+1)/2}^{n}{n\choose k}p^k(1-p)^{n-k}.
\]
This follows from partition into independent error masks. Hoeffding bounds it by \(\exp[-2n(1/2-p)^2]\). Under fully correlated errors (all copies flip with the same Bernoulli bit) the failure is p irrespective of n. These are distinct joint laws with identical per-copy error probabilities. The exact regression verifies selected binomial tails and deterministic budgets; the continuous concentration inequality is cited, not Lean-formalized here.

**H16 (open).** Establish an experimentally calibrated dependency model for environmental fragments, bounding the probability of too many errors under realistic correlated noise. Record redundancy can establish robust shared information conditional on a history, not how many histories exist. Quantum Darwinism provides the relevant background; no collapse threshold follows from copy count alone.

**Formal evidence.** In SRCMAdvanced.lean:

- `majority_correct_true`
- `majority_correct_false`
- `correlated_error_persists`

 This module has 6,175 exact synthetic checks. See packet audit; no physical observation.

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
