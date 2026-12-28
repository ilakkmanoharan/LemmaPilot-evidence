# SRCM-58-60: Partial Rate Identification, Cross-Laboratory Replication and Theory Revision

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0

**Status:** conditional mathematical reduction and synthetic examples, not a measured collapse bound. The author originated the record-centered hypothesis and directed research; ChatGPT extensively assisted proofs, code, Lean, calculations and drafting. CC BY 4.0 intended for eligible authorized manuscript; not peer reviewed.

## Abstract

An independently calibrated signed interferometry score can constrain a specific nonnegative phenomenological decay parameter if a positive conventional coherence contribution and record exposure are separately bounded. We derive conservative set-valued inversion with uncertain headroom and exposure, saturation and infeasibility cases, cross-laboratory intersection and falsification logic. We give a phase-dephasing counterexample and show that operationally equivalent theories cannot be separated by outcome statistics alone.

## 58. Effect and rate identification

Let $Y$ be the registered residual and let $B,r_s,m/n$ bound calibration, sampling and unobserved signed outcomes on a simultaneous coverage event. By triangle inequality, $\theta\in[L,U]$ where $L=Y-B-r_s-m/n$, $U=Y+B+r_s+m/n$. Clip only when investigating a specified nonnegative model, not when reporting raw interval. If $U<0$, the nonnegative model is incompatible on the coverage event; do not force the estimate to zero. If $L>0$ the conventional calibrated null is excluded, contingent on coverage and model assumptions.

H58: record-sensitive effect satisfies $\theta=q(1-e^{-\lambda A})$ where $\lambda\ge0$ finite, $0\le q_\ell\le q\le q_u\le 1$ and $0<A_\ell\le A\le A_u$. Bounds on q and A must themselves be covered simultaneously with $[L,U]$; if their coverage needs an extra allocation, revise alpha before registration. They are not free fitted parameters. If $q=0$, effect is zero for every rate; rate is not identified. If $L>q_u$ or $L=q_u>0$, no finite lambda can satisfy the model. If $q_u=0$ and the interval contains zero, every lambda is admissible. If U<0, none is.

**Rate interval theorem, conditional.** For feasible positive q, monotonicity of $1-e^{-\lambda A}$ in q, A and lambda gives a conservative lower bound
$$\lambda\ge\begin{cases}0&L\le0,\\-\log(1-L/q_u)/A_u&0<L<q_u.\end{cases}$$
For $0\le U<q_\ell$ (thus q_ell positive), monotonicity gives upper
$$\lambda\le -\log(1-U/q_\ell)/A_\ell.$$
Otherwise (U >= q_ell) the inequality does not supply a finite upper bound. Proof: $L\le\theta\le q_u(1-e^{-\lambda A_u})$, and $q_\ell(1-e^{-\lambda A_\ell})\le\theta\le U$; rearrange using positivity and logarithm monotonicity. No physical rate obtained. Example bounds $L=0$, $U=0.015$, q in [0.55,0.70], A in [0.8,1.2] give upper 0.0345644 per exposure unit; all values assumed. For q_ell=0 or saturated upper, report unbounded rather than fabricating a finite limit. A scale change in A inversely rescales lambda: its physical units must be frozen.

Counterexample: generic conventional dephasing random phase flip with probability $(1-e^{-\lambda A})/2$ exactly multiplies off-diagonal coherence by $e^{-\lambda A}$. No estimate identifies the causal new mechanism unless this nuisance family is ruled out by genuinely independent information. Joint measurements across multiple exposure settings and mass geometries may improve identifiability but must specify GRW/CSL predictions for those actual geometries and conventional nuisance ranges, not generic claims [2].

## 59. Independent replication and compatibility

Recruit a second qualified site using independent operators, instrumentation, calibration and custody. Freeze common effect parameter and compatible exposures, record local q,A bounds and apply the rate inversion separately. If each site produces simultaneous 97.5%-coverage intervals for a common parameter (cal/stat allocations revised accordingly), union bound ensures their intersection has >=95% joint coverage without assuming independent estimation errors. More generally the intersection has coverage >=1-alpha1-alpha2. If intervals are disjoint, the shared parameter plus calibration and transfer assumptions fail on joint coverage; this is not automatic proof of misconduct or new physics. If positive effect is established at two sites, require common parameter consistency, preregistered success thresholds and independent calibration, report all sites and failures. If the target parameter differs because exposure or trigger differs, do not pool by fiat; use a prespecified model or incompatibility analysis.

A pooled average with a shared systematic error may be badly biased: doubling sites does not reduce a perfectly common ordinary phase offset. A replication plan includes independent conventional modelling review, negative controls and matched instruments, raw data hash, exact protocol and scope, and public deviation logs. No second site confirmed or actual replication performed.

## 60. Theory revision and model-family exclusions

Let predictions from a specified family $M$ be $f(m)$ contained in an independently justified prediction set (or vector of simultaneous observable intervals). If each $f(m)>U$ on the coverage event, all family members are incompatible with the measured interval. Analogously $f(m)<L$. With nuisance sets, intersect the joint predicted set, not individually favorable fitted parameters. If there is any intersection, the experiment cannot exclude the family at that level. If two ontologies give equal probability laws for all registered observables under all admissible interventions, any outcome-based decision event has the same probability under both; even infinite data cannot distinguish them without an additional observable. A null result only bounds model rates/trigger/exposure for specified settings; it cannot prove many worlds or the nonexistence of other universes. A positive result could motivate independent checks, GRW/CSL comparisons and a covariant law but does not alone establish physical ontology.

Decision tree: (i) no qualified lab/calibration/headroom: feasibility unresolved; (ii) no positive residual: report interval and permitted model class; (iii) positive residual: exclude only frozen calibrated conventional family, audit unmodelled mechanisms; (iv) positive and independently replicated: compare quantitatively registered alternatives and independently check model assumptions; (v) conventional nuisance or incompatible laboratories remain: theory underdetermined, revise triggers. No observed data currently satisfy any empirical branch.

## Lean, tests and limitations

Supporting exact statements: `identified_interval`, `interval_excludes`, `monotone_inverse_order`, `saturation_not_finite_bound`, `replication_intersection`, `incompatible_intervals`, `excluded_family`, `observationally_equivalent`, `one_gate_failure`. The analytic log inverse and quantum channel interpretation are outside the Lean scope; the finite order and interval properties are kernel-checked using a common denominator. See parent Lean source and audit. Run Lean 4.19.0 and Python 3: `lean lean/SRCMVI.lean`, `python experiments/readiness.py`, `python -m unittest discover -s tests -v`. Synthetic values cannot furnish empirical confidence bounds. An actual likelihood, comparison against mass-density dynamics, instrument-specific transfer and independent observations are unresolved.

## References

[1] Manoharan, SRCM-V, https://sci-layer.vercel.app/articles/single-reality-commit-model-v.

[2] Bassi, Lochan, Satin, Singh & Ulbricht, Models of wave-function collapse, underlying theories, and experimental tests, Rev Mod Phys 85, 471 (2013), https://doi.org/10.1103/RevModPhys.85.471.

[3] Englert, Fringe Visibility and Which-Way Information: An Inequality, https://doi.org/10.1103/PhysRevLett.77.2154.

[4] Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, https://doi.org/10.1080/01621459.1963.10500830.
