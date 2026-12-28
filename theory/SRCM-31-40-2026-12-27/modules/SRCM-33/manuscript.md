# SRCM-33: Covariant Instrument Transport and Causal Factorization

Research identifier: SRCM-33-2026-12-27-v1.0.

Ilakkuvaselvi Manoharan | Independent researcher | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

**Preprint status and attribution.** The author supplied the original record-centered single-reality concept and research objectives. ChatGPT assisted extensively with mathematical and statistical development, Lean implementation, literature search, independent computational analysis of published third-party measurements, synthetic design calculations, and manuscript drafting. No independent author review, laboratory experiment performed by the author, peer review, physical proof of one universe, or full formal verification of quantum field dynamics is asserted. Proposed manuscript license CC BY 4.0 where eligible; third-party materials retain their own licenses and attribution. The author must review before personal publication attestations.

## Abstract

We present an abstract covariant transport construction, selective causal factorization and conditional finite tensor-product instruments. Existence of field-local record-sensitive stochastic instruments remains open.

## Investigation

### 33.1 Framework

Let $S$ be a state space, $g:S\to S'$ an invertible transformation with inverse $g^{-1}$, and $I_{R,o}$ a selective operation for a localized outcome. At finite dimension, an instrument is a family of completely positive trace-nonincreasing maps whose sum is trace preserving; outcome weight is $\operatorname{tr}(I_{R,o}\rho)$. A covariance law requires $gI_{R,o}g^{-1}=I_{gR,go}$. If $g$ represents Lorentz transformations, the states, bounded regions, outcome labels and transformation law must actually be defined. We do not identify arbitrary bijections with Lorentz transformations.

### 33.2 Mathematical reductions

**33A (transport).** Define $I'=g I g^{-1}$. Then $I'g=gI$ by cancellation of $g^{-1}g$. If $I,J$ commute, then $I'J'=gIJg^{-1}=gJIg^{-1}=J'I'$. An action with an appropriate representation preserves this property for all spacelike-region pairs.

**33B (independent finite operations).** For a product state-space pair $(a,b)$, $F(a,b)=(f(a),b)$ and $G(a,b)=(a,h(b))$ commute exactly. In the quantum tensor-product model, local Kraus operators $K_{R,o}\otimes I$ and $I\otimes L_{S,p}$ similarly commute, including their adjoints. Hence their selective CP maps commute and joint probability is order independent. If local operation is averaged over all outcomes, its trace-preserving condition ensures the other marginal is invariant by cyclicity of trace. This does not constrain postselected conditioned states and does not introduce Bell-local hidden variables.

**33C (conditional foliation consistency).** A finite causal poset has linear extensions linked by adjacent swaps of incomparable elements: induct on the length, moving the first desired element left across nodes that cannot be predecessors. If selective maps commute on each spacelike pair, their composition is invariant under these swaps. This is the analytic finite schedule argument from SRCM-22; continuous field-theoretic limits are not asserted.

### 33.3 Distinguish construction from conjecture

Transport works for chosen maps; physical locality, complete positivity after field regularization, covariance of the stochastic outcome law, ultraviolet control, no-signaling and a continuum limit do not follow from conjugation. Counterexample: global bit reset followed by flip changes the result if order reversed. Tumulka provides a restricted relativistic collapse construction; Fewster–Verch provide an algebraic local-measurement framework. Neither establishes this record-sensitive hypothesis. Require an actual localized instrument with record-trigger dependence defined as a local scalar or covariant functional, and check selective factorization before calibrating it.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `transported_equivariance`, `independent_local_operations`, `invertible_transport_preserves_commutation`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: SRCM-22/23; 34, 37.

**Open hypothesis SRCM-33.** H33: construct a Lorentz-covariant record-sensitive local instrument law on a specified QFT, with no preferred foliation, covariant outcome law and energy budget; demonstrate a nontrivial empirical prediction.

## References

- Manoharan, I. (2026). Single-Reality Commit Model III: Calibrated Tests, Covariant Record Dynamics and Conditional Model Exclusion. SRCM-21–30, SciLayer preprint. https://sci-layer.vercel.app/articles/single-reality-commit-model-iii

- Tumulka, R. (2006). A relativistic version of the Ghirardi-Rimini-Weber model. J. Stat. Phys. 125, 821–840. https://doi.org/10.1007/s10955-006-9227-3

- Fewster, C. J., & Verch, R. (2020). Quantum fields and local measurements. Commun. Math. Phys. 378, 851–889. https://doi.org/10.1007/s00220-020-03800-6
