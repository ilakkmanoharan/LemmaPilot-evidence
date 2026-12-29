# W6-54.R2 — 3. R2: spectral weight from a separate probe

**Scope:** Analytical statement or conditional implication; not newly kernel-verified.

Original source: [manuscript.md](https://github.com/ilakkmanoharan/YangMillsResearch/blob/64ebfdae786d222891bf1a0c7b9e0f9fafce76c2/theory/YM-THEORY-01/research-areas/05-continuum-correlations/lemmas/W6-54/packet/manuscript.md) (Git blob `e7b01c916c2d7a21f598631fe019fc24cfbf983f`).

## Original mathematical argument (verbatim)

Let $P_a$ be positive self-adjoint contraction; work on the centered physical Hilbert space. Let $F_a$ be a unit vector and let $\mu_a$ its spectral probability measure in $x=1-\lambda\in[0,1]$. Suppose there exists a centered probe $G_a$ with $\|G_a\|\le B$, $\langle G_a,(I-P_a)G_a\rangle\le Ma$ and $|\langle F_a,G_a\rangle|\ge c>0$.

**Theorem 2.** For any $L>0$,

$$c\le B\sqrt{\mu_a([0,La])}+\sqrt{M/L}.$$

Thus for $L\ge4M/c^2$ (and L positive) the required spectral mass is at least $\rho=c^2/(4B^2)>0$.

Proof. Let E be the spectral projection on [0,La]. Split the inner product into the orthogonal low/high projections. Cauchy--Schwarz bounds the low term by $B\|EF_a\|$. On the high complement, $\|(I-E)G_a\|^2\le\langle G_a,(I-P_a)G_a\rangle/(La)\le M/L$. Since F has unit norm, Cauchy--Schwarz proves the result.

For sufficiently small a, $La\le1/2$ and fixed t>0, $\lambda^{\lceil t/a\rceil}\ge (1-La)^{\lceil t/a\rceil}\ge e^{-2L(t+a)}$ on the low window. Therefore $\langle F_a,P_a^{\lceil t/a\rceil}F_a\rangle\ge\rho e^{-2L(t+a)}$. This is a positive physical-time witness **if** compatible renormalized slice observables and probes have actually been constructed.

## Numbered hypotheses / proof targets

- [R2.H90](hypotheses/R2.H90.md)
- [R2.H1](hypotheses/R2.H1.md)
- [R2.H101](hypotheses/R2.H101.md)
- [R2.H102](hypotheses/R2.H102.md)
- [R2.H103](hypotheses/R2.H103.md)

- [R2.H2 (conditional sharp refinement; Lean unexecuted)](hypotheses/R2.H2.md)
