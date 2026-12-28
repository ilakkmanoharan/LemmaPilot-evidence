# Blinded Analysis, Fixed Stopping and Complete Outcomes

Research ID SRCM-44-2026-12-28 (SRCM-V).

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0.

**Status and attribution.** Proposed pre-acquisition research protocol; no new laboratory observations, enrolled laboratory, or external preregistration receipt. The author supplied the single-reality, record-centered concept and research objectives. ChatGPT extensively assisted theory, mathematical reductions, proofs, Lean implementation, protocol, statistical simulations, literature review and drafting. Author's independent review and peer review not asserted. Intended manuscript license CC BY 4.0 where eligible; third-party licenses unaffected. A public versioned protocol is not equivalent to an externally registered experiment.

## Abstract

This standalone protocol contribution examines blinded analysis, fixed stopping and complete outcomes within the author's proposed single-reality research program. It provides mathematical reductions, conditional tests, counterexamples, exact finite Lean support and specific open experimental obligations. No laboratory data or ontological exclusion is claimed.

## SRCM-44: Blinded Analysis, Fixed Stopping and Complete Outcomes

### 44.1 Lock and custody

Publish protocol, analysis script, exact conventional model, parameter choices and hash before confirmatory data. An independent custodian generates a secret random 32-byte nonce and a random mapping of codes A/B to arms; publish SHA-256 commitment to domain-separated nonce and canonical code mapping. Store key offline until raw data, exclusions, calibration status, code hash and blinded descriptive report are locked. A two-label unsalted hash is trivially guessed; a sufficiently random secret nonce prevents that easy attack, not a formal cryptographic guarantee. Hardware operators may know operations; analyzer remains blinded. Randomization seed and mapping become public after lock; the simulation seed is not an experimental randomization seed.

Dataset schema: protocol version, block/pair ID, slot, blinded arm, herald ID, score code (+1/-1/0), loss/double-click classification, event time, phase, calibration block ID, temperature and control settings. Preserve raw immutable acquisition logs, dataset checksums and schema validation. Each scheduled herald contributes to the denominator, even zero scores. If data are genuinely missing and not classified as no-detection, bound their unobserved contribution by +/-1 per missing score; don't silently assign zero. Allocate a worst-case additional uncertainty or fail the prespecified gate. Validate one A and one B per pair without unblinding.

### 44.2 Decision algorithm

Lock N=56,515 pairs and primary X quadrature. No interim efficacy peeking, no alternate threshold chosen after unblinding. Compute Y using the fixed conventional contrast; require the independent calibration gate; compute interval [Y-B-r_s,Y+B+r_s]. If upper endpoint is negative, proposed nonnegative model is incompatible on coverage event; if lower is positive report calibrated excess loss; otherwise inconclusive. For secondary phase/mass/dwell tests preallocate an independent familywise error budget and separate confirmation; do not add their p-values to primary proof.

### 44.3 Guarantees and failure example

Total type-I budget is at most 0.025+0.025 by union bound. Label swap changes sign of raw arm contrast; correct unblinding must precede subtracting the conventional contrast. Deleting missed outcomes after seeing assignments changes the estimand. A run that stops on favorable statistical fluctuation is not covered by fixed-N Hoeffding. H44: independent custodian and complete acquisition pipeline, with real data integrity review.

### Formalization and reproduction

Declarations: `relabel_twice`, `alpha_budget`, `missing_outcome_bound`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.

## References

1. B. G. Englert, Fringe Visibility and Which-Way Information: An Inequality, Physical Review Letters 77, 2154 (1996), https://doi.org/10.1103/PhysRevLett.77.2154.
2. A. Bassi et al., Models of Wave-function Collapse, Underlying Theories, and Experimental Tests, Reviews of Modern Physics 85, 471 (2013), https://doi.org/10.1103/RevModPhys.85.471.
3. W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58, 13–30 (1963), https://doi.org/10.1080/01621459.1963.10500830.
4. R. Tumulka, A Relativistic GRW Flash Process With Interaction, https://arxiv.org/abs/2002.00482.
5. OSF, Registrations and Preregistrations, https://help.osf.io/article/330-welcome-to-registrations (accessed 2026-12-28).
6. I. Manoharan, SRCM-IV: Calibrated Experimental Designs, Real Interferometry and Conditional Model Exclusion, https://sci-layer.vercel.app/articles/single-reality-commit-model-iv (2026). Source https://github.com/ilakkmanoharan/ilak-conjectures/tree/c2200d35592dc3cbaf346af93a0f761d3212ace7/theory/SRCM-31-40-2026-12-27.
