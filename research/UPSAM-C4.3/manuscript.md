# UPSAM-C4.3 — Finite Kraus instruments and normalized postselection

Working formalization, 29 December 2026. Ilakkuvaselvi Manoharan's UPSAM research program; AI-assisted proof construction. This is a standard quantum-channel construction and supporting formalization, not a discovery of new physics.

Let H have a finite index set n and let K_i be a finite family of complex matrices on H. The map E(X)=sum_i K_i X K_i† takes positive semidefinite input to positive semidefinite output: each individual term is a congruence and a finite sum of PSD matrices is PSD. Cyclicity of trace gives Tr E(X)=Tr((sum_i K_i† K_i) X). If the family satisfies the completeness relation sum_i K_i† K_i=I, the trace is preserved and thus density matrices are preserved.

For an arbitrary finite ancilla A, explicitly lift K_i to K_i tensor I_A. Conjugate transpose and multiplication commute with the lift, and linearity of the Kronecker product lifts completeness to the joint system. Thus positivity holds on joint PSD matrices, i.e., the finite-dimensional extension of this Kraus map preserves positivity at every finite ancilla size. Trace preservation extends as well.

For a two-path coordinate projector P_a, entrywise calculations show P_a†=P_a and P_a²=P_a. The selected outcome is P_a rho P_a†, hence PSD. For any selected PSD A whose trace is a positive real p, A/p is PSD and trace-one. The p>0 hypothesis is essential; zero-probability conditioning is not defined by this theorem.

## Reduction and proof ledger
- R1.H1: projector idempotence, self-adjointness, positivity of the selected outcome, complex matrices.
- R2.H1: finite Kraus sums preserve PSD; trace formula, trace and density preservation under completeness.
- R2.H2: arbitrary finite ancillary identity lift, completeness and density preservation.
- R3.H1: positive scalar preserves PSD; normalized postselected matrix has trace one.

All Lean declarations are candidates until the exact public kernel audit succeeds. The formalization assumes finite index types, a supplied complete family, and positive outcome mass when conditioning. It does not claim arbitrary infinite-dimensional channels, that all channels possess a Kraus representation, an empirical novel law, or actual experimental calibration. C4.2 remains data-dependent.

Reference: IBM Quantum Learning, [Channel representations](https://quantum.cloud.ibm.com/learning/en/courses/general-formulation-of-quantum-information/quantum-channels/representations-of-channels). Mathlib pinned v4.19.0, Matrix.PosSemidef and Kronecker product. Previous verified C4.1 batch: https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/pull/3 .

## R4.H1 — Explicit two-path dephasing
For t∈[-1,1], set a=√((1+t)/2), b=√((1-t)/2). The real square-root identities give a²+b²=1 and a²-b²=t. K₀=aI and K₁=bZ satisfy completeness; their summed congruences implement the entrywise dephasing law (off-diagonal scaling t). This gives the concrete Kraus representation of the earlier C7 model, thereby connecting the general map to that specific map. The hypothesis that physical exposure changes t beyond conventional noise remains open.
