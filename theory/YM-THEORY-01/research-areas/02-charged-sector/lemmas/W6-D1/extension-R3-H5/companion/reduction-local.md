---
title: "A segment-curvature reduction for exponential-family relative entropy"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---
**W6-D1.R3.H5.R1.** Reduction component of the single parent scholarly record. The actual SU(2) curvature premise is isolated as R1.H1. No kernel verdict.

## Reduction statement

For a probability measure supported on a bounded subset of Euclidean space and log normalizer $F(a)=\log\int e^{a\cdot x}\,d\sigma(x)$, define $p_a(dx)=e^{a\cdot x-F(a)}\sigma(dx)$. Suppose a nonnegative function $L$ bounds the top eigenvalue of the Hessian along the full straight segment from $a$ to $b$. Then
$$D(p_a\|p_b)\le\|b-a\|^2\int_0^1(1-t)L(a+t(b-a))dt.$$
In the radial SU(2) case the sufficient premise R1.H1 is $\nabla^2F(z)\preceq\min(1/4,1/\|z\|)I$ (interpret at zero by continuity). This gives the segment envelope without dividing by either endpoint's vanishing direction.

## Proof

Bounded support permits differentiation under the integral. The expectation under $p_a$ is $\nabla F(a)$; the Hessian is its covariance matrix, hence positive semidefinite. Integrate the log likelihood ratio to obtain $F(b)-F(a)-\nabla F(a)\cdot(b-a)$. Applying the one-dimensional Taylor remainder formula along the segment gives the desired integral. If $m$ is the minimum segment radius, the R1.H1 premise implies
$$D(p_a\|p_b)\le \frac{\|b-a\|^2}{2}\min(1/4,1/m).$$
The segment rather than the endpoints matters: if $a=-b\ne0$, both endpoint radii may be arbitrarily large but the segment contains zero. A uniform Hessian bound only in a neighborhood of the endpoints is not sufficient. At $a=0$, the Haar covariance $I/4$ makes the global coefficient $1/8$ optimal in the small-displacement limit, provided the R1.H1 curvature result holds.

## Scope

The general Bregman calculation is standard; this is a reduction, not a new theorem of probability. It specifies the exact premise that the local curvature component must discharge. The analysis uses fixed-rest conditionals from the [preceding directional reduction](https://github.com/ilakkmanoharan/YangMillsResearch/pull/59). Does not formalize the spherical integral or establish a physical endpoint law. The accompanying hypothesis is analytic and not yet Lean checked. No independent novelty review or official receipt.
