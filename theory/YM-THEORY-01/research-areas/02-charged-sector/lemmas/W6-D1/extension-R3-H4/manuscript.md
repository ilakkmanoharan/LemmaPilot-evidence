---
title: "A directional staple budget for finite SU(2) Wilson heat-bath histories"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{3em}
---
**YM-THEORY-01 / W6-D1.R3.H4-v0.1.** Parent integration manuscript. Conditional analytic extension with scoped, unexecuted scalar Lean candidates. No continuum existence or mass-gap result.

## Abstract
We isolate the angular contribution to relative entropy between two actual finite single-link SU(2) Wilson heat-bath conditionals. At equal staple radius the exact cost is proportional to the radius rather than its square. A finite history chain then gives a sufficient quadratic angular and radial budget provided that its endpoint pushforwards are the physical twist laws and the conditional residual is accounted for. An antipodal staple pair shows that no uniform worst-pair bound at increasing staple radius can follow from the local formula alone. The Wilson transfer endpoint matching and uniform actual-path control remain open.

## 1. Local reduction (R3.H4.R1)

On a finite nondegenerate hypercubic lattice, fix all links other than the selected link $U$. Identify $SU(2)$ with the unit quaternions $S^3$ and normalized Haar measure $\sigma$. Each adjacent oriented staple contributes a unit quaternion $v_i$ (conjugate as needed so the trace term is the dot product). The conditional law under the Wilson weight with coupling $\beta\ge0$ is
$$p_a(dx)=\exp(a\cdot x-\psi(\|a\|))\,\sigma(dx),\quad a=\beta\sum_{i=1}^{2(d-1)}v_i,$$
with $\psi(r)=\log Z(r)$ and
$$Z(r)=\frac2\pi\int_{-1}^{1}e^{rt}\sqrt{1-t^2}\,dt.$$
Possible prescribed real plaquette sign factors can be incorporated in the staple vectors. This is a fixed-rest conditional, not automatically a history-conditioned marginal. Write $r=\|a\|$, $s=\|b\|$, $a=ru$, $b=sv$, $c=u\cdot v$ with arbitrary unit direction at zero radius. Put $A(r)=\psi'(r)$.

**H1 (local direction/radius split).** The exact Kullback-Leibler divergence is
$$D(p_a\|p_b)=\psi(s)-\psi(r)-A(r)(s-r)+A(r)s(1-c).$$
The radial term is nonnegative and at most $(s-r)^2/2$; the angular term is nonnegative and at most $s(1-c)=s\|u-v\|^2/2$. At $r=s$, the radial term vanishes. The Hellinger affinity is $Z(\|a+b\|/2)/\sqrt{Z(r)Z(s)}$. See the self-contained local companion for derivations, zero-radius conventions and the antipodal example. This standard exponential-family structure is not asserted to be a new probability theorem.

## 2. Chain and scaling criterion (R3.H4.R2)

Let $\nu_h,\nu_g$ be path laws on a common finite history space with initial law and conditional transition factors of the local form above (all parameters evaluated at the SAME prior history); permit a separate terminal residual kernel. Suppose a shared measurable endpoint map $E$ has $E_*\nu_h=Q_h$ and $E_*\nu_g=Q_g$, the required twist endpoint laws. Under finite entropy and these exact assumptions, the KL chain rule and data processing give
$$D(Q_h\|Q_g)\le D(\nu_h^{(0)}\|\nu_g^{(0)})+R_{hg}$$
$$\quad+\frac12 E_{\nu_h}\sum_j[(s_j-r_j)^2+s_j\|u_j-v_j\|^2],$$
where $R_{hg}$ is the expected residual conditional KL. The second companion proves this statement and the mixture consequence $D(M\|Q_g)\le m^{-1}\sum_hD(Q_h\|Q_g)$ for $M=m^{-1}\sum_hQ_h$. No relation between heat-bath sweep time and positive Wilson transfer time is assumed or inferred.

For an illustrative sufficient condition on lattice spacing $\ell$, let $J\le B/\ell$, $|r_j-s_j|\le C_r\ell$, $\|u_j-v_j\|\le C_u\ell$ and $s_j\le 2(d-1)\beta(\ell)$. The displayed sum is at most
$$\tfrac{B}{2}\ell[C_r^2+2(d-1)\beta(\ell)C_u^2].$$
This tends to zero if $\ell\beta(\ell)\to0$, but only if those same-history controls and exact endpoint representation hold. Uniform initial and residual costs would then yield a uniform entropy budget. W6-E1 remains an independent neutral contraction obligation. No physical running-coupling estimate is proved here.

## 3. Failure mode and next decisive physical step

For the two local laws $a=ru$ and $b=-ru$, $D(p_a\|p_b)=2rA(r)$, and $A(r)\to1$ as $r\to\infty$ by concentration on spherical caps. Thus the cost of the worst pair diverges. This abstract local boundary/staple comparison is not evidence that actual center-twist endpoint laws contain these pairs with nonnegligible probability. Conversely the directional bound does not show that their angular differences are small. Next obtain an actual disintegration or explicitly coupled bridge of the physical endpoint measure with control of its initial, radial, angular and remaining conditional information; account for the gauge quotient without silently dropping residual variables.

## 4. Evidence, limitations and reproduction

Six Python tests passed. Twelve independent one-dimensional quadrature comparisons to Bessel evaluation had maximum absolute log-normalizer error $1.87\times10^{-14}$ and mean error $6.33\times10^{-15}$. The deterministic 1,152 triple grid, 7,161 exact rational scalar cases, and all results are in `evidence/synthetic.json`. These are synthetic numerical checks, not gauge-ensemble data and not a proof. The three scalar Lean declarations in `formal/StapleBudget.lean` are unexecuted; no kernel or axiom verdict. See matrix and exact reproduction commands. Neither full KL theorem is formalized.

## References and disclosure

- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10, 2445 (1974), [DOI](https://doi.org/10.1103/PhysRevD.10.2445).
- M. Creutz, *Monte Carlo study of quantized SU(2) gauge theory*, Phys. Rev. D 21, 2308 (1980), [DOI](https://doi.org/10.1103/PhysRevD.21.2308).
- A. Banerjee et al., *Clustering with Bregman Divergences*, JMLR 6, 1705-1749 (2005), [article](https://www.jmlr.org/papers/v6/banerjee05b.html). General exponential-family/Bregman context.
- [W6-D1 original](https://github.com/ilakkmanoharan/YangMillsResearch/pull/11); [R2.H3 prior overlap obstruction](https://github.com/ilakkmanoharan/YangMillsResearch/pull/50).

Research direction by Ilakkuvaselvi Manoharan; substantial AI-assisted derivation, experiment and writing. Independent novelty and manuscript-specific human review are not established. Draft CC BY 4.0 manuscript. No official registered proof target, external publication receipt, DOI, or continuum mass-gap claim.
