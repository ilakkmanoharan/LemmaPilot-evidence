---
title: "Cut-score decorrelation and inverse-moment control for stationary center-twisted endpoints"
author: "Ilakkuvaselvi Manoharan (research direction; AI-assisted derivation)"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---
**W6-D1.R3.H13T.R2.H1/H2.** Finite analytic comparison and open scaling criterion.

## Exact statement

Let the stationary finite Wilson path law $\nu$ be the open slab with ground-state weights $h(x_0)h(x_b)/\lambda^b$, normalized by the transfer eigenfunction identity. With the full gauge-quotient endpoint map $E$, $E_*\nu=Q$. Fix a spatial center cocycle $g$ with flipped links $D_g$; the eigenfunction is center invariant. At cut $j$ the center multiplication of all later spatial slices preserves product Haar, every spatial term, and the endpoint weights. It flips just the temporal plaquettes incident to $D_g$ across cut $j$. Thus its density ratio is $F_j=\exp(-2\beta\sum_{e\in D_g}t_e)$ and its endpoint law is $Q_g=(1,R_g)_*Q$. Consequently $E_\nu F_j=1$ and $E_\nu[F_j|E]=r_g=dQ_g/dQ$.

For distinct cuts in a subset $A$, apply the center map to spatial slices according to parity of the number of preceding selected cuts. The same Haar argument flips exactly the prescribed disjoint sets of temporal plaquettes. Hence $E_\nu\prod_{j\in A}F_j=1$. In particular each distinct pair has zero covariance. This is NOT independence.

By linearity of conditional expectation and Jensen,
$$\chi^2(Q_g\Vert Q)\le\frac{1}{b^2}\sum_j(E_\nu F_j^2-1)=\frac{v_g}{b}.$$
The final equality uses stationarity of each single-strip marginal. Twist involution exchanges $Q$ and $Q_g$; the reversed chi-square is the same. For a finite center group with $m$ elements, $M=m^{-1}\sum_h Q_h$, $L_g=dQ_g/dM$. Jensen for the square gives, relative to a shared dominating measure,
$$E_M L_g^{-1}=\int (dM)^2/dQ_g\le 1+\frac{1}{mb}\sum_h v_{g^{-1}h}.$$

## Weak-coupling interpretation

The strip involution inverts its score and changes its density by that score, so $E F_j^2=E F_j^{-1}$. The lower bound by Jensen and upper bound by $F_j^2\le e^{2\beta|D_g|}F_j$ give
$$e^{2\beta\sum_{e\in D_g}E_\nu t_e}-1\le v_g\le e^{2\beta|D_g|}-1.$$
The lower bound concerns the cut-score variance ONLY; projection can remove it. An actual uniform bound on $v_g/b$, or an improved valid projected score, would give a uniform global inverse moment at exponent one. The crude deterministic bound does not suffice at running coupling for a growing twist sheet. Conditional essential-supremum budget, higher inverse moments, continuum gap and neutral contraction remain open.

Exact rational finite reversible analog checks are in the parent packet. No SU(2) simulation was run and scoped scalar Lean candidates were not kernel checked. This paper is a coherent analytic companion (not an independent verified proof submission). Previous mixed histories: [H12](https://github.com/ilakkmanoharan/YangMillsResearch/pull/89), predecessor [H11](https://github.com/ilakkmanoharan/YangMillsResearch/pull/86).

CC BY 4.0. Research direction by Ilakkuvaselvi Manoharan; substantial AI-assisted derivation and drafting; independent review pending.
