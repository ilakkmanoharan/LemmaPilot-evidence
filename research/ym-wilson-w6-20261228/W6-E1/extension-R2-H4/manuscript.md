---
title: "A sharper conditional charged-sector contraction for W6-E1"
author: "Ilakkuvaselvi Manoharan (research direction); ChatGPT-assisted derivation"
date: "29 December 2026 | W6-E1.R2.H4 integration | v0.1"
geometry: margin=0.85in
fontsize: 11pt
colorlinks: true
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{3em}
---

**Scope and status.** A follow-on to the open W6-E1 batch, extending its R2 conditional analytic inequality. This is a reviewable partial research batch, not a proved uniform Wilson estimate, independently reviewed manuscript, or solution to the continuum Yang--Mills problem. Exact Lean verification of the scalar candidate remains blocked.

## Research question and dependency

Can a better coercivity constant be obtained from the *same* neutral contraction and average common-mass hypotheses, without requiring a pointwise lower bound on the terminal common density?

In the setting of W6-E1 Theorem 2, let $T=P^b$ be a stationary positive reversible Markov transfer over $b=\lceil t/a\rceil$ steps, with a finite Abelian twist action. Let $C$ be the common submeasure of the twisted stationary two-endpoint laws. Its terminal marginal has density $0\le c\le1$ with respect to the stationary probability $\pi$ and mass $\alpha=E_\pi c>0$. Let $f$ be a unit vector in a nontrivial character sector. Put $h=|f|$, $\eta=1-\|Tf\|^2$, $e=E_\pi(ch^2)$, and $v=\operatorname{Var}_\pi(h)$.

The predecessor's disintegration, character cancellation and Markov positivity yield the two budgets $\eta\ge e$ and $\eta\ge\kappa v$ if the centered neutral sector is contractive with squared-norm loss $\kappa\in(0,1]$. These are **assumptions imported from the finite-cutoff conditional argument**, not verified physical estimates.

## H4: refined conditional result

The companion establishes, for $0<\alpha<1$,

$$1-\|Tf\|^2\ge\frac{\alpha\kappa}{1+\kappa+2\sqrt{\kappa(1-\alpha)}}.$$

For $\alpha=1$, the two budgets give loss $1$. The proof splits $E h$ into $E(ch)$ and $E((1-c)h)$ and bounds each by Cauchy--Schwarz. The complementary square identity yields $v\ge(\sqrt{\alpha(1-e)}-\sqrt{(1-\alpha)e})^2$. The bounds $e\le\eta$, $\kappa v\le\eta$ imply the claimed inequality. The companion contains the complete algebra, boundary case and a two-atom extremizer proving the constant is optimal **for these two abstract budgets alone**.

The previous W6-E1 lower bound is $\alpha\kappa/[(1+\sqrt\kappa)^2+\alpha]$. Its denominator exceeds the new denominator by $2\sqrt\kappa(1-\sqrt{1-\alpha})+\alpha>0$. Thus the refinement is strict at every $0<\alpha<1$, $\kappa>0$. The case $\alpha=1$ is treated directly. This does not assert optimality over actual Wilson transfers; stronger constraints there could improve the constant.

## Conditional spectral consequence

If the W6-E1 hypotheses hold for the actual transfer at fixed physical $t$, uniformly in cutoff and relevant volume, with common-mass lower bound $\alpha_0>0$ and neutral loss $\kappa_0>0$, then every nontrivial character has squared-norm loss at least

$$\delta_0=\alpha_0\kappa_0/
 (1+\kappa_0+2\sqrt{\kappa_0(1-\alpha_0)})$$

for $\alpha_0<1$. This follows by applying the same proof with the true $\alpha,\kappa$ and monotonicity: the denominator decreases as $\alpha$ increases, while after dividing by $\kappa$ the denominator decreases as $\kappa$ increases. For $\alpha_0=1$, use the direct case, with the centered neutral loss controlling the full space. Orthogonal sector decomposition gives a full centered-space cutoff loss at least $\min(\kappa_0,\delta_0)$. Under the existing positive-transfer spectral assumptions, a cutoff physical-energy lower bound is $-\log(1-\delta)/(2ab)$ when $\delta<1$; the zero-transfer case is interpreted separately. The actual continuum construction, physical-sector completeness and uniform Wilson hypotheses do **not** follow from this result.

## Evidence and open obligations

- Companion proof.md and proof.pdf: complete analytic proof and sharpness under stated scalar inputs. There is no separate duplicate hypothesis/proof publication.
- lean/ChargedBudget.lean: candidate for final scalar implication only; no compiler or axiom verdict in this run.
- tests/test_charged_budget.py: rational finite two-atom examples, sharpness family and endpoint checks, reproducible with Python standard library. Data synthetic, not lattice simulation or experiment.
- Next: derive actual Wilson conditional likelihood budgets (W6-D1), construct actual physical innovation spaces and a uniform Gram bound (W6-E1.R1), establish applicability and complete neutral/charged sectors; obtain a trusted exact Lean checker and independent review before any claim of formal verification. Neither a separately registered exact LeftToSolve target nor novelty for an upstream library is established.

## Reference

I. Manoharan, [Weighted innovation Gram contraction and average-overlap charged coercivity, Theorem 2](https://github.com/ilakkmanoharan/YangMillsResearch/blob/97758619b3a887a3f2b5d1441556b752ad440a93/research/ym-wilson-w6-20261228/W6-E1/manuscript.md), 28 December 2026, v0.1; [parent review](https://github.com/ilakkmanoharan/YangMillsResearch/pull/10). This is direct reuse of its conditional structure and standard Cauchy--Schwarz, not a claim of new general inequality theory. Research direction by Ilakkuvaselvi Manoharan; substantive derivation, code and manuscript assisted by ChatGPT. Human author and independent mathematical review of this version not yet recorded.
