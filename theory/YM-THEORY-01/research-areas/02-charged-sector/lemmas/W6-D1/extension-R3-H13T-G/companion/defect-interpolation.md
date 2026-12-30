---
title: "Exact half-defect interpolation and projected plaquette covariance"
author: "Ilakkuvaselvi Manoharan — Independent researcher; ORCID 0009-0008-8073-5416; AI-assisted research"
---

## R2.H1 (G4). Exact finite SU(2) interpolation

Use the stationary Wilson slab with normalized path law nu, endpoint variables (B,T) of H13T-F and order-two central suffix twist A_h at any time cut j. This changes only affected temporal plaquette signs and preserves Haar measure, spatial weights and invariant ground-state boundary factors. Thus A_h is an involution, fixes B, and translates T by h. The log density defect is H=-2 beta sum of normalized temporal plaquette traces on the cut set S_hj. The exact tilted law nu_s=e^(sH) nu/Z_s has nu_0=nu and nu_1=(A_h)_*nu; H composed with A_h equals -H. The ground-state path construction makes Z_1=1. Direct change of variables gives Z_s=Z_(1-s) and nu_(1-s)=(A_h)_*nu_s. In particular at s=1/2 the affected plaquette couplings are zero and the tilted law is invariant under A_h.

Let W_s(B,t)=pi_0(B,t) times E_nu[exp(sH)|B,t]. The conditional posterior under nu_s is W_s divided by sum_t W_s, with the B marginal adjusted by the sum and Z_s. Boundedness of H permits differentiation under conditional integrals, for a common almost-everywhere version (analytic in s; positive weights). Define mu_s(B,t)=E_nu_s[H|B,t] and v_s(B,t)=Var_nu_s(H|B,t). For a pair t,ht put F_s=log(W_s(B,t)/W_s(B,ht)). Then

$$F_s'=\mu_s(B,t)-\mu_s(B,ht),\quad F_s''=v_s(B,t)-v_s(B,ht).$$

Both identities are exact conditional bridge statements, not claims of independent plaquettes. Midpoint symmetry implies F_(1/2)=0 and mu_(1/2)(B,ht)=-mu_(1/2)(B,t). Consequently

$$\log\frac{\pi_0(B,t)}{\pi_0(B,ht)}
=-\int_0^{1/2}[\mu_s(B,t)-\mu_s(B,ht)]\,ds.$$

The same identity holds from any cut j. Midpoint conditional means need not vanish: only their pairwise antisymmetry is automatic. Taylor with integral remainder gives a second useful formula,

$$F_0=-\mu_{1/2}(B,t)+\int_0^{1/2}s[v_s(B,t)-v_s(B,ht)]\,ds.$$

This exposes a concrete seam-deleted conditional mean plus conditional variance difference. No equality between a global twisted partition function and these fiber ratios is assumed.

## R2.H2 (G2/G3). Projected mean covariance bound

At each h,j,s,B define V=Var_U(mu_s(B,T)), where U is the uniform law on sectors, not the posterior of nu_s. The row contrast squared is bounded by twice the sum of squares relative to the uniform mean, at most 2m V. Cauchy-Schwarz in s on [0,1/2] implies F_0 squared <=m integral V ds. Since all sector pairs are represented by h, the posterior oscillation satisfies for any deterministic chosen cut j(h)

$$D(B)^2\leq m\sum_{h\ne e}\int_0^{1/2}V_{h,j(h),s}(B)\,ds=:C(B).$$

This integrates against the actual neutral marginal mu of the original and all twisted endpoint laws, not the generally different intermediate neutral marginal. Thus a uniform bound on E_mu C is sufficient for a uniform expected-entropy/common-overlap bound. For any lambda>0, exp(pD)<=exp(p squared/(4 lambda)) exp(lambda C), so uniform exponential integrability of C suffices for all fixed p if one lambda is available. Markov also gives the finite physical tail P(D>s)<=E C/s squared for s>0.

For the normalized traces T_e, write z_e(t)=E_nu_s[T_e|B,t]. Then

$$V=4\beta^2\sum_{e,f\in S_{h,j}}\mathrm{Cov}_U(z_e,z_f).$$

This is the variance of projected seam means and discards sector-neutral contributions identically; it is not the unconditional plaquette covariance. Negative cross terms cannot be replaced by their absolute values without potentially losing the required cancellation. The analogous conditional variance v_s is the sum of actual bridge plaquette covariances weighted by 4 beta squared. An explicit sufficient physical estimate is bounded E_mu C, or exponential integrability as above, uniformly in cutoff and volume.

## R2.H3. Temporal cut choice and limits

Because the left side of the half-interpolation identity is identical for all cuts j, one may choose any cut or average the signed projected differences across disjoint temporal blocks before applying Cauchy-Schwarz. At finite cutoff both formulas exactly retain the full residual sector. Orthogonality of raw mean-one cut scores from H13T-A does NOT imply orthogonality of the tilted conditional defect means: these come from different interpolated bridge laws. No 1/b covariance gain is asserted. The trivial range of H still gives D<=2 beta d_max; the displayed projected covariance is a sharper research target, not an already volume-uniform estimate. In particular the H13T-E flat-endpoint obstructions do not establish a typical-fiber tail, and global vortex free energy does not identify the needed posterior.

## Scope and references

The involution and derivatives are finite Wilson analytic statements conditional on the H13T slab and F disintegration. Finite rational tilted fiber tests check symmetry and the half-defect log identity, plus numerical projected covariance checks; these are synthetic and not SU(2) data. The scalar contrast declaration passed [Lean audit](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52696665623/job/163086001028); the conditional bridge is not formalized. The 3+1 dimensional weak-coupling rare-fiber tail and mean covariance bound remain open.

Wilson (1974), Confinement of quarks, [DOI](https://doi.org/10.1103/PhysRevD.10.2445). Kovacs and Tomboulis (2000), Computation of the Vortex Free Energy in SU(2) Gauge Theory, [arXiv](https://arxiv.org/abs/hep-lat/0002004), related global flux observable, not a conditional fiber proof. W6-D1 [PR 11](https://github.com/ilakkmanoharan/YangMillsResearch/pull/11); H13T-E [PR 108](https://github.com/ilakkmanoharan/YangMillsResearch/pull/108); H13T-F [PR 111](https://github.com/ilakkmanoharan/YangMillsResearch/pull/111). AI-assisted derivation and writing; independent review not recorded.
