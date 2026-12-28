# Individual hypothesis verification matrix — YM-53B6F

- [R1.H1](reductions/R1/hypotheses/R1.H1.md): **analytical** — For same-label x,x\u2032, the total action oscillation <=eta gives P(x,·)>=exp(-2 eta)P(x\u2032,·), uniformly at fixed budget.
- [R1.H2](reductions/R1/hypotheses/R1.H2.md): **analytical** — Future label-fiber posterior dominates prior by d0, hence E Var(f|Z,Y)>=d0 ||Qf||².
- [R2.H1](reductions/R2/hypotheses/R2.H1.md): **analytical** — Reversibility and averaging two endpoint fibers give P^b>=theta EP^bE as kernels and the fine/coarse Dirichlet-form comparison.
- [R2.H2](reductions/R2/hypotheses/R2.H2.md): **historical_lean** — For Nat d>0, d*d>0. `LemmaPilot.ActionBudget.two_sided_positive` (historically checked)
- [R2.H3](reductions/R2/hypotheses/R2.H3.md): **historical_lean** — For Nat d1*y<=x and d2*z<=y, (d1*d2)*z<=x. `LemmaPilot.ActionBudget.two_sided_budget` (historically checked)
- [R3.H1](reductions/R3/hypotheses/R3.H1.md): **analytical** — For positive semidefinite P and nontrivial centered label space, theta B_b <=g_b<=B_b.
- [R3.H2](reductions/R3/hypotheses/R3.H2.md): **historical_lean** — For Nat B<=D and D*f+B*c<=E, B*(f+c)<=E. `LemmaPilot.ActionBudget.coarse_fine_energy` (historically checked)
- [R4.H1](reductions/R4/hypotheses/R4.H1.md): **conditional** — If B_1(a,V)>=c a uniformly then ||P^ceil(tau/a)||_0<=exp(-theta c tau); converse contraction implies order-a lower bound.
- [R4.H2](reductions/R4/hypotheses/R4.H2.md): **open** — Prove B_1(a,V)>=c a for a>0 and actual interacting labels, uniformly in prescribed tails.
- [R4.H3](reductions/R4/hypotheses/R4.H3.md): **historical_lean** — For Nat loss>0 and q+loss<=D, q<D. `LemmaPilot.ActionBudget.strict_physical_budget` (historically checked)

See [original exact audit](packet/evidence/HISTORICAL_LEAN_AUDIT.json); no fresh Lean compiler run. Four local rational regressions passed; no unsupported physical estimate claimed.
