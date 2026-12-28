# Individual hypothesis verification matrix — YM-53B4B

- [R1.H1](reductions/R1/hypotheses/R1.H1.md): **analytical** — For the two-block compression with old norm r, fine d*, off-diagonal norms e, ||C_j|| <= ||[[r,e],[e,d*]]||_2.
- [R2.H1](reductions/R2/hypotheses/R2.H1.md): **analytical** — For q=r+e^2/g with r>=q0 and g=q0-d*>0, qI-M_j is positive semidefinite and ||M_j||_2<=q.
- [R2.H2](reductions/R2/hypotheses/R2.H2.md): **historical_lean** — Natural-number divided-free pivot: r+delta <= q, d+g <= q, e*e <= delta*g imply e*e <= (q-r)*(q-d). `LemmaPilot.WeakCoupling.quadratic_pivot` (historically checked)
- [R3.H1](reductions/R3/hypotheses/R3.H1.md): **analytical** — If sum e_j^2 <= S < g(1-q0), the induction gives a uniform contraction q0+S/g<1.
- [R3.H2](reductions/R3/hypotheses/R3.H2.md): **historical_lean** — For Nat, q<one, 0<g, s<g*(one-q) imply g*q+s<g*one. `LemmaPilot.WeakCoupling.combined_slack` (historically checked)
- [R4.H1](reductions/R4/hypotheses/R4.H1.md): **open** — Construct a gauge-compatible nested orthogonal detail hierarchy controlling the whole preceding subspace on actual Wilson measures.
- [R4.H2](reductions/R4/hypotheses/R4.H2.md): **open** — Prove common q0,d*, cumulative S with S < (q0-d*)(1-q0) for ordered cutoffs.

See [original exact audit](packet/evidence/HISTORICAL_LEAN_AUDIT.json); no fresh Lean compiler run. Four local rational regressions passed; no unsupported physical estimate claimed.
