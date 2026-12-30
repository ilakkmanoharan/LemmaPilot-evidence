---
title: "Two-boundary Wilson cross-ratios and neutral innovation contraction"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "30 December 2026"
---

**W6-D1.R3.H13T-I-A / W6-E1.R1 follow-on | v0.1 | Finite analytic results and explicit physical conditions.** Substantial OpenAI ChatGPT-assisted derivation, coding and writing. Manuscript-specific critical human and independent mathematical review not recorded. No novelty-wide, physical weak-coupling, or continuum mass-gap claim.

## Abstract

For the actual finite stationary SU(2) Wilson transfer, we derive a rectangular endpoint log cross-ratio as a connected response between the first and last temporal layers. Simultaneous order-two twists reduce this identity to twice the posterior log odds, providing an alternative to the middle-cut projected covariance criterion. On the neutral orbit kernel the same identity holds with an annealed center sector. A gauge-interior quotient block comparison yields an explicit conditional boundary damping criterion; its linkwise evaluation gives a uniform cutoff transfer contraction for bounded strong coupling and polynomial spatial volume at fixed positive physical time. A rectangular cross-ratio bound implies stationary minorization and a centered L2 contraction (including the genuine neutral innovation spaces), independently of average charged overlap. We separate the unproved physical weak-coupling conditions, the stronger projected second moment and the continuum reconstruction. No result here assumes or proves the sought continuum gap.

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

## 6. R3.H1 (I5): independent neutral contraction from rectangular response

Write E_- for the number of changed initial spatial links (at most E). Each changed initial temporal plaquette difference in F_- has site oscillation at most 4 per free block and depends on at most three free blocks. Use four for convenience. Comparing the terminal boundary y,y' while holding the bottom convex interpolation s fixed, the block comparison yields
$$
|\mathbf{E}_{s,1}F_- -\mathbf{E}_{s,0}F_-|\le 16 E_- q^\ell/(1-q).
$$
Here the comparison is between the actual two fixed terminal endpoints (the corners z=0,1) and the common bottom interpolation; the direct boundary perturbation bound uses the full row including fixed top blocks. Integrate the derivative of log Z with respect to s. Uniformly in the four endpoints the absolute log cross-ratio is bounded by
$$
\epsilon=16\beta E q^\ell/(1-q).
$$
The separation ell can be taken over all bottom free supports and all terminal fixed links; with single-link blocks it is at least b-1 (each adjacent link changes the upper time coordinate by at most one). A more conservative b-2 also suffices. For a winding twist E_- may be replaced by seam cardinality; the pointwise posterior log odds is at most half of that cross-ratio bound. In particular for single links, beta<=beta_0<1/18, b=ceil(t/a), fixed positive physical t and E polynomial in 1/a, epsilon tends to zero.

The following analytic argument converts this cross-ratio bound directly to a transfer operator result, without using any W6-D1 common-mass assumption. With c=exp(-epsilon), the cross-product inequality reads $k(x,y)k(x',y')\ge c k(x,y')k(x',y)$. Integrate both x',y' with respect to the stationary probability. The two marginals of k are one by Markov normalization and stationarity. It follows that $k(x,y)\ge c$ (almost everywhere is sufficient). Conversely the reverse inequality gives $k(x,y)\le e^\epsilon$. For c<1 the kernel R=(k-c)/(1-c) is nonnegative and has both marginals one. Jensen and stationarity give $\|Rf\|_2\le\|f\|_2$. For centered f the constant term cancels, so
$$
\|P^bf\|_2\le(1-e^{-\epsilon})\|f\|_2,\qquad
\kappa=1-(1-e^{-\epsilon})^2.
$$
When epsilon=0 the kernel is one and centered transfer is zero. This is an actual finite strong-coupling squared-norm contraction of the complete centered space, hence of the neutral subspace, not a proof at physical increasing beta. At fixed lattice finite beta there is always a crude finite cross-ratio estimate from bounded action, but it generally diverges under physical scaling; it is not needed for the strong-coupling limit.

The neutral innovation spaces can be constructed without an assumed physical mixing inequality: use any ordered partition of the spatial links into N finite blocks. For stage i let the sigma algebra be generated by all gauge- and center-invariant Borel functions of the links in the union of the first i blocks. Include the final full invariant configuration (i=N), so the complete neutral L2 space is recovered. These nested sigma algebras give orthogonal differences of conditional expectations and a centered decomposition of any neutral f (orthogonal projection theorem). The global norm bound applies to the entire spaces, not only sampled observables. Writing r=1-exp(-epsilon), diagonal and cross Gram bounds both at most r^2 follow from Cauchy--Schwarz. With unit weights their rows are at most N r^2. For any polynomial N and the restricted scaling above, N r^2 tends to zero, proving the actual W6-E1 row criterion in this regime (or use the direct neutral contraction without row decomposition). No claim that neutral block contraction follows from average charged overlap is made.

## 7. Neutral-only cross-ratio and the true physical bottleneck

For a weaker *target specific to W6-E1*, use the neutral orbit kernel $k_b^0(x,y)=m^{-1}\sum_g k_b(x,R_g y)$. It has both marginals one, is independently center invariant and acts on neutral observables exactly as the original transfer. The same rectangular interpolation for its unnormalized sum defines a joint bridge with a latent sector g. For each g fix bottom x,x' and top R_g y,R_g y'; integrate the same convex boundary interpolation and sum over g with equal prior weights. The mixed derivative is the covariance of bottom and top difference observables in this annealed joint law. In particular it decomposes into the expected conditional covariance plus the covariance of the conditional means over g. One must control this second term too; ignoring it is not valid. A uniform bound on the absolute log cross-ratio of k^0 alone gives the minorization, squared-norm gap and W6-E1 neutral contraction by Section 6; a bound on the full kernel is not required for that conclusion.

The uniform physical weak-coupling goal for W6-E1 is therefore cutoff- and volume-uniform control of this *neutral* rectangular log cross-ratio, or a different genuine neutral contraction estimate. This is independent of the averaged signed charged response condition in Section 2. Averaged unsigned/absolute rectangular response alone is not enough for operator-norm contraction. To see this, on two states take stationary weights (1-u,u), $0<u<1/2$, and T=(1-u)I+uPi, Pi the stationary averaging operator. The kernel is positive: diagonal entries $1+u$ and $(1-u)/u+u$, off-diagonal entries u. The centered eigenvalue 1-u tends to one. Under four independent stationary endpoints the cross-ratio is zero unless x differs from x' and y differs from y'; that event has probability $4u^2(1-u)^2$. Its magnitude is $\log((1+u)((1-u)/u+u)/u^2)=O(\log(1/u))$, so the expected absolute log cross-ratio tends to zero while the gap vanishes. This example is synthetic, not Wilson. It explains why a stronger uniform, weighted or operator-level neutral estimate is needed.

For the physical charged response, a uniform first-moment bound K on beta^2 E_M max |L_h| yields common overlap alpha>=exp(-2K) as in H13T-G. If independently the actual neutral transfer has uniform kappa>0, W6-E1 #52 gives conditional loss at least alpha*kappa/(1+kappa+2 sqrt(kappa(1-alpha))) for alpha<1, with the full-common-mass case handled separately. Together with the neutral loss this gives a conditional cutoff energy estimate under the positive stationary transfer assumptions. The strong-coupling result above does not satisfy the actual asymptotically weak-coupling continuum trajectory. Continuum existence, gauge-invariant reconstruction and required infinite-volume uniformity are separate open obligations.

## 8. Evidence, limitation and next steps

The exact endpoint/covariance identities are finite analytic; the block criterion and linkwise strong-coupling estimate are rigorously derived above. The finite weighted-kernel Lean declarations target the cross-product-to-minorization argument, Jensen's squared-mean inequality, stationary L2 contraction, centered residual contraction, and scalar twist doubling. The continuous Haar differentiation, gauge quotient, coupling comparison, physical beta(a) and continuum construction are not certified by these finite declarations. See checker receipt for actual results. Exact rational regressions use synthetic positive matrices, orbit-doubling identities, and hypercubic link incidence; no physical Wilson samples or weak-coupling estimates are claimed.

Priority: prove the expected signed charged response via multiscale control at beta(a) increasing; independently prove the neutral orbit response uniformly or an operator-level alternative; prove stronger projected C or required likelihood estimates; test renormalized-energy covariance estimates for modified bridge measures. No unproved physical statement is an eligible solved upstream submission.

## References

1. K. G. Wilson, Confinement of quarks, Phys. Rev. D 10, 2445 (1974), doi:10.1103/PhysRevD.10.2445.
2. K. Osterwalder and E. Seiler, Gauge field theories on a lattice, Ann. Phys. 110, 440--471 (1978), doi:10.1016/0003-4916(78)90039-8.
3. P. Rebeschini and R. van Handel, Comparison Theorems for Gibbs Measures, arXiv:1308.4117 (block comparison background; no novelty claim for that method).
4. I. Manoharan, H13T [#92](https://github.com/ilakkmanoharan/YangMillsResearch/pull/92), H13T-F [#111](https://github.com/ilakkmanoharan/YangMillsResearch/pull/111), H13T-G [#115](https://github.com/ilakkmanoharan/YangMillsResearch/pull/115), H13T-H-A [#121](https://github.com/ilakkmanoharan/YangMillsResearch/pull/121), H13T-I [#124](https://github.com/ilakkmanoharan/YangMillsResearch/pull/124); open owner research.
5. I. Manoharan, W6-E1 [#10](https://github.com/ilakkmanoharan/YangMillsResearch/pull/10), refined conditional two-budget bound [#52](https://github.com/ilakkmanoharan/YangMillsResearch/pull/52), v0.2 scalar audit; owner research, not independent validation.
