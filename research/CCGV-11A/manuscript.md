---
title: 'CCGV-11A: Yang-Mills null-energy budgets and conditional optical focusing'
author: 'Ilakkuvaselvi Manoharan (research-program owner; AI-assisted draft)'
date: '27 December 2026 · v0.2'
---
ORCID: <https://orcid.org/0009-0008-8073-5416>. Intended CC BY 4.0 for original manuscript. Not peer reviewed; author review pending. Extends [CCGV-11, PR #18](https://github.com/ilakkmanoharan/ilak-conjectures/pull/18).

## Abstract

For classical Einstein-Yang-Mills theory with compact gauge group, derive nonnegative null Ricci curvature and quantitative conditional focusing from an integrated null energy budget. A uniform flux bound gives an explicit Riccati comparison. The reduction identifies a missing global flux estimate; it does not prove black-hole formation or the quantum Yang-Mills mass gap.

## 1. Questions and assumptions

Q1: Which Yang-Mills energy component drives focusing? Q2: What accumulated flux forces negative expansion? Q3 (open): can coupled EYM initial data enforce that flux for both future null normals of a closed surface? Assume four-dimensional smooth classical EYM, signature $(-,+,+,+)$, $G>0$, compact gauge group with positive invariant internal inner product, positive coupling $g_{YM}$, any other matter satisfies the null energy condition, twist-free null congruence, affine parameter $\lambda$ and regularity before focal points. The Raychaudhuri equation is standard [1].

## 2. Null contraction theorem

For curvature $F$,
$$T^{YM}_{\mu\nu}=g_{YM}^{-2}\left(\langle F_{\mu\rho},F_\nu{}^\rho\rangle-\tfrac14g_{\mu\nu}\langle F_{\rho\sigma},F^{\rho\sigma}\rangle\right).$$
Choose null tetrad $k,\ell,e_1,e_2$, with $k\cdot\ell=-1$ and transverse orthonormal $e_i$. Since $F(k,k)=0$, the contraction of $F(k,\cdot)$ with itself is the sum of transverse squared norms:
$$T^{YM}_{kk}=g_{YM}^{-2}\sum_{i=1}^2\|F(k,e_i)\|^2\ge0.$$
Null contraction of Einstein's equation kills trace and cosmological terms, so $R_{kk}=8\pi G T_{kk}$. Nonzero fields can have zero contraction along a given direction. Interaction count alone is not the tensor.

## 3. Conditional integral focusing theorem

Let $\vartheta$ be expansion, $\sigma$ shear, $Q=8\pi GT^{YM}_{kk}$. Raychaudhuri gives
$$\vartheta'=-\tfrac12\vartheta^2-\sigma_{ab}\sigma^{ab}-R_{kk}\le-\tfrac12\vartheta^2-Q.$$
Integrating along a smooth interval $[0,L]$, $\vartheta(L)\le\vartheta(0)-\int_0^L Q(t)dt$. If $b=\int_0^L Q-\vartheta(0)>0$, then $\vartheta(L)\le-b$. While regular past $L$, $\vartheta'<0$ and $(1/\vartheta)'\ge1/2$, so a finite negative expansion cannot persist past $L+2/b$. Under affine extendibility and a regular background, a congruence focal point occurs by that bound; if hypotheses fail earlier only failure of regular propagation is concluded.

If $Q\ge q>0$ on a regular interval, differentiate $u=\arctan(\vartheta/\sqrt{2q})$ to get $u'\le-\sqrt{q/2}$. Finite expansion requires $u>-\pi/2$; hence regularity cannot persist beyond
$$\sqrt{2/q}\left[\arctan(\vartheta(0)/\sqrt{2q})+\pi/2\right].$$
The constant-$Q$, zero-shear Riccati solution saturates the scalar comparison. Caustics can occur even in flat spacetime for converging congruences: this is not an event horizon or trapped-surface theorem. Both future expansions on a compact surface must be negative to establish a trapped surface.

## 4. Experiment and frontier

Synthetic null contraction checks in an orthonormal frame, scalar RK4 Riccati experiments before blow-up, discrete budget signs. Run python3 experiments/run.py and python3 tests/test_regression.py. No EYM simulation. Lean supports scalar discrete budget arithmetic only, not the tensor or differential theorem. See LEAN_AUDIT.md.

CCGV-11B: derive a gauge-invariant lower bound on integrated flux from constrained EYM initial data for both null congruences and control shear and geometry. Trapped surfaces, global existence and quantum mass gap remain open.

## Numerical results

788 checks; maximum scalar Riccati error 1.31e-12 before blow-up, exact orthonormal-frame null contractions for finite examples. For q=1 and initial expansion zero, scalar equality focusing bound is 2.22144 affine units. Each run is deterministic with documented parameters, and the regression test reran the script twice. These checks are not proofs or empirical astronomical measurements.

## References and disclosure

1. MIT 8.962 General Relativity, Lecture 14, Raychaudhuri equation, <https://web.mit.edu/8.962/www/lecnotes/8_962TA-lec-all.pdf>.
2. Original hypothesis: <https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16>.

Owner supplied interaction-curvature question; ChatGPT assisted derivation, writing, code and synthetic checks. Human review pending; no physical or quantum collapse claim.
