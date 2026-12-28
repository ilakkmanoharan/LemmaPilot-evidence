# Relativistic Consistency and No-Signaling Controls

Research ID SRCM-47-2026-12-28 (SRCM-V).

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0.

**Status and attribution.** Proposed pre-acquisition research protocol; no new laboratory observations, enrolled laboratory, or external preregistration receipt. The author supplied the single-reality, record-centered concept and research objectives. ChatGPT extensively assisted theory, mathematical reductions, proofs, Lean implementation, protocol, statistical simulations, literature review and drafting. Author's independent review and peer review not asserted. Intended manuscript license CC BY 4.0 where eligible; third-party licenses unaffected. A public versioned protocol is not equivalent to an externally registered experiment.

## Abstract

This standalone protocol contribution examines relativistic consistency and no-signaling controls within the author's proposed single-reality research program. It provides mathematical reductions, conditional tests, counterexamples, exact finite Lean support and specific open experimental obligations. No laboratory data or ontological exclusion is claimed.

## SRCM-47: Relativistic Consistency and No-Signaling Controls

### 47.1 Necessary finite-dimensional condition

For bipartite state $\rho_{AB}$ and local trace-preserving map on B with Kraus operators K_j satisfying $\sum_j K_j^\dagger K_j=I$, Alice's unconditional expectation for M_A is $\sum_j\operatorname{tr}[(M_A\otimes I)(I\otimes K_j)\rho(I\otimes K_j^\dagger)] =\operatorname{tr}[(M_A\otimes I)\rho]$, by cyclicity and completeness. This proves marginal invariance, not equality of conditioned ensembles. A stochastic modification that changes Alice's unconditioned marginal as a function of Bob's spacelike setting conflicts with operational no-signaling.

In a classical two-row joint probability table, any local column stochastic mixing preserves each row sum. With exact common denominator d and mixing weights p+q=d, $(pa+qb)+(qa+pb)=d(a+b)$. Lean certifies this special arithmetic identity, not the Hilbert-space or QFT theorem.

### 47.2 Protocol implications

The primary intervention is local, inside the causal region of the interferometer; no superluminal mechanism is assumed. A separate Bell-pair marginal control randomizes remote record/sham selection with independently timestamped spacelike separation, tests unconditional local scores (not coincidence-conditioned fringes), and pre-registers its own confidence bounds and timing uncertainty. Local record exposure expressed in proper time of a specified physical marker can be invariant, but a scalar rate alone does not produce a covariant stochastic field law. A covariant model must specify spacetime-local operations and their compatibility at spacelike separation (Tumulka [4] provides a related relativistic collapse construction, not a derivation of SRCM).

### 47.3 Failure example

Conditional sorting of Alice's measurements using Bob's outcomes can change conditional distributions while leaving her unconditional distribution identical. Such a difference cannot demonstrate signaling or collapse. H47: construct a covariant record law with trace-preserving ensemble dynamics, spacelike instrument consistency, proper-time and stress-energy treatment; lab no-signaling bound remains unmeasured.

### Formalization and reproduction

Declarations: `marginal_equal`, `local_trace_preservation`, `disjoint_actions_commute`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.

## References

1. B. G. Englert, Fringe Visibility and Which-Way Information: An Inequality, Physical Review Letters 77, 2154 (1996), https://doi.org/10.1103/PhysRevLett.77.2154.
2. A. Bassi et al., Models of Wave-function Collapse, Underlying Theories, and Experimental Tests, Reviews of Modern Physics 85, 471 (2013), https://doi.org/10.1103/RevModPhys.85.471.
3. W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58, 13–30 (1963), https://doi.org/10.1080/01621459.1963.10500830.
4. R. Tumulka, A Relativistic GRW Flash Process With Interaction, https://arxiv.org/abs/2002.00482.
5. OSF, Registrations and Preregistrations, https://help.osf.io/article/330-welcome-to-registrations (accessed 2026-12-28).
6. I. Manoharan, SRCM-IV: Calibrated Experimental Designs, Real Interferometry and Conditional Model Exclusion, https://sci-layer.vercel.app/articles/single-reality-commit-model-iv (2026). Source https://github.com/ilakkmanoharan/ilak-conjectures/tree/c2200d35592dc3cbaf346af93a0f761d3212ace7/theory/SRCM-31-40-2026-12-27.
