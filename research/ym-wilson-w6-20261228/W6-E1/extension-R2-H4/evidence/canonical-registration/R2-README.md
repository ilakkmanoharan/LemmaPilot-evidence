# W6-E1.R2 — 3. R2: average common mass plus neutral coercivity

**Scope:** Analytical statement or conditional implication; not newly kernel-verified.

Original source: [manuscript.md](https://github.com/ilakkmanoharan/YangMillsResearch/blob/64ebfdae786d222891bf1a0c7b9e0f9fafce76c2/theory/YM-THEORY-01/research-areas/03-neutral-sector/lemmas/W6-E1/packet/manuscript.md) (Git blob `e4d0e7776841b0dbf0a897900d38152acdb44be3`).

## Original mathematical argument (verbatim)

Let $Q=\pi(dx)T(x,dy)$, twisted laws $Q_g$, mixture M, and $C=(\min_g dQ_g/dM)M$ as above. Let $\alpha=C(1)>0$. Since C is dominated by Q, its terminal marginal is $c(y)\pi(dy)$ with $0\le c\le1$ and $\int c\,d\pi=\alpha$. Assume the neutral estimate from Theorem 1, or any other proof of it:

$$\|Th\|^2\le |E_\pi h|^2+(1-\kappa)\operatorname{Var}_\pi(h)$$

for invariant h.

**Theorem 2.** For every nontrivial character sector and unit vector f in it,

$$1-\|Tf\|^2\ge \frac{\alpha\kappa}{(1+\sqrt\kappa)^2+\alpha}\ge\frac{\alpha\kappa}{4+\alpha}.$$

Proof. Disintegrate $C=\pi(dx)C_x(dy)$. It is unchanged by endpoint twists because the finite family of twisted laws is permuted. Consequently $\int f dC_x=0$ almost surely (finite character averaging). Let $D_x=T(x,dy)-C_x$, a positive subprobability. Then $|Tf(x)|^2\le\int |f|^2 dD_x$ by Cauchy--Schwarz. Integrating stationarity gives $\eta:=1-\|Tf\|^2\ge\int c|f|^2d\pi$.

Put $h=|f|$, invariant, $v=\operatorname{Var}h$ and $m_h=E h=\sqrt{1-v}$. Markov positivity gives $|Tf|\le Th$. The neutral contraction implies $\eta\ge\kappa v$. The triangle inequality in L2 gives

$$m_h\sqrt\alpha=\|\sqrt c\,m_h\|_2\le\|\sqrt c\,h\|_2+\|\sqrt c(h-m_h)\|_2\le\sqrt\eta+\sqrt v.$$

Squaring and using $v\le\eta/\kappa$ proves $\alpha(1-\eta/\kappa)\le\eta(1+1/\sqrt\kappa)^2$, which rearranges to the result. It is uniform across all nontrivial characters; no pointwise lower bound on c is assumed.

## Numbered hypotheses / proof targets

- [R2.H90](hypotheses/R2.H90.md)
- [R2.H1](hypotheses/R2.H1.md)
- [R2.H101](hypotheses/R2.H101.md)
- [R2.H4](hypotheses/R2.H4.md) — conditional sharper two-budget bound, abstract sharpness; restricted scalar Lean candidate not run.
