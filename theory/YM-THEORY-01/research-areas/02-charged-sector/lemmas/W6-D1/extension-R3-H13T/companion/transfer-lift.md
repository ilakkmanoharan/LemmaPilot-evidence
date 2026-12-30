---
title: "Exact stationary Wilson endpoint lift on a ground-state slab"
author: "Ilakkuvaselvi Manoharan (research direction; AI-assisted derivation)"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---
**W6-D1.R3.H13T.R1.** Finite analytic reduction; no continuum or Lean kernel claim.

## Statement and proof

For a finite nondegenerate periodic spatial SU(2) lattice, write $X$ for spatial links with normalized product Haar measure $dx$, $V$ for the spatial normalized plaquette sum, and $t_e$ for the strip's temporal plaquette trace. Integrate the time links $v$ at its vertices:
$$K(x,y)=e^{\beta(V(x)+V(y))/2}\int e^{\beta\sum_e t_e(x,v,y)}dv.$$
This continuous strictly positive symmetric kernel is invariant under independent endpoint gauge rotations (change temporal links accordingly). Its compact self-adjoint operator $T$ has a simple strictly positive maximal eigenfunction $h$ with eigenvalue $\lambda>0$ and $\int h^2dx=1$. Compactness gives a Rayleigh maximizing vector; taking the absolute value yields a positive eigenfunction via the integral equation. Any orthogonal maximal eigenvector would have to change sign, and its absolute value would strictly increase its Rayleigh quotient, contradicting maximality. Gauge invariance and simultaneous spatial center-cocycle invariance of $K$ imply invariance of $h$ under those transformations.

The ground-state Markov kernel is $P(x,dy)=K(x,y)h(y)dy/(\lambda h(x))$ and the stationary law is $h^2dx$, by symmetry and $Th=\lambda h$. Define a slab law on $b+1$ spatial and $b$ temporal slices with density given by the Wilson strip weights multiplied by $h(x_0)h(x_b)/\lambda^b$. Integrating each time-link field gives the product of $K$ kernels; integrating the intermediate spatial fields gives the density $h(x_0)K^{(b)}(x_0,x_b)h(x_b)/\lambda^b$ of stationary endpoints. Its integral is one. Project both spatial ends by the full SU(2) gauge equivalence map; this gives exactly the stationary physical transfer endpoint on the gauge quotient. The gauge-invariant weight and center symmetry commute with that projection. Integrating all strips except cut $j$ gives its single-strip stationary marginal, independent of $j$, by the eigenfunction equation on both ends.

## Limits and relevance

The slab has exact ground-state boundary weights; a free boundary or ordinary finite-temperature periodic time law is not a replacement. Its link field includes full SU(2) lift information; quotient-by-center histories alone do not retain the charged loops (H12). This R1 supplies an exact common finite history space and endpoint map for the W6-D1 stationary vacuum transfer formulation. It does not provide a running-coupling estimate, prove the sum of conditional inverse-moment budgets, formalize the integral construction in Lean, or cover the continuum theory. Next: use center twists at variable time cuts and control their actual Wilson likelihood scores. Evidence: see parent packet and exact rational finite transfer analog; no physical Monte Carlo or trusted Lean result.

Transfer matrix background: Osterwalder and Seiler, Ann. Phys. 110 (1978), 440--471, DOI 10.1016/0003-4916(78)90039-8. Prior [W6-D1](https://github.com/ilakkmanoharan/YangMillsResearch/pull/11) and [H12](https://github.com/ilakkmanoharan/YangMillsResearch/pull/89).

CC BY 4.0. Research direction by Ilakkuvaselvi Manoharan; substantial AI-assisted derivation and drafting; independent review pending.
