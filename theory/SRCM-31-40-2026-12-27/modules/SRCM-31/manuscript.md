# SRCM-31: Independently Calibrated Record-Commit Interferometry

Research identifier: SRCM-31-2026-12-27-v1.0.

Ilakkuvaselvi Manoharan | Independent researcher | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

**Preprint status and attribution.** The author supplied the original record-centered single-reality concept and research objectives. ChatGPT assisted extensively with mathematical and statistical development, Lean implementation, literature search, independent computational analysis of published third-party measurements, synthetic design calculations, and manuscript drafting. No independent author review, laboratory experiment performed by the author, peer review, physical proof of one universe, or full formal verification of quantum field dynamics is asserted. Proposed manuscript license CC BY 4.0 where eligible; third-party materials retain their own licenses and attribution. The author must review before personal publication attestations.

## Abstract

We specify an operational, pre-registered record-sensitive visibility contrast and derive identification intervals under independently bounded nuisance and statistical errors. Calibration is the decisive unresolved physical task.

## Investigation

### 31.1 Research question and protocol

Can a record-commit process suppress interference beyond the suppression predicted by unitary system–environment coupling? The motion-only intuition is not a physical premise: stationary quantum states can carry uncertainty, and photons do not have a rest frame. A detector interaction creates a record but does not by itself differentiate interpretations. Restrict the proposal to an extra, testable effect.

Use a two-path interferometer with a controllable ancilla. Prepare the same state, interact the path with the ancilla in both randomized arms, and reverse all accessible couplings before measuring a fixed phase quadrature. In arm C, use a reversible premeasurement without a durable exported record; in arm R, implement an independently characterized record channel during a prescribed window. Match or measure pulse energy, duration, path separation, mass, vibration, temperature, vacuum, timing, detector gain, ancilla control error and loss. A durable record and an erased record generally have different environmental correlations: matching the engineering settings does not make their quantum channels equal. Compute the standard quantum/environment prediction separately and measure residual effects. Include randomized sham-record pulses, blank calibration blocks, phase scans, blinded labels and independent hardware replication. Treat unobserved loss as missing data; report detection and exclusion criteria, do not postselect on a favorable outcome.

### 31.2 Definitions and reductions

Let $Y$ be a calibrated visibility contrast in absolute visibility units (control minus record, after subtracting the conventional prediction). Allow either sign. Model $Y=\theta+N+E$ with extra loss $\theta\ge0$, nuisance $|N|\le B$, and a simultaneous confidence-event error $|E|\le R$. Bounds $B,R$ are nonnegative; $B$ must be justified independently, not fitted from the same residual. Model-specific coupling $\theta$ may be $V_C(1-e^{-\lambda A})$ if $A$ is fixed dimensionless recorded-distinguishability exposure and a common calibrated initial visibility $V_C>0$ is appropriate. This is a conjectured law, not a definition of measurement.

**31A (identification).** $Y-B-R\le\theta\le Y+B+R$. Proof: subtract $N+E$ and use the upper/lower endpoints. Intersect with $[0,\infty)$; if empty, model and confidence event are incompatible, rather than a negative collapse estimate. **31B (positive lower endpoint).** If $Y>B+R$, every compatible $\theta$ is positive. **31C (common drift cancellation).** $(a+c)-(b+c)=a-b$; only a genuinely common additive offset cancels, not differential drift.

### 31.3 Counterexample, decision and reproducibility

For any $0\le q\le1$, the ordinary phase-flip channel $\rho\mapsto(1-q)\rho+qZ\rho Z$ multiplies the off-diagonal by $1-2q$. The proposed damping $e^{-\lambda A}$ is reproduced by $q=(1-e^{-\lambda A})/2$. Without an independent channel restriction, residual damping does not specify physical collapse. A matched reversible ancilla variant cannot be declared environment-free just because data are erased. Pre-register $A$, nuisance calibration, minimum detectable loss, sampling stopping, intervals, abundance of lost events and alternative channels. The protocol is prepared; no SRCM apparatus or new experiment has been executed. SRCM-35 computes conservative fixed-phase sample sizes and SRCM-36 audits legacy interferometer data. A successful result requires repeatable, channel-calibrated extra loss and prediction differences at held-out settings.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `calibrated_lower_bound`, `calibrated_upper_bound`, `calibrated_positive`, `common_offset_cancels`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: SRCM-21, 27–30; then 35, 38–40.

**Open hypothesis SRCM-31.** H31: construct and independently validate a physical record exposure and a sufficiently small B, with genuinely matched conventional channel predictions. The current data do not test H31.

## References

- Manoharan, I. (2026). Single-Reality Commit Model III: Calibrated Tests, Covariant Record Dynamics and Conditional Model Exclusion. SRCM-21–30, SciLayer preprint. https://sci-layer.vercel.app/articles/single-reality-commit-model-iii

- Bassi, A., Lochan, K., Satin, S., Singh, T. P., & Ulbricht, H. (2013). Models of wave-function collapse, underlying theories, and experimental tests. Rev. Mod. Phys. 85, 471. https://doi.org/10.1103/RevModPhys.85.471

- Fein, Y. Y. et al. (2019). Quantum superposition of molecules beyond 25 kDa. Nat. Phys. 15, 1242–1245. https://doi.org/10.1038/s41567-019-0663-9

- Pedalino, S., Ramírez Galindo, B. E., Ferstl, R., Hornberger, K., Arndt, M., & Gerlich, S. (2025). Probing quantum mechanics with nanoparticle matter-wave interferometry — Dataset and code. Zenodo. https://doi.org/10.5281/zenodo.17502163. Related Nature 649, 866–870 (2026), https://doi.org/10.1038/s41586-025-09917-9. Source data CC BY 4.0.
