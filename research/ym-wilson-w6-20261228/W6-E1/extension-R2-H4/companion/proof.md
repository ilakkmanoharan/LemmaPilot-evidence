---
title: "Optimal two-budget coercivity from average overlap and neutral variance"
author: "Ilakkuvaselvi Manoharan (research direction); ChatGPT-assisted derivation"
date: "29 December 2026 | W6-E1.R2.H4 | v0.1"
geometry: margin=0.85in
fontsize: 11pt
colorlinks: true
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{3em}
---

**Status:** conditional analytic proof, independently reviewable candidate. Lean scalar source is unexecuted; no official registered proof or continuum result is claimed.

## Statement

Let $(\Omega,\pi)$ be a probability space, $h\geq0$ with $E h^2=1$, $0\le c\le1$, $E c=\alpha\in(0,1)$, $e=E(ch^2)$, and $v=\operatorname{Var}(h)$. Let $0<\kappa\le1$ and assume $\eta\ge e$, $\eta\ge\kappa v$. Then

$$\eta\ge B(\alpha,\kappa):=\frac{\alpha\kappa}{1+\kappa+2\sqrt{\kappa(1-\alpha)}}.$$

For every such pair $(\alpha,\kappa)$, this constant is sharp under these scalar assumptions alone. For $\alpha=1$, the sharp bound is instead $\eta\ge1$.

## Proof

Write $m=E h=\sqrt{1-v}$. Split the mean and apply Cauchy--Schwarz to each term:

$$m=E(ch)+E((1-c)h)\le\sqrt{\alpha e}+\sqrt{(1-\alpha)(1-e)}.$$

Since $0\le e\le1$, both summands are nonnegative. The squared right side plus the square of

$$D(e)=\sqrt{\alpha(1-e)}-\sqrt{(1-\alpha)e}$$

equals $1$ by expansion. Hence $v\ge D(e)^2$. If $\eta\ge\alpha$, the claimed inequality is immediate because $B<\alpha$. Otherwise $0\le e\le\eta<\alpha$; on $[0,\alpha]$ the function $D$ is nonnegative and decreasing (the first term decreases, the second increases). Consequently

$$\sqrt{\eta/\kappa}\ge\sqrt{v}\ge D(e)\ge D(\eta).$$

Add $\sqrt{(1-\alpha)\eta}$ to both sides. The right side becomes $\sqrt{\alpha(1-\eta)}$, and the left side equals $(1/\sqrt\kappa+\sqrt{1-\alpha})\sqrt\eta$. Both sides are nonnegative. Square and multiply by positive $\kappa$:

$$\alpha\kappa(1-\eta)\le (1+\sqrt{\kappa(1-\alpha)})^2\eta.$$

Rearrange to obtain $B$. If $\alpha=1$, then $c=1$ almost surely, so $e=1$ and the claim follows directly.

## Sharpness for the abstract budgets

For each $0<\alpha<1$, set $b=B(\alpha,\kappa)$, take atoms with probabilities $\alpha$ and $1-\alpha$, and choose

$$c=(1,0),\quad h=\left(\sqrt{b/\alpha},\sqrt{(1-b)/(1-\alpha)}\right).$$

The normalization is exact, $e=b$, and both split Cauchy--Schwarz inequalities are equalities since $h$ is constant on each atom. Thus $v=D(b)^2$. By the definition of $b$,

$$\left(1/\sqrt\kappa+\sqrt{1-\alpha}\right)^2 b=\alpha(1-b).$$

Taking nonnegative roots and subtracting $\sqrt{(1-\alpha)b}$ yields $D(b)=\sqrt{b/\kappa}$. Hence $\kappa v=b$. Taking $\eta=b$ achieves equality simultaneously in both input budgets. For $\alpha=1$, choose $c=h=1$, $\eta=1$. This is sharpness of the **abstract scalar inequalities**, not construction of a Wilson transfer or an extremal character-sector Markov operator.

An exact rational check: $\alpha=3/4$, $\kappa=1/4$, $c=(1,0)$, $h=(1,5)/\sqrt7$. Then $e=3/28$, $v=3/7$, and $B=3/28$. The normalization follows from $(3+25)/28=1$.

## Verification boundary and next step

The accompanying candidate Lean file formalizes the last real-algebra implication, assuming the displayed squared inequality and the product-root identity. It is **not** a formalization of the measure-space theorem, the two-atom sharpness theorem, or Yang--Mills. No Lean compiler or trusted pinned Mathlib checker is available in this run; no axiom verdict is asserted. Exact rational tests exercise two-atom cases and equality families only; they do not replace either proof or kernel checking. The proposed future checker is Lean 4.19.0 / Mathlib v4.19.0, matching the existing W6-D1 scalar audit, subject to confirmation of the relevant repository pin. No new paid runner was dispatched.

The argument uses standard Cauchy--Schwarz and elementary algebra; no claim to novelty in inequality theory is made. Its role is a stronger conditional constant for the existing research program, not an independent LeftToSolve solution. Source context: I. Manoharan, [W6-E1, Theorem 2](https://github.com/ilakkmanoharan/YangMillsResearch/blob/97758619b3a887a3f2b5d1441556b752ad440a93/research/ym-wilson-w6-20261228/W6-E1/manuscript.md). Research direction by Ilakkuvaselvi Manoharan; substantive derivation, candidate code and writing assisted by ChatGPT. Manuscript-specific human and independent mathematical review not yet recorded.
