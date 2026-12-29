---
title: "Adaptive common-history entropy budgets for Wilson endpoint laws"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
---
**W6-D1.R3.H6.R2.H1.** Conditional chain companion to the H6 parent and R1.H1; analytic implication only, no kernel verdict. One scholarly record.

## Statement and assumptions
Let $\nu_h,\nu_g$ be probability laws on a common finite product/history space with initial distributions, common dominating one-step kernels, common measurable endpoint map $E$ and finite relative entropy. Require the SAME history value in both conditional kernels at each step, and $E_*\nu_h=Q_h,E_*\nu_g=Q_g$ exactly. The final residual kernel may differ; keep its expected relative entropy $R$. Write $I$ for initial relative entropy. At each step assume the finite fixed-rest SU(2) heat-bath laws have parameters $a=ru,b=sv$, with unit directions arbitrary at zero.

Let $b(r,s)$ be the minimum of $(s-r)^2/2$ and $15(s/r-1-\log(s/r))/4$ when both radii are positive; otherwise use the first term. Put $w=s\min(1,r)\|u-v\|^2/2$. Then
$$D(Q_h\|Q_g)\le I+R+E_{\nu_h}\sum_j[b(r_j,s_j)+w_j].$$

## Proof
R1.H1 gives the radial Bregman bound by comparison with Hessians of $x^2/2$ and $-(15/4)\log x$. H4 gives the exact angular term $sA(r)(1-u\cdot v)$. Differentiation and symmetry give $A(0)=0$, $0\le A'(r)\le1$ and $A(r)\le1$, so $A(r)\le\min(1,r)$. The chord identity bounds the angular term by $w$. The log likelihood ratio of a full history is the sum of its initial, conditional and residual log ratios; iterated conditional expectation under $\nu_h$ makes their means the same-history KL terms. The endpoint pushforward likelihood is a conditional expectation of the path likelihood under $\nu_g$; Jensen for convex $x\log x$ yields the inequality. In particular, residual entropy is not dropped. The local law is NOT the conditional of every arbitrary partial path history.

## Good/bad gate
For $G_j=\{r_j,s_j>0,\ |s_j/r_j-1|\le\epsilon\}$, $0<\epsilon<1$, the expected radial sum is at most
$$\frac{15}{8(1-\epsilon)^2}E\sum_j 1_{G_j}(s_j/r_j-1)^2+\frac{1}{2} E\sum_j 1_{G_j^c}(s_j-r_j)^2.$$
The first integrand is defined as zero off the good set, even when $r_j=0$. If $J=O(1/\ell)$ and the per-step expected weighted terms and angular term are $O(\ell)$, the chain budget is uniformly bounded when $I+R$ is bounded. Neither the common physical Wilson endpoint representation nor actual uniform budgets are proved; small-radius histories cannot be discarded. No independent neutral contraction or continuum reconstruction follows.

## Traceability
Dependency: [H6 R1.H1](https://github.com/ilakkmanoharan/YangMillsResearch/pull/65), [H5](https://github.com/ilakkmanoharan/YangMillsResearch/pull/64), [H4](https://github.com/ilakkmanoharan/YangMillsResearch/pull/59). The parent paper integrates this separately reviewable conditional implication; no duplicate DOI or independent novelty claim. AI-assisted proof and writing; independent review pending. No official registered target, kernel or axiom verdict.
