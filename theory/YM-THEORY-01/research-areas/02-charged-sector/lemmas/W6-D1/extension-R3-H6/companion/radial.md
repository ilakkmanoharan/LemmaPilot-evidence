---
title: "Relative-radius entropy control for SU(2) staple conditionals"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---
**W6-D1.R3.H6.R1.H1.** Analytic companion; finite fixed-environment heat-bath law only. No kernel verification of this measure-theoretic theorem.

## Statement
Let $\sigma$ be normalized Haar on $SU(2)\cong S^3$. For fixed direction $u\in S^3$, write $Z(r)=\int e^{r u\cdot x}\,d\sigma(x)$, $\psi(r)=\log Z(r)$, and $p_{ru}=e^{ru\cdot x-\psi(r)}\sigma$, for $r\ge0$. Then for $r>0$,
$$0\le\psi''(r)\le\min\{1,15/(4r^2)\}.$$
Consequently, for $r,s>0$, the radial Bregman cost obeys
$$0\le B_\psi(s,r)\le\min\{(s-r)^2/2,\tfrac{15}4(s/r-1-\log(s/r))\}.$$
The first bound also holds at zero radius. For $|s/r-1|\le\epsilon<1$ the second is at most $15(s/r-1)^2/[8(1-\epsilon)^2]$.

## Proof
The first-coordinate projection $T=u\cdot x$ has density proportional to $\sqrt{1-t^2}$ on $[-1,1]$. Under the tilted law put $Y=1-T$. Its density on $[0,2]$ is proportional to $e^{-ry}y^{1/2}(2-y)^{1/2}$. Let $G$ be Gamma with shape $3/2$, rate $r>0$, and let $w(y)=\sqrt{(2-y)_+}$. The density of $Y$ relative to $G$ is $w/E_G w$, where the denominator is strictly positive. For independent $G$-distributed $X,X'$, an increasing $f$ and decreasing $w$ satisfy
$$2\operatorname{Cov}_G(f,w)=E[(f(X)-f(X'))(w(X)-w(X'))]\le0.$$
Take $f(y)=y^2$. All integrals are finite; hence $E Y^2\le E_G X^2= (3/2)(5/2)/r^2$ (two integrations by parts of the gamma density). Differentiation under the bounded sphere-coordinate integral gives $\psi''(r)=\operatorname{Var}(T)=\operatorname{Var}(Y)\le E Y^2$. Also $\operatorname{Var}(T)\le1$. This establishes the first claim.

For any twice differentiable convex function, its Bregman remainder from $r$ to $s$ equals $(s-r)^2\int_0^1(1-t)\psi''(r+t(s-r))dt$. Bounds by the Hessians of $x^2/2$ and $-(15/4)\log x$ establish both expressions for positive $r,s$. This works for either radial order. Taylor's integral remainder for $f(q)=q-1-\log q$ about $q=1$ gives $f(q)\le(q-1)^2/[2(1-\epsilon)^2]$ when $|q-1|\le\epsilon<1$. At zero radius only the uniform quadratic estimate is asserted.

## Interpretation
The earlier constant-curvature budget from W6-D1.R3.H4 penalizes absolute scaled staple variation. For large positive staple radii, the relative-radius remainder above is independent of their common magnitude. It does not bound the angular cost, the probability of near-zero radii, or the physical path law. Gamma comparison is standard monotone-likelihood reweighting, not a claim of novelty in probability theory. The companion and the parent constitute a single coherent scholarly record; no second DOI is claimed.

## Provenance
Complementary H5 vector-segment envelope: https://github.com/ilakkmanoharan/YangMillsResearch/pull/64. Prior directional reduction: [directional staple entropy and path budget](https://github.com/ilakkmanoharan/YangMillsResearch/pull/59). Gauge-action context: Wilson, Phys. Rev. D 10, 2445 (1974), doi:10.1103/PhysRevD.10.2445. Research direction by Ilakkuvaselvi Manoharan; substantial AI assistance in proof and manuscript. Independent scientific review and Lean verification not recorded.
