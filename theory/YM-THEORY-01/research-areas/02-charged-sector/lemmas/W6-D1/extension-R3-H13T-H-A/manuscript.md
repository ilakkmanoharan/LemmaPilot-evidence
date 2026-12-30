---
title: "Separated winding-defect response in interacting four-dimensional Wilson bridges"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "30 December 2026"
geometry: margin=0.85in
fontsize: 10pt
colorlinks: true
---

**W6-D1.R3.H13T-H-A | v0.1 | Finite analytic results and conditional weak-coupling reduction.** Substantial ChatGPT-assisted derivation, coding and writing; manuscript-specific author verification and independent review have not been recorded. No continuum gap or literature-wide novelty claimed.

## Abstract

We express the projected cut-score variance of the finite stationary SU(2) Wilson bridge through a mixed connected plaquette correlation between a middle temporal cut and a terminal winding seam. This identity retains the spatial plaquette interactions and permits signed cancellation before estimation. A standard linkwise Dobrushin comparison, applied to the actual signed Wilson interpolation, gives explicit spatial covariance decay and a pointwise score bound when 18 beta is less than one. This is a strong-coupling theorem, not the physical weak-coupling limit. We derive two exact physical-scale sufficient conditions (second moment and weaker expected log-odds) and connect average common overlap to the independent W6-E1 weighted innovation contraction. The uniform weak-coupling covariance estimate remains open.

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

## 3. R2.H1: spatial covariance and boundary damping at strong coupling

On the link interaction graph join distinct links sharing a plaquette. Let $n_{ij}$ count shared plaquettes and $C_{ij}=\beta n_{ij}$ for distinct links. In a nondegenerate 4D lattice each link belongs to at most six plaquettes, each with three other links, hence the full row sum is at most $q=18\beta$. This includes links held fixed at the boundary. Signs and interpolation coefficients do not increase it.

For a single-link Gibbs specification, changing link j changes the log unnormalized density of i by a function of oscillation at most $4\beta n_{ij}$. For any two normalized exponential densities whose log unnormalized ratio has oscillation R, interpolate linearly between the logs. The derivative of any event probability is a covariance of its indicator with the log difference, bounded in absolute value by R/4: condition on the event and its complement and use p(1-p)<=1/4. Integration and supremum over events give TV<=R/4. Thus every influence is bounded by C_ij, uniformly in the two interpolations and endpoints.

Assume q<1. Restrict C to free links and write $\mathcal{D}=\sum_{k\ge0}C^k$. For two boundary conditions or local specifications with TV perturbations b_i, coupled random-scan single-link heat baths yield
$$
d_i(n+1)\le (1-1/N)d_i(n)+N^{-1}\left(\sum_j C_{ij}d_j(n)+b_i\right),
$$
where N is the number of free links and d_i is their disagreement probability. Start from any coupling of the two Gibbs measures; each marginal is invariant under its own Gibbs sampler. Continuous positive Haar densities admit a measurable maximal coupling via the common-density part (the leftover product coupling may be used). The nonnegative recursion has row sum at most 1-(1-q)/N<1 and hence its transient term decays to zero; iteration gives a limiting upper bound $\limsup_n d_i(n)\le(\mathcal{D} b)_i$. For any real function f with site oscillations delta_i(f), a coordinatewise telescoping change gives $|\mathbf{E} f-\widetilde{\mathbf{E}}f|\le\sum_i\delta_i(f)(\mathcal{D} b)_i$. This is the finite single-site Dobrushin comparison; the derivation above establishes precisely the version used here.

Perturb the interpolated bridge by $\epsilon T_Q$. Its specification perturbation at i in Q is at most |epsilon|/2 using the same oscillation argument, and zero off Q. The derivative of E T_P at epsilon=0 is Cov(T_P,T_Q); each free coordinate in P has oscillation at most two. Consequently, for plaquettes P,Q,
$$
|\operatorname{Cov}_{\Gamma}(T_P,T_Q)|\le\sum_{i\in P,j\in Q}\mathcal{D}_{ij}\le\frac{16q^{d(P,Q)}}{1-q}.
$$
Only free links are summed; d is the minimum free-link graph distance (if no finite path the bound is zero). The latter estimate follows from (C^k)_ij=0 for k<d and every row sum of C^k at most q^k. The trivial covariance bound one may also be used. This is actual spatial *and* temporal covariance decay in the interacting four-dimensional bridge, but only in the specified strong-coupling regime.

An independent boundary comparison is sharper for a large terminal sheet. Change any endpoint sector while holding the initial boundary fixed. For free links, b_i is at most the sum of C_ij over changed terminal links. A path from i to that boundary has at least l steps if its link-graph distance is l. All rows including boundary links have sum at most q, so $(\mathcal{D} b)_i\le q^l/(1-q)$ by the nonnegative path expansion (zero if unreachable). Let ell be the minimum such distance from any free link of the middle surfaces to any changed terminal link, using the entire terminal boundary if preferred. For each middle plaquette, oscillation of its conditional expectation over all sectors is at most
$$
w=\min\{2,8q^\ell/(1-q)\}.
$$
Unlike the connected covariance under Gamma, covariance over sector t need not decay with spatial separation: the sector is global. But it is bounded by w^2/4 for each pair of plaquette conditional means by Cauchy--Schwarz and the variance bound for a variable of width w. The score oscillation is at most $2\beta |S_h|w$, so
$$
V_{h,s}(B)\le\beta^2|S_h|^2w^2,\qquad C(B)\le\frac{m\beta^2w^2}{2}\sum_{h\ne0}|S_h|^2.
$$
This inequality is pointwise in B and s in its respective scope, for arbitrary spatial plaquette interactions with bounded signed Wilson coefficients and 18 beta<1.

## 4. R2.H2: scales, limitations and the physical H3 criterion

At fixed physical temporal thickness, choose a middle cut, so ell grows at least linearly with b~1/a (link-graph steps change the upper time coordinate by at most one). For bounded rank and polynomial seam sizes in 1/a, if beta<=beta_0<1/18, the bound in Section 3 tends to zero exponentially in 1/a against polynomial factors; it is uniform for a down to zero in this restricted regime, with constants depending on beta_0, physical geometry and seam size coefficients. It is not uniform over arbitrary growing physical volumes at fixed thickness. The physical Wilson continuum trajectory has increasing beta(a), so the q criterion **fails**. This is a restriction of the method, not a disproof of the mass gap.

The exact H3 second-moment target reduces to
$$
\sup_a\frac{8\beta(a)^4}{m}
\sum_{h\ne0,t,v}\int_0^{1/2}\mathbf{E}_M[J_{h,v;s}(t,B)^2]\,ds<\infty.
$$
There is equality with the requested projected covariance target at every a. A weaker target sufficient for average overlap is
$$
\sup_a\beta(a)^2\mathbf{E}_M\max_{t,h\ne0}\left|\int_0^{1/2}J_{h,h;s}(t,B)\,ds\right|<\infty.
$$
Both retain cancellations, and neither is proved for the weak-coupling 3+1D theory. For fixed rank a sufficient stronger pointwise bound is |J|<=K/beta^2, uniform in the parameters and required volumes. For flat sheets of order a^(-2) plaquettes each at positive physical separation, a uniform connected plaquette bound of order a^4/beta^2 would suffice by absolute summation, while an ordinary decay bound with no a-dependent amplitude generally would not. This is a power-counting target, not a Wilson estimate; signed summation could require much less. Crucially the bound must apply in the twice-defected bridge, not merely in the unconditioned ensemble. For rare fibers, suitable first/second moments of the signed sums replace a pointwise bound. No perturbative expansion, Monte Carlo extrapolation, or unproved clustering assumption has been used to assert H3.

## 5. R3.H1: conditional integration with W6-E1

If E_M C<=K then E_M D<=sqrt(K). The common overlap of twisted endpoint laws satisfies alpha>=exp(-E_M D)>=exp(-sqrt(K)) by H13T-G. The weaker response target in Section 4, bounded by K_1, gives alpha>=exp(-4K_1) directly. Independently, W6-E1 requires the weighted innovation Gram row criterion with uniform kappa>0, implying the neutral contraction ||Th||^2<=|Eh|^2+(1-kappa)Var(h) for invariant h, T=P^b. Its average-overlap theorem gives for centered normalized f in every nontrivial character sector
$$
1-\Vert Tf\Vert^2\ge\frac{\alpha\kappa}{4+\alpha}.
$$
Using monotonicity in alpha and the neutral estimate, orthogonal character decomposition gives the uniform *conditional* squared-norm gap delta = kappa exp(-sqrt(K))/(4+exp(-sqrt(K))) (or replace sqrt(K) by 4K_1). Under the positive transfer assumptions the spectral theorem gives physical energy at least -log(1-delta)/(2ab) away from constants. This requires the actual independent W6-E1 neutral estimate, the required physical volumes, and the actual weak-coupling overlap. Neither is discharged by strong-coupling comparison. Continuum existence/reconstruction is a further distinct obligation, and deterministic conditional likelihood budget bounds in the original W6-D1 are not established by an average overlap alone.

## 6. Evidence, limitations and next work

The finite analytic arguments establish R1 and R2.H1, plus R2.H2 restricted strong-coupling scaling and R3.H1 as a conditional implication. The Lean file targets scalar/finite-list algebra only; see the exact checker status. The synthetic exact rational test uses finite positive weights and rational comparison matrices (not four-dimensional physical measurements); no weak-coupling Wilson simulation or measured evidence is claimed. A literature novelty and manuscript-specific author review are required before journal submission. The key new research question is whether a gauge-invariant block comparison, renormalized energy observable or reflection-positive multiscale argument controls the mixed connected response in twice-defected bridges at physical separation without assuming the sought gap. Also independently establish W6-E1 on actual innovation subspaces.

## References

1. K. G. Wilson, Confinement of quarks, Phys. Rev. D 10, 2445 (1974), doi:10.1103/PhysRevD.10.2445.
2. K. Osterwalder and E. Seiler, Gauge field theories on a lattice, Ann. Phys. 110, 440--471 (1978), doi:10.1016/0003-4916(78)90039-8.
3. P. Rebeschini and R. van Handel, Comparison Theorems for Gibbs Measures, arXiv:1308.4117 (standard Dobrushin comparison; not a novelty claim).
4. I. Manoharan, finite neutral-first disintegration, [H13T-F #111](https://github.com/ilakkmanoharan/YangMillsResearch/pull/111); half-defect projected variance, [H13T-G #115](https://github.com/ilakkmanoharan/YangMillsResearch/pull/115); neutral-bridge damping, [H13T-H #118](https://github.com/ilakkmanoharan/YangMillsResearch/pull/118). Owner research dependencies, not independent confirmation.
5. I. Manoharan, weighted innovation Gram contraction and average-overlap coercivity, W6-E1 (owner research, actual physical hypothesis open).
