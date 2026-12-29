---
title: "A sharp conditional spectral-window certificate for a finite-energy probe"
author: "Ilakkuvaselvi Manoharan (research direction; AI-assisted derivation)"
date: "December 29, 2026"
geometry: margin=0.86in
fontsize: 10pt
colorlinks: true
linkcolor: blue
---
**Research ID:** W6-54.R2.H2 | **Version:** 0.1 | **Status:** conditional analytic result; scoped Lean candidate unexecuted

## Abstract

The preceding W6-54 Theorem 2 bounds the spectral mass of a normalized physical transfer vector from a separate probe with bounded norm, nonzero overlap and an order-$a$ energy moment. We retain both orthogonal components of the probe norm rather than spending the entire norm on the low component. This gives an optimal lower bound among abstract Hilbert-space examples subject to those budgets, including the exact threshold for a positive witness. This is a refinement of the existing conditional reduction, not a construction of such probes for Wilson Yang--Mills theory.

## 1. Setting and precise statement

Let $P_a$ be a positive self-adjoint contraction on a Hilbert space, $F_a$ a unit vector, $A_a=I-P_a$, and $E=\mathbf{1}_{[0,La]}(A_a)$. Assume $a,L>0$, $La<1$, $B>0$, $M\ge0$, $0<c\le B$, and a probe $G_a$ satisfying
$$\|G_a\|\le B,\quad \langle G_a,A_aG_a\rangle\le Ma,\quad |\langle F_a,G_a\rangle|\ge c.$$
Write $p=\|EF_a\|^2$, $q=M/L$. If $q<c^2$, then
$$
p\ \ge\ \frac{\big(c\sqrt{B^2-q}-\sqrt{q(B^2-c^2)}\big)^2}{B^4}.
\tag{1}
$$
For $q\ge c^2$ the guaranteed bound from these premises alone is zero. For $q=0$, (1) is $p\ge c^2/B^2$. When $q<c^2$, the right side is positive. The bound is an infimum over abstract two-dimensional contractions with a strict high-energy complement, not necessarily attained for positive $q$.

## 2. Proof and exact scope

Put $u=\sqrt p$, $v=\sqrt{1-p}$, $x=\|EG_a\|/B$, $y=\|(I-E)G_a\|/B$, $r=c/B$. The spectral energy inequality gives $y^2\le q/B^2$, and orthogonality gives $x^2+y^2\le1$. Cauchy--Schwarz on each orthogonal subspace yields $r\le ux+vy$.

For $q<c^2$ set $b=\sqrt q/B$, $d=\sqrt{1-b^2}$ and $s=\sqrt{1-r^2}$. If $u\ge d$, then $u\ge rd-bs$ immediately. Otherwise $v>b$. For $0\le y\le b$, the function $u\sqrt{1-y^2}+vy$ is nondecreasing: for $u>0$ its derivative is $v-uy/\sqrt{1-y^2}\ge0$ because $v\ge y$ and $u^2+v^2=1$; for $u=0$ this is direct. Since $x\le\sqrt{1-y^2}$, we obtain $r\le ud+vb$.

Now $z=vd-ub\ge0$ and $(ud+vb)^2+z^2=1$. Hence $z\le s$. The identity $u=d(ud+vb)-bz$ implies $u\ge dr-bs>0$ (positivity follows from $r>b$). Squaring proves (1).

For $q>0$ and $q<c^2$, the bound improves the crude estimate $p\ge (c-\sqrt q)^2/B^2$: put $u_*=rd-bs$, $v_*=rb+ds$. Then $r=du_*+bv_*$ and $u_*,v_*$ are nonnegative and unit. With $0<b<r$, $d<1$ and $u_*>0$, so $r<u_*+b$. Square to compare. For $q=0$ the two estimates coincide.

## 3. Sharpness and endpoints

For $0<La<1$ choose a two-dimensional space with $A_a=\operatorname{diag}(0, La(1+\epsilon))$ for small $\epsilon>0$. For $q<c^2$ put $b_\epsilon=\sqrt{q/(1+\epsilon)}/B$, $d_\epsilon=\sqrt{1-b_\epsilon^2}$, $r=c/B$, $s=\sqrt{1-r^2}$, and set
$$G_a=B(d_\epsilon,b_\epsilon),\qquad F_a=(rd_\epsilon-sb_\epsilon,rb_\epsilon+sd_\epsilon).$$
They meet norm, overlap and energy exactly, with $p$ tending to the right of (1). If $q=c^2$, the same construction has $p\to0$. If $q>c^2$, a high-only $F_a$ and $G_a=cF_a$ meet the budgets for sufficiently small $\epsilon$, with $p=0$. For $q=0$ the low-only probe and a unit vector with low component $c/B$ attain (1). These examples are abstract positive contractions; their zero low energy or near-threshold mode is not evidence for actual Wilson transfer dynamics.

## 4. Window design and next objective

For desired $0<\rho<c^2/B^2$, a sufficient (and infimum-sharp in the above abstract model) design is
$$
L\ge\frac{M}{\big(c\sqrt{1-\rho}-\sqrt{B^2-c^2}\sqrt\rho\big)^2},
\qquad L>0.
\tag{2}
$$
Indeed, in normalized variables the equality pair for $u=\sqrt\rho$ has $b_*=r\sqrt{1-\rho}-s\sqrt\rho>0$. The function $r\sqrt{1-b^2}-bs$ decreases with $b\in[0,r]$, and at $b_*$ is $\sqrt\rho$. Thus $b\le b_*$ suffices. The case $M=0$ is covered by any positive $L$.

Example $B=1$, $c=4/5$, $q=9/25$: (1) gives $49/625$, versus the crude $1/25$. A finite physical-time correlation lower bound follows by the same spectral projection argument as the predecessor, conditional on the uniform budgets. The next **open** objective is a genuine centered gauge-invariant slice probe with controlled physical energy and nonvanishing overlap for a renormalized smeared Wilson observable. No abstract choice of spectral projection constructs it without independent physical control.

## 5. Evidence, provenance and scope

The exact-rational regression suite exercises the normalized unit-disk inequality, equality family, endpoint cases and design algebra; it is synthetic mathematics, not experimental data. The named Lean candidate only establishes a scalar rotation/inversion implication; no kernel run or axiom verdict has been obtained. See the companion, test source, and evidence status. No official exact registered target or delivery receipt is demonstrated, and the continuum mass gap remains open.

This is a new internal refinement of the conditional result in I. Manoharan, W6-54, *Local SU(2) variance and a dual finite-energy spectral witness*, [predecessor review and source](https://github.com/ilakkmanoharan/YangMillsResearch/pull/12), pinned predecessor 95345eb12a46093c45cc85ef2cec0d73983a1a88, original R2 Theorem 2. The argument uses the spectral theorem and ordinary two-dimensional Cauchy--Schwarz; no claim of priority over independent literature or novelty of these general inequalities. Clay problem scope is unchanged. No author or independent peer-review attestation is implied. Research direction by Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416; substantive ChatGPT-assisted derivation, code, and writing. Manuscript CC BY 4.0 where compatible; code remains repository-licensed.
