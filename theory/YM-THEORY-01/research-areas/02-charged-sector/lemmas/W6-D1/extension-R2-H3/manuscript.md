---
title: "A sharp binary-overlap entropy obstruction for Wilson separator budgets"
author: "Ilakkuvaselvi Manoharan — AI-assisted research draft"
date: "29 December 2026"
geometry: margin=0.85in
fontsize: 11pt
---

**ID:** YM-THEORY-01 / W6-D1.R2.H3 (new restricted extension)  
**Version:** 0.1. Analytical proof, conditional Wilson application; not a mass-gap proof.

## Abstract
For two mutually absolutely continuous probability laws, the sum of reverse relative entropies from their equal mixture bounds the common mass sharply. The extremizers are balanced binary laws. This supplies a quantitative necessary condition for the conditional likelihood budgets in W6-D1: a sign-separating endpoint statistic forces the sum of log-oscillation budgets to diverge. Applied to the previously documented fixed-coupling rectangular Wilson family, the result rules out a uniform full-information bound on that family, conditional on the earlier correlation and variance estimates. It does not settle isotropic weak-coupling scaling.

## 1. Exact two-law inequality (R2.H3a)
Let $P,Q$ be probability laws with positive densities relative to $M=(P+Q)/2$. Write $L=dP/dM$, $R=dQ/dM$, so $L+R=2$ almost surely, and set $t=\min(L,R)\in(0,1]$. The common mass is $\alpha=E_M t=1-\|P-Q\|_{TV}$. Define $D_\Sigma=D(M\|P)+D(M\|Q)$, using the extended nonnegative relative entropies.

**Theorem.** $D_\Sigma\ge -\log(\alpha(2-\alpha))$, equivalently $\alpha\ge1-\sqrt{1-e^{-D_\Sigma}}$.

**Proof.** Pointwise $LR=t(2-t)$. Thus $D_\Sigma=E_M[-\log t-\log(2-t)]$. The function $f(t)=-\log t-\log(2-t)$ has second derivative $t^{-2}+(2-t)^{-2}>0$. Jensen gives the bound when the entropy is finite; the infinite case is immediate. Rearranging the quadratic and using $0\le\alpha\le1$ yields the inverse formula. For $u\in(0,1/2]$, take $P=(1-u,u)$ and $Q=(u,1-u)$ on two points. Then $M=(1/2,1/2)$, $t=2u$ everywhere, $\alpha=2u$ and equality holds. This improves the earlier generic two-law product bound $\alpha\ge e^{-D_\Sigma}/2$. The underlying convexity and binary testing principles are elementary; no novelty outside this research application is asserted.

## 2. A separator obstruction (R2.H3b)
Let $A$ be an observable event with $P(A^c)\le\varepsilon$, $Q(A)\le\varepsilon$, $0<\varepsilon<1/2$. Splitting the integral of the minimum density over $A,A^c$ gives $\alpha\le Q(A)+P(A^c)\le2\varepsilon$. Since $x(2-x)$ is increasing on $[0,1]$,

$$D_\Sigma\ge -\log(4\varepsilon(1-\varepsilon)).$$

Consider any finite filtration from trivial to full endpoint information, likelihood martingales $L_{g,j}$, and increments $r_{g,j}=L_{g,j}/L_{g,j-1}$, for $g=P,Q$. If conditional $\log r_{g,j}$ has deterministic essential width $\delta_{g,j}$, then $E_M[r_{g,j}|\mathcal F_{j-1}]=1$. At each history the log-mgf $h(s)=\log E[e^{s\log r}|\mathcal F_{j-1}]$ has $h(0)=h(1)=0$, $h''\le\delta^2/4$. Taylor's integral formula gives $-h'(0)\le\delta^2/8$. The chain identity and conditional expectation now imply

$$\sum_{g,j}\delta_{g,j}^2\ge 8D_\Sigma\ge 8\log\frac{1}{4\varepsilon(1-\varepsilon)}.$$

A uniform bound cannot hold for all endpoint information on a family with $\varepsilon\to0$. A coarser filtration must include the residual if it is to establish the full joint likelihood estimate. Likewise, for $p>0$, Jensen implies $\sum_g\log E_M[L_g^{-p}]\ge pD_\Sigma$; uniform inverse moments fail on the same family.

## 3. Conditional application to the actual rectangular Wilson family
The prior public midpoint obstruction archive derives, for its finite SU(2) Wilson ground-transfer history at fixed $0<\beta<1/28$, winding length $L$ and integer time $b\ge1$, a winding average $Y$ over $N$ parallel transverse lines. It records $E_P Y\ge c_*>0$ and $\operatorname{Var}_P(Y)\le K_0/N$ with constants independent of $N$; the terminal central twist sends $Y$ to $-Y$. We use these as explicit hypotheses, not as newly checked claims. Chebyshev on $A=\{Y>0\}$ gives both errors at most $\varepsilon_N=K_0/(Nc_*^2)$. For sufficiently large $N$, the displayed estimate grows as $8\log N-O(1)$. This rules out unrestricted transverse-volume uniformity for the W6-D1 full likelihood condition on precisely this rectangular family, even if a coarser observation admits a bounded budget. It does not concern an isotropic continuum sequence at running coupling. Any assertion of such a continuum obstruction would need independent uniform constants in that regime.

## 4. Formal and computational scope
The Lean module targets scalar real algebra: binary likelihood factorization, monotonic quadratic, partition bound and sharp two-point product. The logarithm/Jensen, conditional probabilistic chain, and Wilson application remain analytical. The exact finite rational regression enumerates synthetic probability pairs and partition events; it is not data from an apparatus or a numerical Wilson simulation. See evidence status and exact checker receipt, if obtained. W6-E1 neutral contraction [existing public PR 10](https://github.com/ilakkmanoharan/YangMillsResearch/pull/10) remains a separate OPEN dependency; no combined charged-gap theorem follows here.

## References and disclosure
- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10, 2445 (1974), [DOI](https://doi.org/10.1103/PhysRevD.10.2445).
- [W6-D1 source and existing finite-cutoff reduction](https://github.com/ilakkmanoharan/YangMillsResearch/pull/11).
- [Prior midpoint free-energy obstruction, pinned source](https://github.com/ilakkmanoharan/YangMillsResearch/blob/c8dd5090a0e385959261521daaaac94c2faee022/theory/YM-THEORY-01/research-areas/01-labels-and-affinity/lemmas/YM-MIDPOINT-OBSTRUCTION/packet/manuscript.md).

Research direction by Ilakkuvaselvi Manoharan; substantial AI-assisted derivation and writing. Independent mathematical and manuscript-specific author review not recorded. No official registered target, DOI, external acceptance, novel physical claim or continuum mass-gap proof asserted. CC BY 4.0 for this manuscript.
