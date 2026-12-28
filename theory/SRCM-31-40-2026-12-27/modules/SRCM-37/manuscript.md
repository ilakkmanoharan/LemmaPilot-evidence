# SRCM-37: Observer-Independent Consistency of Committed Records

Research identifier: SRCM-37-2026-12-27-v1.0.

Ilakkuvaselvi Manoharan | Independent researcher | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

**Preprint status and attribution.** The author supplied the original record-centered single-reality concept and research objectives. ChatGPT assisted extensively with mathematical and statistical development, Lean implementation, literature search, independent computational analysis of published third-party measurements, synthetic design calculations, and manuscript drafting. No independent author review, laboratory experiment performed by the author, peer review, physical proof of one universe, or full formal verification of quantum field dynamics is asserted. Proposed manuscript license CC BY 4.0 where eligible; third-party materials retain their own licenses and attribution. The author must review before personal publication attestations.

## Abstract

We prove an operational overlap consistency criterion for committed classical labels and exhibit why it does not determine a globally single quantum history.

## Investigation

### 37.1 Definitions

Let $I$ index shared record events, $V$ be label values, $r,s:I\to V\cup\{\bot\}$ partial observations. A globally consistent assignment $g:I\to V$ extends both records wherever they are defined. A record of the same event can be checked by physically comparing copies within a common future region. Distinguish actual compatible records from counterfactual outcomes of incompatible measurement choices.

### 37.2 Reductions and proofs

**37A (overlap).** If $r(i)=x$ and $s(i)=y$ and $g$ extends both, then $x=g(i)=y$. If both are undefined at an index, uniqueness is not implied. Conversely pairwise compatible finite partial functions glue to a partial union; fill uncovered indices arbitrarily if $V$ is nonempty. This is classical consistency conditional on a global extension, not a proof that all counterfactual quantum outcomes have one assignment.

**37B (repeat read).** In a classical copying operation $v\mapsto(v,v)$, marginal record labels are equal. Finite-dimensional quantum nondemolition copying of orthogonal labels gives $|i\rangle|0\rangle\mapsto|i\rangle|i\rangle$. On a superposition this operation gives an entangled state; both unitary and collapse accounts predict agreement on compatible readouts. Selection of one branch is additional ontology.

**37C (loss of invertibility).** Erasure $f:\{0,1\}\to\{0,1\}$ with $f(0)=f(1)=0$ eliminates accessible distinction and is not injective. It does not establish that the total universe ceased to retain information; an extended reversible operation with an environment can record the earlier value.

### 37.3 Nested observers and falsification

If two agents compare durable classical records without interfering with their measurement bases, agreement is a testable operational invariant. Under a coherent unmeasurement, records may no longer be accessible; requiring both intact records and full recovered interference is not a free assumption. Wigner-friend no-go results constrain packages of assumptions involving observer-independent facts, locality and measurement freedom, not every single-outcome theory or all multiverse models. A candidate SRCM law needs a rule for which records count as physically committed and a description of what happens when quantum erasure is attempted. Demonstrating agreement in repeated reads is not distinguishing evidence.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `repeated_read`, `overlap_consistency`, `erase_many_to_one`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 33, SRCM-26/27; 40.

**Open hypothesis SRCM-37.** H37: provide a record ontology with stable actual-event assignments and specified dynamics under nested coherent reversal that respects operational constraints and yields a new prediction.

## References

- Manoharan, I. (2026). Single-Reality Commit Model III: Calibrated Tests, Covariant Record Dynamics and Conditional Model Exclusion. SRCM-21–30, SciLayer preprint. https://sci-layer.vercel.app/articles/single-reality-commit-model-iii

- Bong, K.-W. et al. (2020). A strong no-go theorem on the Wigner's friend paradox. Nat. Phys. 16, 1199–1205. https://doi.org/10.1038/s41567-020-0990-x

- Tumulka, R. (2006). A relativistic version of the Ghirardi-Rimini-Weber model. J. Stat. Phys. 125, 821–840. https://doi.org/10.1007/s10955-006-9227-3
