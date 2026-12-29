---
title: "Common-prefix conditional mixture entropy by hidden-complement coupling"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.88in
fontsize: 11pt
---

**W6-D1.R3.H7.R1.H1.** Substantive analytic proof component, not kernel-verified; part of a single scholarly parent record.

## Claim and derivation

Let $M=P,Q$ have positive continuous normalized densities $f_M(z,x,w)$ on a finite compact product with a common product probability reference $\lambda_z\otimes\lambda_x\otimes\lambda_w$. Define
$$f_M(z)=\int f_M(z,x,w)\,d\lambda_xd\lambda_w,$$
$$g_M(z,w)=\int f_M(z,x,w)d\lambda_x.$$
The hidden-complement law at the prefix is $g_M(z,w)d\lambda_w/f_M(z)$ and the full-complement kernel has density $k_M(x\mid z,w)=f_M(z,x,w)/g_M(z,w)$. Both are well-defined for every prefix. Integrating the conditional kernel over its corresponding complement law produces $M_i(dx\mid z)$ with density $\int f_M(z,x,w)d\lambda_w/f_M(z)$.

Let $\pi_z$ have the two hidden-complement laws as marginals. On the common space with reference measure $\pi_z(du,dv)d\lambda_x$, define densities $k_P(x\mid z,u)$ and $k_Q(x\mid z,v)$. By direct integration their joint KL is $\int D(K_P(\cdot\mid z,u)\|K_Q(\cdot\mid z,v))d\pi_z$. Project to $x$. For each $x$, normalize the positive weight $k_Q(x\mid z,v)d\pi_z$ by its integral $q(x)$. The ratio of the two projected densities is the expectation of $k_P/k_Q$ under this normalized weight. Convexity of $t\log t$ and integration against $q(x)d\lambda_x$ give
$$D(P_i\|Q_i)\le\int D(K_P\|K_Q)d\pi_z.$$
This proves the bound without needing a common hidden-complement distribution in the two original laws. The measurable product coupling is always available. The bound is generally not an equality.

## Counterexample to a fixed-complement substitution

For two spins $x,w\in\{-1,1\}$, set $P(x,w)\propto e^{Jxw}$, with $J\ne0$. The empty-prefix law of $x$ is uniform by sign symmetry. At fixed $w=1$ the conditional probability of $x=1$ is $e^J/(e^J+e^{-J})\ne1/2$. Thus using a fixed-rest kernel at an arbitrary prefix is incorrect, even for a simple finite Gibbs law. If $P=Q$, a diagonal coupling compares the same complement and yields zero; independent complement draws need not yield zero. Consequently existence of a product coupling alone is not evidence of a useful quantitative bound.

## Evidence and scope

The finite discrete analog in the parent packet checks positive random tables, prefix mixtures, coupling marginal identities and entropy inequalities, plus this counterexample. The named Lean candidate `WilsonReveal.weighted_cost_le` is only order bookkeeping for finite nonnegative weighted sums, not the measure-theoretic argument. No Lean compiler/axiom verdict is available. Independent scientific review and novelty assessment remain incomplete. See the parent batch for the Wilson application. Standard foundation: Cover and Thomas, *Elements of Information Theory*, 2nd ed., Ch. 2 ([publisher](https://www.wiley-vch.de/en/areas-interest/computing-computer-sciences/computer-science-17cs/information-technologies-17cs3/elements-of-information-theory-978-0-471-24195-9)).
