# UPSAM-C4.1 — Complex-valued two-path quantum instrument algebra
Research working note • December 29, 2026 • Ilakkuvaselvi Manoharan's UPSAM program, AI-assisted. Scope: standard mathematical reductions, not a new physical law or proof of the full C4 conjecture.

## Question
Can the earlier fixed-point finite certificates be lifted to genuine complex-valued operators? We start with M₂(ℂ), rather than signed-integer approximations. A density matrix is a positive semidefinite Hermitian operator with trace 1; the algebraic lemmas below actually hold for arbitrary matrices, so they apply to every valid density matrix.

## C4.1-R1 — Projective records
Let P_a=|a><a| for a in {0,1}. Entrywise P_a(i,j)=1 if i=j=a, and 0 otherwise. P_0+P_1=I by entry evaluation. For any complex X, multiplication gives (P_a X P_a)(i,j)=X(a,a) if i=j=a, zero otherwise. Thus Tr(P_0 X P_0)+Tr(P_1 X P_1)=Tr X. For positive X, each P_a X P_a is positive by testing quadratic forms; for density X the individual traces are nonnegative and sum to one. Conditioning on positive probability is a separate division step. These elementary algebraic identities are candidate formal declarations projector_complete, projective_sandwich, record_trace_sum. Positivity and density type remain explicit Lean obligations.

## C4.1-R2 — Nonselective coherence contraction
Let D_t(X) carry diagonal entries unchanged and multiply off-diagonal entries by t. For any complex t and X, trace is unchanged and D_s(D_t(X))=D_st(X). For real 0≤t≤1, D_t is CPTP by the Kraus proof in UPSAM-C7: its two Kraus weights are (1+t)/2 and (1-t)/2. Arbitrary complex t is admitted only in the algebraic lemmas; it does not automatically produce positivity or Hermiticity. A CP formalization must restrict t and exhibit completeness of Kraus operators and the corresponding positive map on all ancillas.

## C4.1-R3 — Arbitrary ancillary index
For X on the path × ancilla tensor basis, define (Tr_path X)(i,j)=X((0,i),(0,j))+X((1,i),(1,j)). The local entrywise coherence contraction leaves both summands fixed. Hence Tr_path(D_t⊗id(X))=Tr_path X. This is an exact algebraic identity for arbitrary ancillary index type, interpreted as the partial trace for finite dimensional ancillary spaces. No unconditioned change in remote Born statistics occurs for physical inputs and valid channels.

## Proof traceability / next steps
Six Lean candidates target genuine complex matrix structures: projector_complete, projective_sandwich, record_trace_sum, dephase_trace, dephase_compose, partial_trace_invariance. Toolchain Lean v4.19.0 and mathlib v4.19.0. Kernel/axiom verification must be observed in the canonical public CI before upgrading status. These identities do not by themselves prove complete positivity, general POVM instruments or arbitrary spacetime causal consistency.
Next: prove projector self-adjointness/idempotence, PSD preservation via quadratic forms, Kraus completeness for all outcome families, density normalization with zero-probability conditioning, and CP under extension. Keep C4.2 independent apparatus calibration open.

Reference: IBM Quantum Learning, [Channel representations](https://quantum.cloud.ibm.com/learning/en/courses/general-formulation-of-quantum-information/quantum-channels/representations-of-channels); UPSAM-C7 canonical batch https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/pull/2.
