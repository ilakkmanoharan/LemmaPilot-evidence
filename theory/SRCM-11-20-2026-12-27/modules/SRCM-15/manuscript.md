# SRCM-15: Causal record instruments and local marginal conservation

Ilakkuvaselvi Manoharan — Independent Researcher; ORCID 0009-0008-8073-5416. 2026-12-27; version 1.0. CC BY 4.0 manuscript. AI-assisted research draft; not peer reviewed. The author's conceptual motivation and research questions were supplied by the author; ChatGPT assisted extensively with mathematical development, counterexamples, literature research, Lean coding, testing and drafting. No independent human review or laboratory measurements are represented.

## Abstract
A standalone supporting module of SRCM-II. The argument below states its mathematical reduction and unresolved empirical or ontological limitation. It is part of the same coordinated program, not a separate claim of independent novelty.

## Model, theorem and open objective
**Question.** What conditions make candidate actualization events compatible with relativistic causal order?

**Definitions.** In a finite bipartite model, A and B are factors, and a nonselective local instrument at B has Kraus operators K_j with \(\sum_jK_j^\dagger K_j=I_B\). A local A observable M is measured without receiving B's outcome.

**Theorem (15A).** The nonselective B operation preserves A's marginal:
\[
\sum_j\operatorname{Tr}[(M\otimes I)(I\otimes K_j)\rho(I\otimes K_j^\dagger)]
=\operatorname{Tr}[(M\otimes I)\rho].
\]
By cyclicity of trace, the left side becomes the trace with \(M\otimes\sum_jK_j^\dagger K_j\). This is no-signaling for nonselective local operations, not Bell locality. In the finite weighted analogue every joint mass is split into local outcomes; total remote mass remains unchanged. Lean checks that identity.

**Theorem (15B).** For commuting operations f,g on the same state type, replacing adjacent fg by gf inside an arbitrary preceding/following composition does not affect the final result. Direct substitution proves this; a finite chain of such swaps preserves it. Disjoint tensor-factor instruments commute, including unnormalized outcome maps, because \((A\otimes I)(I\otimes B)=A\otimes B\). Events sharing degrees of freedom need not commute: reset-to-zero and bit flip are a Boolean counterexample. Lean checks the contextual commutation and counterexample.

**H15 (open).** Construct region-indexed completely positive instruments on an appropriate local algebra, covariant under spacetime symmetries, with causal factorization, compatible selective probabilities, normalization, continuum control and a dynamically justified record-trigger law. The finite theorem does not prove Lorentz invariance, collapse covariance or spacelike hidden-variable locality. Fewster–Verch's local measurement framework is relevant prior art, not an SRCM solution.

**Formal evidence.** In SRCMAdvanced.lean:

- `local_marginal_conserved`
- `commute_in_context`
- `overlapping_operations_not_commuting`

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
