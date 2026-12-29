---
title: "From staple entropy to a conditional endpoint-mixture budget"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
---
**W6-D1.R3.H4.R2.H1.** Modular chain reduction and conditional scaling criterion of W6-D1.R3.H4-v0.1. Physical representation assumption remains open.

## Statement

Let two path laws $\nu_h,\nu_g$ factor on a common finite history space as initial law plus $J$ conditional kernels and an optional residual kernel. Assume common dominating kernels, mutual absolute continuity and finite KL, so the chain rule applies. At each fixed identical history $z_{<j}$ suppose the two conditional kernels are $p_{a_j(z_{<j})}$ and $p_{b_j(z_{<j})}$ on $SU(2)$, with densities $p_a(dx)=e^{a\cdot x-\psi(\|a\|)}\sigma(dx)$. Set $a_j=r_ju_j$, $b_j=s_jv_j$, unit directions arbitrary at zero radius. Let $E$ be a common measurable endpoint map whose pushforwards are precisely $Q_h,Q_g$. Then
$$D(Q_h\|Q_g)\le D(\nu_h^{(0)}\|\nu_g^{(0)})+R_{hg}$$
$$\quad+\tfrac12 E_{\nu_h}\sum_{j=1}^J[(s_j-r_j)^2+s_j\|u_j-v_j\|^2],$$
where $R_{hg}$ is the expected residual-kernel KL (zero only if absent or identical). For finite twist group size $m$, $M=m^{-1}\sum_h Q_h$, so $D(M\|Q_g)\le m^{-1}\sum_hD(Q_h\|Q_g)$.

## Proof and why the condition matters

Write the log Radon-Nikodym likelihood on a complete history as the sum of initial, step and residual log likelihoods. Integrating under $\nu_h$, conditional expectation converts each stage into the KL between two kernels evaluated at the SAME prior history, rather than at independently sampled histories. The local companion's exact split plus $0\le\psi''\le1$ and $0\le A=\psi'\le1$ bounds its radial and angular contributions. Sum and retain the residual term. KL cannot increase under the shared endpoint map: the likelihood of the pushforward is conditional expectation of the full likelihood given $E$, and convexity of $x\log x$ gives the claim by conditional Jensen. The convexity of $D(\cdot\|Q_g)$ in its first argument follows by the same pointwise convexity for densities relative to $Q_g$. This proves the mixture inequality.

## Example of a sufficient scaling criterion

At spacing $\ell>0$, suppose uniformly at relevant histories that $J\le B/\ell$, $|r_j-s_j|\le C_r\ell$, $\|u_j-v_j\|\le C_u\ell$ and $s_j\le 2(d-1)\beta(\ell)$ (the finite Wilson staple triangle bound). Then
$$\tfrac12 E\sum_j[(s_j-r_j)^2+s_j\|u_j-v_j\|^2]\le$$
$$\tfrac{B}{2}\ell[C_r^2+2(d-1)\beta(\ell) C_u^2].$$
If $\ell\beta(\ell)\to0$, this part goes to zero. With uniformly bounded initial and residual terms over $h,g,\ell$ and allowed volumes, this supplies the W6-D1 expected entropy budget; the earlier overlap reduction and independent W6-E1 contraction are still required. The assumption of radial variation $O(\ell)$ is on the scaled staple radius, not merely unscaled staple size.

## What is not proved

A deterministic sweep of single-link Gibbs updates has these local transitions, but its law generally is not the physical transfer-endpoint joint law under a central twist. Likewise conditional laws of a joint Gibbs field given a partial history need not be single-link full-complement conditionals. Both facts prevent silently substituting Markov-chain simulation time for Wilson transfer time. The actual shared endpoint relation, correct gauge quotient, same-history angular/radial estimates, and residual budget need an independent proof. A worst-pair antipodal bound cannot prove these estimates. No unconditional gap result, official target, accepted Lean result or empirical Wilson data. See local theorem companion and [W6-D1 earlier finite-cutoff reduction](https://github.com/ilakkmanoharan/YangMillsResearch/pull/11). AI-assisted conditional analytic draft; independent review not yet recorded.
