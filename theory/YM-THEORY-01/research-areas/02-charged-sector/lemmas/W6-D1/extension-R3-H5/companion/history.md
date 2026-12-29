---
title: "A good/bad staple-event budget for common finite histories"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
---
**W6-D1.R3.H5.R2.H1.** Modular chain component, dependent on R1.H1. One scholarly record with the parent; conditional analytic proof only.

For one link in a nondegenerate finite hypercubic SU(2) Wilson lattice, $k=2(d-1)$ adjacent staples are oriented signed unit quaternions. At a common prior history let $a=\beta\sum_{i=1}^k v_i$, $b=\beta\sum_{i=1}^k w_i$ be the parameters of the two full-complement conditional kernels. Define $S=\sum_i\|v_i-w_i\|$. Then $S\le2k$ and $\|a-b\|\le\beta S$. For unit quaternion triples, writing $uvw-u'v'w'$ as $(u-u')vw+u'(v-v')w+u'v'(w-w')$ bounds its norm by the sum of the three differences, since unit multiplication preserves norm. Inversion of unit quaternions preserves distances. With signs $\epsilon,\epsilon'\in\{-1,1\}$, use the triangle inequality and $|\epsilon-\epsilon'|$ to include sign changes. The staple mismatch therefore has actual finite-link geometric meaning; it is not a freely chosen scalar.

Assume $\beta>0,c>0$. Let $G$ be the event $\min_{0\le t\le1}\|a+t(b-a)\|\ge c\beta$; $\|a\|-\beta S\ge c\beta$ suffices. R1.H1 yields
$$D(p_a\|p_b)\le\frac{\beta S^2}{2c}\,1_G
       +\frac{\beta^2 S^2}{8}\,1_{G^c}.$$
The segment lower bound cannot be replaced by endpoint radii alone: antipodal large endpoint vectors cross zero. The global bound remains valid on bad histories, including cancellation. At $\beta=0$ both local laws equal Haar, so their conditional cost is zero.

## Conditional finite path consequence

Let two path laws factor on one common measurable history space, with finite initial KL $I$, $J$ actual conditional factors as above evaluated at identical histories, and optional residual conditional kernel of expected KL $R$. Require mutual absolute continuity and finite entropy, and a common measurable endpoint pushforward realizing the intended physical $Q_h,Q_g$. Integrating the factor log likelihood under the first path law yields the initial, expected sum of step KL and residual KL. Conditional Jensen gives endpoint data processing. Substituting the local inequality and $S^2\le4k^2$ on bad events gives
$$D(Q_h\|Q_g)\le I+R+\frac{\beta}{2c}E_h\sum_j S_j^2 1_{G_j}
        +\frac{\beta^2 k^2}{2}\sum_j P_h(G_j^c).$$
If $J\le B/\ell$, $S_j\le C\ell$ on $G_j$, and $\sum_j P_h(G_j^c)\le K/\beta^2$, the step cost is bounded by $BC^2\ell\beta/(2c)+k^2 K/2$. Uniformly bounded initial/residual and $\ell\beta$ supply a uniform expected budget, conditional on all assumptions. Convexity provides the same mixture control as in R3.H4 for finite twist group averages.

## Unresolved step

No proof that conditional histories for true physical twist endpoints factor into full-complement single-link heat-bath kernels is supplied. Gibbs sweep time cannot simply replace transfer time. The bad event probability bound, actual staple perturbation estimate, final gauge residual, and continuity across volumes/spacings remain separate hypotheses. Neither the synthetic checks nor the real scalar Lean candidates establish these physical assumptions. No registered target or official submission; no continuum gap claim. See the [preceding directional path reduction](https://github.com/ilakkmanoharan/YangMillsResearch/pull/59) and the parent's reproduction note.
