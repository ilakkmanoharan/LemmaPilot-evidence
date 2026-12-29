---
title: "Local curvature and the sharp SU(2) staple entropy coefficient"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
---
**W6-D1.R3.H5.R1.H1.** Modular mathematical component of the parent manuscript, not a separate scholarly record. Analytic proof, no kernel verdict.

Let $X$ be uniform on $S^3$, $F(a)=\log E[e^{a\cdot X}]$, $p_a(dx)=e^{a\cdot x-F(a)}\sigma(dx)$. The exact smooth finite-dimensional log normalizer is radial, $F(a)=\psi(\|a\|)$. For $r>0$, put $A=\psi'$ and $q=A/r$. Then
$$0\preceq \nabla^2 F(a)\preceq \min(1/4,1/\|a\|)I.$$
At zero the second upper bound is interpreted as $1/4$. For any $a,b$ with segment minimum radius $m$, this yields $D(p_a\|p_b)\le\|b-a\|^2\min(1/4,1/m)/2$. The global coefficient $1/8$ is sharp.

## Proof

The coordinate $T=X_1$ has normalized density $(2/\pi)\sqrt{1-t^2}$ on $[-1,1]$. This follows from slicing the unit 3-sphere or the beta integral. Symmetry and boundedness allow differentiation under the integral for all finite $r$, so $A(r)=E_r T$ in the exponentially tilted law. Pairing positive and negative $t$ shows $A>0$ for $r>0$, and clearly $A\le1$. Integrating the derivative of $(1-t^2)^{3/2}e^{rt}$ between its zero endpoints gives
$$r(1-E_r T^2)=3E_r T=3A.$$
Hence $A'=E_r T^2-A^2=1-A^2-3A/r$ and $r q'=1-4q-r^2q^2$. The Haar moments $E T^2=1/4, E T^4=1/8$ follow by the beta integral (or direct even trigonometric integration). In detail, $E e^{rT}=1+r^2/8+r^4/192+O(r^6)$, so $\psi=r^2/8-r^4/384+O(r^6)$, $A=r/4-r^3/96+O(r^5)$ and $q=1/4-r^2/96+O(r^4)$. Analyticity gives $q'<0$ for sufficiently small positive $r$.

Differentiate the ODE: $r q''= -5q'-2r q^2-2r^2q q'$. If $q'$ has a zero at $r_*>0$, $q''(r_*)=-2q(r_*)^2<0$. If the first such zero is approached from strictly negative $q'$, its derivative there must be nonnegative (left difference quotients of $q'$). Contradiction. Thus $q'<0$ for positive $r$, and $0\le A'=q+r q'\le q\le1/4$, also $q\le1/r$. The radial/tangent Hessian formula gives the bound; at zero $\nabla^2F(0)=E XX^\top=I/4$.

Direct integration of the log density ratio gives the Bregman remainder $D(p_a\|p_b)=F(b)-F(a)-\nabla F(a)\cdot(b-a)$. Taylor's integral formula along the segment bounds it by the claimed envelope. With $a=0$, the Taylor expansion above attains the coefficient $1/8$ in the small-displacement limit. No approximation was used in the proof.

## Scope and dependency

This is a local, finite exponential-family inequality, independent of physical endpoint matching. It strengthens the coarse bound in the [prior local reduction](https://github.com/ilakkmanoharan/YangMillsResearch/pull/59). General Bregman and directional-distribution structure is standard; novelty is not asserted. Numerical normalizer identification: [DLMF Section 10.32](https://dlmf.nist.gov/10.32). The parent packet contains synthetic numerical checks and a pinned unexecuted scalar candidate; the full curvature identity has no Lean proof here. No official target or gap claim.
