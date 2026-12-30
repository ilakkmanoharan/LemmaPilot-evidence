---
title: "Exact mixed winding-defect response of interacting Wilson bridges"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "30 December 2026"
geometry: margin=0.85in
fontsize: 10pt
colorlinks: true
---

**W6-D1.R3.H13T-H-A | v0.1 | Finite analytic results and conditional weak-coupling reduction.** Substantial ChatGPT-assisted derivation, coding and writing; manuscript-specific author verification and independent review have not been recorded. No continuum gap or literature-wide novelty claimed.

## Abstract

We establish the exact signed two-surface response, projected uniform-sector variance, and expected log-odds identities for the finite full four-dimensional Wilson action with fixed spatial endpoints. This is an analytic finite-cutoff result; it does not prove weak-coupling concentration.

## 1. Setting

Consider a finite spatial three-torus, side lengths at least three in lattice units, and a temporal slab of b steps with fixed spatial link endpoints. For definiteness the center twists form G=(Z/2)^r of order m; they are flat spatial cocycles. Set $T_p(U)=\frac{1}{2}\operatorname{Re}\operatorname{Tr} U_p$, so $|T_p|\le 1$. The Wilson bridge has density proportional to $\exp(\beta\sum_p T_p)$ relative to product Haar on the unfixed links, with endpoint plaquette factors constant. In the stationary ground-state-normalized transfer representation the endpoint-only factors cancel on conditioning. Gauge-invariant expectations can be computed using fixed representatives of the two endpoint gauge classes: independent gauge changes on their boundary slices extend to changes of integration variables preserving Haar and the action, including center signs. We use the finite neutral-first disintegration H13T-F and half-defect interpolation H13T-G, not a continuum assumption. In particular B=(X,Y*) fixes a neutral base and t indexes the possible final endpoints R_t Y*. Under the uniform twisted mixture M the conditional sector is uniform. All finite-cutoff statements are outside the null set of nonunique chosen representatives and apply to cylinders with sufficiently separated cuts.

For h in G, a middle temporal cut S_h consists of the temporal plaquettes inducing the chosen flat twist h on the suffix. Let E_v be the set of last-layer temporal plaquettes whose top spatial link changes sign under v in G. The cut and terminal layer are disjoint. The fixed spatial plaquettes at the final slice have unchanged traces because v is a flat cocycle. Let $F_h=\sum_{p\in S_h}T_p$ and $F_v^{\mathrm{end}}=\sum_{q\in E_v}T_q$. With t fixed, two parameters $s\in[0,1/2]$, $z\in[0,1]$ define the normalized full bridge
$$
d\Gamma_{h,v;s,z}^{t,B}\propto \exp\Big(\beta\sum_p T_p-2\beta s F_h-2\beta zF_v^{\mathrm{end}}\Big)dU.
$$
All coefficients multiplying T_p lie in [-beta,beta]. In particular no spatial plaquette is dropped, no temporal-link independence is assumed, and z=1 gives the bridge with changed endpoint R_(v+t)Y* at the *same* middle defect, when expectations involve only links away from the fixed terminal links. This last assertion follows directly by inserting the minus signs on the fixed top spatial links; the set E_v is precisely the flipped temporal plaquettes. No change of variables in the interior is required.

## 2. R1.H1: exact mixed-response identity

Put $A_{h,s}(t)=\mathbf{E}_{\Gamma_{h,v;s,0}^{t,B}} F_h$; it is independent of v. Differentiating a bounded observable under the compact finite Haar integral is valid by dominated convergence. For the middle observable the derivative is exactly
$$
\partial_z\mathbf{E}_{\Gamma}F_h=-2\beta\operatorname{Cov}_{\Gamma}(F_h,F_v^{\mathrm{end}}).
$$
Define the signed surface response
$$
J_{h,v;s}(t,B)=\int_0^1\sum_{p\in S_h,q\in E_v}\operatorname{Cov}_{\Gamma_{h,v;s,z}^{t,B}}(T_p,T_q)\,dz .
$$
Integration gives $A_{h,s}(t+v)-A_{h,s}(t)=-2\beta J_{h,v;s}(t,B)$. In particular, with the H13T-G score $u_{h,s}(t)=-2\beta A_{h,s}(t)$,
$$
u_{h,s}(t+v)-u_{h,s}(t)=4\beta^2 J_{h,v;s}(t,B).
$$
The two-surface sum is signed; bounding each term in absolute value is optional and may lose the decisive cancellation. Pairwise variance of a finite uniform population gives the exact, not merely upper, identity
$$
V_{h,s}(B)=\frac{8\beta^4}{m^2}\sum_{t\in G,v\in G}J_{h,v;s}(t,B)^2.
$$
With $C(B)=m\sum_{h\ne0}\int_0^{1/2}V_{h,s}(B)\,ds$, H13T-G thus gives
$$
C(B)=\frac{8\beta^4}{m}\sum_{h\ne0,t,v}\int_0^{1/2}J_{h,v;s}(t,B)^2\,ds,\qquad D(B)^2\le C(B).
$$
This is an exact finite interacting replacement for the solvable spatial-circle spectral argument. It is not an estimate uniform in beta. The variance here is over uniform t, not over the Wilson bridge. The connected covariance inside J is taken in the actual conditional, twice-defected Wilson bridge, not under the uniform sector law.

For the weaker entropy route, the half-defect symmetry gives for every pair t,t+h
$$
\log\frac{\pi(t|B)}{\pi(t+h|B)}=\int_0^{1/2}\big(u_{h,s}(t+h)-u_{h,s}(t)\big)\,ds.
$$
Consequently
$$
D(B)=4\beta^2\max_{t,h\ne0}\left|\int_0^{1/2}J_{h,h;s}(t,B)\,ds\right|.
$$
The maximum is exact because all sector pairs occur. The formula is understood as zero for the trivial group. This avoids both the Cauchy--Schwarz loss and the sum over all v. Even if the projected second moment cannot yet be proved, uniform expected signed mixed response at the scale beta^(-2) proves common overlap. The sign in the log-odds identity follows from differentiating log Z_s(t), and from Z_(1/2)(t)=Z_(1/2)(t+h) by suffix twist.

## Scope and reproducibility

See parent packet for exact rational tests and scoped Lean declarations. No physical continuum estimate, formalized full bridge theorem, or independent mathematical review is claimed.

## References

1. K. G. Wilson, Confinement of quarks, Phys. Rev. D 10, 2445 (1974), doi:10.1103/PhysRevD.10.2445.
2. K. Osterwalder and E. Seiler, Gauge field theories on a lattice, Ann. Phys. 110, 440--471 (1978), doi:10.1016/0003-4916(78)90039-8.
3. P. Rebeschini and R. van Handel, Comparison Theorems for Gibbs Measures, arXiv:1308.4117 (standard Dobrushin comparison; not a novelty claim).
4. I. Manoharan, finite neutral-first disintegration, [H13T-F #111](https://github.com/ilakkmanoharan/YangMillsResearch/pull/111); half-defect projected variance, [H13T-G #115](https://github.com/ilakkmanoharan/YangMillsResearch/pull/115); neutral-bridge damping, [H13T-H #118](https://github.com/ilakkmanoharan/YangMillsResearch/pull/118). Owner research dependencies, not independent confirmation.
5. I. Manoharan, weighted innovation Gram contraction and average-overlap coercivity, W6-E1 (owner research, actual physical hypothesis open).
