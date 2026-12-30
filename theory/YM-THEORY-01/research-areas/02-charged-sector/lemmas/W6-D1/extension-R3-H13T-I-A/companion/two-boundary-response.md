---
title: "Exact two-boundary winding posterior response"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "30 December 2026"
---

**W6-D1.R3.H13T-I-A / W6-E1.R1 follow-on | v0.1 | Finite analytic results and explicit physical conditions.** Substantial OpenAI ChatGPT-assisted derivation, coding and writing. Manuscript-specific critical human and independent mathematical review not recorded. No novelty-wide, physical weak-coupling, or continuum mass-gap claim.

## Abstract

We derive the full-slab boundary log cross-ratio, exact signed winding posterior log-odds and square-moment comparison. The weak-coupling response remains open.

## 1. Setting and independent predecessors

Use a nondegenerate periodic three-dimensional spatial lattice, side lengths at least three, with E positively oriented spatial links. On a temporal slab of b steps (b at least 3), fix endpoint spatial link configurations x,y. Write $T_p=\operatorname{Re}\operatorname{Tr}(U_p)/2$; $|T_p|\le1$. Let Z(x,y) be the unnormalized positive slab kernel integrating every free link with normalized product Haar and action beta times the sum of all temporal/spatial plaquette traces. Endpoint-only spatial weights, including half-weights in the transfer convention, can be included in Z. H13T constructs the positive ground-state normalization $k_b(x,y)=Z(x,y)/(\lambda^b h(x)h(y))$ relative to stationary probability $\mu=h^2 dx$ (normalize h), equivalently the corresponding gauge quotient. Normalizing constants or endpoint factors cancel from rectangular cross-ratios. We require this established finite stationary transfer setting, gauge invariance at each endpoint and simultaneous center-twist invariance. The finite group $G=(\mathbb{Z}/2)^r$ acts by flat center cocycles; the ground state and stationary measure are center invariant.

H13T-H-A #121 supplies the middle-defect score and projected variance criterion. H13T-I #124 is a distinct finite neutral-bridge midpoint occupation approach. We do not duplicate the latter or assume its good-midpoint probability is uniform in physical scaling. The present batch addresses the five H13T-I objectives of signed response, spatial block comparison and independent W6-E1 contraction. W6-E1 #10 and #52 define the neutral squared-norm contraction and the conditional charged-overlap consequence (use the v0.2 exact scalar receipt of #52).

## 2. R1.H1 (I3): exact two-boundary cross-ratio

Fix four endpoint representatives x,x',y,y'. For each temporal plaquette adjacent to the initial boundary, let $\Delta_p^-=T_p(x')-T_p(x)$, evaluating both on the same free links; analogously define $\Delta_q^+=T_q(y')-T_q(y)$ on the last temporal layer. The layers are disjoint and each such term depends on at most three free links. Unchanged terms vanish. Set $F_-=\sum_p\Delta_p^-$ and $F_+=\sum_q\Delta_q^+$. Each difference is in [-2,2]. Endpoint-only spatial weights can be interpolated or omitted: mixed derivatives of their logarithms vanish.

For s,z in [0,1] let $\Gamma_{s,z}$ have density proportional to the full Wilson weight with exponent modified by $\beta sF_-+\beta zF_+$. This is the actual finite conditional bridge with interpolated boundary action; at the four corners it is exactly the four endpoint kernels up to separable factors. Every interpolated temporal term is a convex combination of two normalized plaquette traces; all spatial interactions are retained. Differentiate the compact finite integral, justified by boundedness at fixed finite lattice and beta:
$$
\partial_s\partial_z\log Z(s,z)=\beta^2\operatorname{Cov}_{\Gamma_{s,z}}(F_-,F_+).
$$
The fundamental theorem of calculus twice gives
$$
\log\frac{k_b(x,y)k_b(x',y')}{k_b(x',y)k_b(x,y')}=
\beta^2\int_0^1\int_0^1\operatorname{Cov}_{\Gamma_{s,z}}(F_-,F_+)\,dz\,ds.
$$
This identity is exact for any beta and finite nondegenerate geometry in the stated setting. It is invariant under choices of endpoint gauge representatives because the four kernel values are. The intermediate convex combination is a legitimate positive modified bridge, not asserted to be an unmodified Wilson measure or a gauge quotient with independent endpoint representatives at intermediate s. Gauge transformations at free interior vertices preserve it.

Take a center involution h and choose x'=R_h x, y'=R_h y. Flat twists change signs of exactly the temporal plaquettes on the corresponding first and last boundary seams; write $S_h^-,S_h^+$ and $A_h^-=\sum_{p\in S_h^-}T_p$, $A_h^+=\sum_{q\in S_h^+}T_q$. Thus $F_-=-2A_h^-$, $F_+=-2A_h^+$. Simultaneous invariance gives $k_b(x',y')=k_b(x,y)$ and $k_b(x',y)=k_b(x,y')$. Define
$$
L_h(x,y)=\int_0^1\int_0^1\sum_{p\in S_h^-,q\in S_h^+}
\operatorname{Cov}_{\Gamma_{s,z}}(T_p,T_q)\,dz\,ds.
$$
Then
$$
\log\frac{k_b(x,y)}{k_b(x,R_h y)}=2\beta^2 L_h(x,y).
$$
In the H13T-F neutral-first disintegration B=(X,Y*), the posterior sector weights are proportional to $k_b(X,R_t Y^*)$; the ground state is invariant and the group acts transitively on the fiber. Consequently, with maximum over t,h (h=0 giving zero),
$$
D_a(B)=2\beta(a)^2\max_{t,h}|L_h(X,R_tY^*)|.
$$
This is an alternative exact I3 reduction with the first and last temporal layers separated by the full slab instead of half of it. It is not a new estimate of the physical response by itself. No absolute values are taken inside the double surface sum or the two integrals. In particular a cutoff-uniform bound on $\beta(a)^2\mathbf{E}_M\max_{t,h}|L_h|$ proves uniform expected log-odds and hence common overlap by H13T-G, without uniform bounds on individual fibers.

## 3. R1.H2 (I4): second moments and what they do not imply

For fixed B define $l_t=\log\pi(t|B)$ and uniform-sector variance. Pairwise finite variance gives
$$
\operatorname{Var}_{U}(l_t)=\frac{2\beta^4}{m^2}\sum_{t,h}L_h(X,R_tY^*)^2,
$$
and $\operatorname{Var}_{U}(l_t)\le D^2/4$ by the elementary range bound; $D^2\le2m\operatorname{Var}_{U}(l_t)$ by comparing the maximum and minimum squared centered deviations. Thus average squared log-odds and the averaged squared signed boundary responses are equivalent up to constants for fixed m. This is an alternative stronger posterior moment objective, not an implication that the earlier middle-cut projected score variance C has been bounded: cancellations over interpolation parameters can hide a large instantaneous variance. For the original I4 criterion use H13T-H-A's exact formula and the block estimate below. A second moment of D alone does not control all exponential or inverse-likelihood moments; an exponential tail would be an additional result.

## Verification and scope

See parent packet for exact finite weighted-kernel Lean declarations and rational regression. The continuous Wilson bridge and physical weak-coupling estimates are not fully formalized. No journal acceptance or independent review claimed.

## References

1. K. G. Wilson, Confinement of quarks, Phys. Rev. D 10, 2445 (1974), doi:10.1103/PhysRevD.10.2445.
2. K. Osterwalder and E. Seiler, Gauge field theories on a lattice, Ann. Phys. 110, 440--471 (1978), doi:10.1016/0003-4916(78)90039-8.
3. P. Rebeschini and R. van Handel, Comparison Theorems for Gibbs Measures, arXiv:1308.4117 (block comparison background; no novelty claim for that method).
4. I. Manoharan, H13T [#92](https://github.com/ilakkmanoharan/YangMillsResearch/pull/92), H13T-F [#111](https://github.com/ilakkmanoharan/YangMillsResearch/pull/111), H13T-G [#115](https://github.com/ilakkmanoharan/YangMillsResearch/pull/115), H13T-H-A [#121](https://github.com/ilakkmanoharan/YangMillsResearch/pull/121), H13T-I [#124](https://github.com/ilakkmanoharan/YangMillsResearch/pull/124); open owner research.
5. I. Manoharan, W6-E1 [#10](https://github.com/ilakkmanoharan/YangMillsResearch/pull/10), refined conditional two-budget bound [#52](https://github.com/ilakkmanoharan/YangMillsResearch/pull/52), v0.2 scalar audit; owner research, not independent validation.
