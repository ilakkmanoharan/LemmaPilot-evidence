---
title: "Gauge-interior quotient block comparison for interacting Wilson bridges"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "30 December 2026"
---

**W6-D1.R3.H13T-I-A / W6-E1.R1 follow-on | v0.1 | Finite analytic results and explicit physical conditions.** Substantial OpenAI ChatGPT-assisted derivation, coding and writing. Manuscript-specific critical human and independent mathematical review not recorded. No novelty-wide, physical weak-coupling, or continuum mass-gap claim.

## Abstract

We give a gauge-interior invariant disjoint block construction, finite comparison and connected covariance estimates under a block row criterion; single-link evaluation proves strong-coupling bounds. No weak-coupling contraction is assumed or established.

## 1. Setting and independent predecessors

Use a nondegenerate periodic three-dimensional spatial lattice, side lengths at least three, with E positively oriented spatial links. On a temporal slab of b steps (b at least 3), fix endpoint spatial link configurations x,y. Write $T_p=\operatorname{Re}\operatorname{Tr}(U_p)/2$; $|T_p|\le1$. Let Z(x,y) be the unnormalized positive slab kernel integrating every free link with normalized product Haar and action beta times the sum of all temporal/spatial plaquette traces. Endpoint-only spatial weights, including half-weights in the transfer convention, can be included in Z. H13T constructs the positive ground-state normalization $k_b(x,y)=Z(x,y)/(\lambda^b h(x)h(y))$ relative to stationary probability $\mu=h^2 dx$ (normalize h), equivalently the corresponding gauge quotient. Normalizing constants or endpoint factors cancel from rectangular cross-ratios. We require this established finite stationary transfer setting, gauge invariance at each endpoint and simultaneous center-twist invariance. The finite group $G=(\mathbb{Z}/2)^r$ acts by flat center cocycles; the ground state and stationary measure are center invariant.

H13T-H-A #121 supplies the middle-defect score and projected variance criterion. H13T-I #124 is a distinct finite neutral-bridge midpoint occupation approach. We do not duplicate the latter or assume its good-midpoint probability is uniform in physical scaling. The present batch addresses the five H13T-I objectives of signed response, spatial block comparison and independent W6-E1 contraction. W6-E1 #10 and #52 define the neutral squared-norm contraction and the conditional charged-overlap consequence (use the v0.2 exact scalar receipt of #52).

## 4. R2.H1 (I1): gauge-interior quotient block comparison

Partition the finite free links into disjoint nonempty blocks. For each block use the subgroup of gauge transformations at vertices all of whose incident links are free and lie in that block. Such transformations act only on that block, leave the interpolated action invariant and preserve product Haar. The quotient of each block by this compact internal gauge group is a compact measurable state space. Pushing forward the product Haar factors gives a product reference measure on the block quotients; the Gibbs density descends. Gauge-invariant plaquette traces and the boundary difference terms are functions on these quotients (only interior gauge invariance is needed). Changes of representatives in another block do not affect the conditional law on a block quotient. This is a genuine gauge-interior invariant block construction; it does not assume that all boundary gauge constraints factorize.

For blocks A,B let n_AB be the number of plaquettes meeting both. Allow fixed boundary link sets as additional external blocks. For a change in B, the oscillation in the logarithm of the unnormalized conditional density of A is at most $4\beta n_{AB}$, since only crossing plaquette terms change and each original or interpolated plaquette term is bounded by one in absolute value. For positive densities whose unnormalized log-ratio has oscillation R, interpolate the logs; the derivative of an event probability is a covariance with that log difference, bounded by R/4 (condition on the event and complement, using p(1-p)<=1/4). Hence TV<=R/4. Also the normalized density ratio is at least exp(-R), giving TV<=1-exp(-R). Both survive pushforward to the quotient. Let $c_{AB}$ be the supremum actual block conditional TV influence for allowed interpolations, for distinct A,B, and zero on the diagonal. Valid explicit bounds on these coefficients are
$$
c_{AB}\le\min\{\beta n_{AB},1-e^{-4\beta n_{AB}}\}.
$$
For zero n use coefficient zero. The inequalities hold at arbitrary beta; the explicit row sum need not be below one. A sharper true coefficient, rather than the worst-case formula, can be used.

Assume the total row sum including relevant fixed external blocks is at most q<1, uniformly for every bridge in the interpolation. Couple two block-random-scan Gibbs samplers using maximal coupling of the block conditional densities on their quotient; a measurable coupling is constructed from the common-density part and independent residuals. The marginal Gibbs laws are invariant. For free blocks the mismatch probabilities obey $d_A(n+1)\le(1-1/N)d_A(n)+(\sum_B c_{AB}d_B(n)+b_A)/N$, where N is the number of free blocks and b_A bounds direct conditional TV perturbation. Iterating the nonnegative recursion (row sum at most 1-(1-q)/N) gives the limiting deviation bound $D b$, with $D=\sum_{k\ge0}C^k$ for the free block influence matrix C. For any bounded real f, telescope changes of coordinates and take the limit:
$$
|\mathbf{E}f-\mathbf{E}'f|\le\sum_A\delta_A(f)(D b)_A
$$
where delta_A is the oscillation of f upon varying A. For changed fixed terminal blocks, b_A is at most the sum of c_AB to those blocks. Nonnegative path expansion and full rows bounded by q give $(Db)_A\le q^{\ell_A}/(1-q)$, where ell_A is the minimum graph distance to the changed boundary (zero bound when unreachable). This supplies a conditional all-beta *criterion*, not a proof that the quotient blocks have a uniform row margin at increasing beta. Large blocks can increase n_AB and shorten graph separation; neither effect may be ignored.

For single links in a nondegenerate 4D lattice each link lies in at most six plaquettes with at most three other links, so $q=18\beta$ is an explicit upper row sum, with fixed boundary links included. This specializes to a genuine strong-coupling result.

## 5. R2.H2 (I2/I4): connected covariance and renormalized scale

Perturb an interpolated bridge by epsilon times T_Q. The one-block TV change is at most |epsilon|/2 for blocks meeting Q and zero otherwise. Differentiating the expectation of T_P and applying the comparison theorem gives
$$
|\operatorname{Cov}(T_P,T_Q)|\le\sum_{A\cap P\ne\varnothing,B\cap Q\ne\varnothing}D_{AB}
\le16q^{d(P,Q)}/(1-q).
$$
Only blocks of free links are counted; at most four each. This is uniform across the twice-defected bridges, including genuine interacting spatial plaquettes, if the stated block condition holds. In particular it holds at 18 beta<1. For normalized energy proxy $\mathcal{E}_p=\beta(1-T_p)/a^4$ (bare, not assumed to be a renormalized continuum operator), the exact identity is
$$
\operatorname{Cov}(\mathcal{E}_p,\mathcal{E}_q)=\beta^2a^{-8}\operatorname{Cov}(T_p,T_q).
$$
At positive physical separation using linkwise q bounded strictly below one, the right-hand bound tends to zero faster than any power of a, for polynomial volume. At physical weak coupling this estimate fails; neither the existence of a renormalized energy field nor its anomalous scaling has been proved. For flat sheets each of cardinality O(a^(-2)), the exact boundary response has beta^2 times L equal to a^8 times the signed integrated sum of energy-proxy covariances. A uniform energy-proxy covariance bound at physical separation would more than suffice; even a uniform O(a^(-4)) bound suffices by absolute summation. The required bound is in the modified conditional bridge (or an appropriate averaged signed sum), not just the unconditioned Wilson ensemble. These are sufficient scaling targets, not measured or proven physical estimates.

For the original projected middle-defect covariance C of H13T-H-A, compare terminal sectors at fixed middle interpolation. Every plaquette conditional mean in middle cut S_h has sector oscillation at most $w=\min(2,8q^\ell/(1-q))$, where ell is the minimum distance of its free blocks to changed terminal blocks. The same path bound therefore gives
$$
C(B)\le (m\beta^2w^2/2)\sum_{h\ne0}|S_h|^2.
$$
At bounded strong coupling, b of order 1/a, polynomial seam sizes and bounded m, this tends to zero uniformly in B. For growing beta or arbitrary growing volumes the requisite new block or signed-covariance bounds remain open.

## Verification and scope

See parent packet for exact finite weighted-kernel Lean declarations and rational regression. The continuous Wilson bridge and physical weak-coupling estimates are not fully formalized. No journal acceptance or independent review claimed.

## References

1. K. G. Wilson, Confinement of quarks, Phys. Rev. D 10, 2445 (1974), doi:10.1103/PhysRevD.10.2445.
2. K. Osterwalder and E. Seiler, Gauge field theories on a lattice, Ann. Phys. 110, 440--471 (1978), doi:10.1016/0003-4916(78)90039-8.
3. P. Rebeschini and R. van Handel, Comparison Theorems for Gibbs Measures, arXiv:1308.4117 (block comparison background; no novelty claim for that method).
4. I. Manoharan, H13T [#92](https://github.com/ilakkmanoharan/YangMillsResearch/pull/92), H13T-F [#111](https://github.com/ilakkmanoharan/YangMillsResearch/pull/111), H13T-G [#115](https://github.com/ilakkmanoharan/YangMillsResearch/pull/115), H13T-H-A [#121](https://github.com/ilakkmanoharan/YangMillsResearch/pull/121), H13T-I [#124](https://github.com/ilakkmanoharan/YangMillsResearch/pull/124); open owner research.
5. I. Manoharan, W6-E1 [#10](https://github.com/ilakkmanoharan/YangMillsResearch/pull/10), refined conditional two-budget bound [#52](https://github.com/ilakkmanoharan/YangMillsResearch/pull/52), v0.2 scalar audit; owner research, not independent validation.
