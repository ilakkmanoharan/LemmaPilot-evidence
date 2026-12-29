---
title: "Signed quaternion staples and a local good/bad cost reduction"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---
**W6-D1.R3.H5.R2.** Modular reduction component of the parent manuscript. Depends on R1.H1 and isolates the local input to common-history R2.H1. Analytic; no kernel verdict.

## Statement

For two fixed-rest Wilson SU(2) single-link conditionals with coupling $\beta>0$, write the signed oriented unit quaternion staples $v_i,w_i$ for $i=1,\ldots,k$, where $k=2(d-1)$ on a nondegenerate hypercubic lattice. Set $a=\beta\sum_i v_i$, $b=\beta\sum_i w_i$ and $S=\sum_i\|v_i-w_i\|$. For $c>0$ let $G$ mean that the full straight parameter segment has norm at least $c\beta$. Under the R1.H1 local curvature result,
$$D(p_a\|p_b)\le (\beta S^2/(2c))1_G+(\beta^2 S^2/8)1_{G^c}.$$
At $\beta=0$ the two conditional laws both equal Haar.

## Proof

Each unit quaternion multiplication is a Euclidean isometry. For a corresponding pair of ordered triples of unit quaternion factors, telescope the product difference:
$$uvw-u'v'w'=(u-u')vw+u'(v-v')w+u'v'(w-w').$$
The norm is at most the sum of the three factor distances. Inversion on the unit sphere is conjugation and preserves distance. A sign mismatch adds at most 2 to the resulting bound, by the triangle inequality with the signed products. Thus $S$ is an explicit local disagreement budget for the actual signed staples (not necessarily small). In particular $S\le2k$ and $\|a-b\|\le\beta S$.

Apply the R1 segment inequality. On $G$, use $1/m\le1/(c\beta)$; on $G^c$, use the globally sharp $1/4$ Hessian constant. This gives the displayed good/bad inequality, including the possible collapsed staple. The sufficient condition $\|a\|\ge(c+S)\beta$ follows from the segment triangle inequality. Large endpoint radii alone do not imply it.

## Scope

The next component R2.H1 uses this actual fixed-rest inequality in an explicitly conditional common-history chain. This local geometry does not establish correct physical history disintegration, probabilities of small radii, or small signed-factor differences. Dependency: [prior W6-D1.R3.H4](https://github.com/ilakkmanoharan/YangMillsResearch/pull/59) and R1.H1 in this batch. Synthetic tests of product telescoping are sanity checks, not gauge ensembles. No official target, Lean result or mass-gap conclusion.
