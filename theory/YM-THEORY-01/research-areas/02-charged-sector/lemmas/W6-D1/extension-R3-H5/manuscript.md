---
title: "Curvature-controlled staple disagreement in finite SU(2) Wilson histories"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{3em}
---
**YM-THEORY-01 / W6-D1.R3.H5-v0.1.** One scholarly record with four modular review components. Analytic local inequality and conditional physical path implication; no kernel verdict, experimental gauge data, or continuum mass-gap proof.

## Abstract

The preceding directional staple reduction W6-D1.R3.H4 controls relative entropy in terms of separate angular and radial changes, but its global radial curvature bound is coarse and requires control of normalized directions near zero. We establish a sharp global curvature envelope for the normalized Haar SU(2) heat-bath exponential family, and a stronger envelope on a vector-parameter segment away from zero. Combining this with telescoping of actual signed three-link Wilson staples yields a good/bad-event entropy budget, without dividing by a vanishing staple norm. The physical history representation, small-staple probabilities, and initial and residual information bounds remain open.

## 1. Definitions and local curvature (R1.H1)

Let $\sigma$ be normalized Haar probability on unit quaternions $S^3$, $F(a)=\log\int e^{a\cdot x}\,d\sigma(x)$ and $p_a(dx)=e^{a\cdot x-F(a)}\sigma(dx)$. Write $F(a)=\psi(r)$ for $r=\|a\|$, $A(r)=\psi'(r)$ and $q(r)=A(r)/r$ for $r>0$. Extend $q(0)=1/4$. For $a,b\in\mathbb{R}^4$, let $m=\min_{0\le t\le1}\|a+t(b-a)\|$. The local theorem is
$$0\preceq \nabla^2 F(a)\preceq \min(1/4,1/\|a\|) I,$$
interpreting the second bound at zero as $1/4$. Consequently
$$D(p_a\|p_b)\le \tfrac12\|b-a\|^2\min(1/4,1/m).$$
The $1/8$ global entropy coefficient is sharp as $a=0$ and $b\to0$. This is an exponential-family calculation, not an independent novelty claim.

Proof. Rotational invariance reduces the first coordinate to density proportional to $\sqrt{1-t^2}$ on $[-1,1]$. The derivative of $(1-t^2)^{3/2}e^{rt}$ integrates to zero, yielding $r(1-E_r[t^2])=3A(r)$. Differentiation under the bounded integral gives $A'=\operatorname{Var}_r(t)=1-A^2-3A/r$ and therefore $r q'=1-4q-r^2q^2$.

Symmetry gives $A(r)>0$ for $r>0$ and $A(r)\le1$. Haar second and fourth moments $1/4,1/8$ (elementary beta integrals) imply $q(r)=1/4-r^2/96+O(r^4)$, so $q'<0$ near zero. At any positive zero of $q'$ the differentiated ODE gives $q''=-2q^2<0$. Thus a first zero approached from negative derivative is impossible; $q'<0$ everywhere. In particular $0\le A'=q+r q'\le q\le\min(1/4,1/r)$. The Hessian has radial eigenvalue $A'$ and tangential eigenvalue $q$; at zero it equals $I/4$ by rotation and unit norm. The integral Taylor remainder for $F(b)-F(a)-\nabla F(a)\cdot(b-a)=D(p_a\|p_b)$ yields the asserted bound since $\int_0^1(1-t)dt=1/2$. At $a=0$, Taylor expansion gives $D(p_0\|p_b)=\|b\|^2/8+O(\|b\|^4)$. The local proof component records the details.

## 2. Signed staple disagreement and finite path budget (R2.H1)

On a finite nondegenerate hypercubic lattice in $d$ dimensions, put $k=2(d-1)$. At one link and fixed rest, absorb plaquette signs and orientations into unit quaternion staples $v_i,w_i$, and set $a=\beta\sum_i v_i$, $b=\beta\sum_i w_i$ with $\beta\ge0$. Then $\|b-a\|\le\beta\sum_i\|v_i-w_i\|$. For a corresponding triple of unit quaternion factors, the product difference is bounded by the sum of factor differences, using multiplication by a unit quaternion as an isometry; dagger/inverse preserves Euclidean distance on $S^3$. If signs differ the staple difference is at most the same factor-sum plus 2. These are inequalities for actual full-complement Wilson conditionals.

At a common history define $S=\sum_i\|v_i-w_i\|\le2k$ and a good event $G$ that the entire segment from $a$ to $b$ has radius at least $c\beta$ for some $c>0$ and $\beta>0$. E.g. $\|a\|\ge(c+S)\beta$ suffices. The local bound becomes
$$D(p_a\|p_b)\le \frac{\beta S^2}{2c}\,1_G
       +\frac{\beta^2 S^2}{8}\,1_{G^c}.$$
Suppose finite path laws have these conditional factors on identical history values, a shared measurable endpoint map onto the physical laws $Q_h,Q_g$, finite initial entropy $I$, and expected residual conditional entropy $R$. Then the chain rule and data processing imply
$$D(Q_h\|Q_g)\le I+R+\frac{\beta}{2c}E_h\sum_{j=1}^J S_j^2 1_{G_j}
+\frac{\beta^2 k^2}{2}\sum_{j=1}^J P_h(G_j^c).$$

If $J\le B/\ell$, $S_j\le C\ell$ on good histories and the sum of bad-event probabilities is at most $K/\beta^2$, the step budget is at most
$$\frac{BC^2}{2c}\ell\beta+\frac{k^2 K}{2}.$$
Thus a bounded budget follows conditionally if $I+R$ and $\ell\beta(\ell)$ are bounded, even without an everywhere lower radius bound. Per-step probability $O(\ell/\beta^2)$ suffices when $J=O(1/\ell)$. This criterion improves the coarse Euclidean $O(\beta^2)$ local bound on high-radius paths but does not establish that physical paths satisfy the event probability or displacement assumptions. The chain proof component details the precise gates and the zero-coupling case.

## 3. Evidence and limitations

A reproducible deterministic numerical grid evaluates the curvature ODE using scaled Bessel functions, computes the exact finite-dimensional local KL, and checks its segment envelope for signed quaternion-staple configurations. This is numerical sanity evidence only. The analytic argument above does not depend on the grid. The Lean file contains only scoped real arithmetic candidates for the good/bad envelope and aggregate budget; the Haar differential identity, Bregman argument, quaternion geometry and path entropy theorem are not formalized or kernel checked. Exact pins, source checksums, commands and unexecuted status are recorded separately. No accepted registered target is demonstrated. In particular, a deterministic Wilson Gibbs sweep does not automatically represent the physical transfer endpoint measure. W6-E1 neutral contraction, the actual Wilson representation, uniform bad event bounds including cancellation, residual gauge information, and the continuum gap remain open.

## References and disclosure

- [W6-D1.R3.H4 preceding directional reduction](https://github.com/ilakkmanoharan/YangMillsResearch/pull/59), especially the local fixed-rest formula and common-history caveat.
- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10, 2445 (1974), [DOI](https://doi.org/10.1103/PhysRevD.10.2445). Wilson model context.
- NIST Digital Library of Mathematical Functions, [Section 10.32](https://dlmf.nist.gov/10.32), modified Bessel integral representations. Used only to identify the numerical normalizer; the proof uses the elementary integral directly.

Research direction by Ilakkuvaselvi Manoharan; substantial AI-assisted derivation, implementation and writing. No independent novelty review or human mathematical review established. Draft CC BY 4.0; no external publication, official proof receipt or DOI for this batch.
