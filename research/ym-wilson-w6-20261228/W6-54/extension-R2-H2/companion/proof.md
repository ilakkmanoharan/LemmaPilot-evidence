---
title: "W6-54.R2.H2: Optimal orthogonal two-budget spectral bound"
author: "Ilakkuvaselvi Manoharan (research direction; AI-assisted derivation)"
date: "December 29, 2026"
geometry: margin=0.86in
fontsize: 10pt
colorlinks: true
linkcolor: blue
---
**Companion proof | Conditional analytic statement; Lean scalar candidate not executed.**

## Exact atomic proposition

Let $u,v,x,y\ge0$, $u^2+v^2=1$, $x^2+y^2\le1$, $0\le b<r\le1$, $y\le b$ and $r\le ux+vy$. Then
$$u\ge r\sqrt{1-b^2}-b\sqrt{1-r^2}>0.$$
This is sharp, with $d=\sqrt{1-b^2}$, $s=\sqrt{1-r^2}$ and vectors $(u,v)=(rd-bs,rb+ds)$, $(x,y)=(d,b)$. The proposition concerns real nonnegative magnitudes; complex Hilbert-space overlaps are handled by absolute values and Cauchy--Schwarz.

## Direct proof

If $u\ge d$, the claim follows because $r\le1$ and $bs\ge0$. Otherwise $v\ge b$. For $x\le d$ one has $ux+vy\le ud+vb$. If $x>d$, use
$$(x-d)(x+d)\le(b-y)(b+y).$$
Here $x+d\ge2d$, $b+y\le2b$, and $x-d,b-y\ge0$. Therefore $d(x-d)\le b(b-y)$, hence $u(x-d)\le v(b-y)$ because $u\le d$ and $b\le v$. Again $ux+vy\le ud+vb$.

Set $w=ud+vb$, $z=vd-ub$. The inequalities $v\ge b$ and $d\ge u$ give $z\ge0$. The orthogonal rotation identity $w^2+z^2=1$, together with $w\ge r\ge0$, yields $z\le s$. Then
$$u=dw-bz\ge dr-bs.$$
Positivity follows from $r>b$ since $(dr)^2-(bs)^2=r^2-b^2>0$. The displayed equality pair has nonnegative components, unit norms, $y=b$ and inner product $r$, by elementary expansion.

## Spectral implication and limiting sharpness

Let $E$ be the low spectral projection of $A=I-P_a$ on $[0,La]$. Take $u=\|EF\|$, $v=\|(I-E)F\|$, $x=\|EG\|/B$, $y=\|(I-E)G\|/B$, $b=\sqrt{M/L}/B$, $r=c/B$. The hypotheses are guaranteed by the assumed probe budgets and the spectral theorem. Squaring the atomic result gives the parent's bound. In a two-dimensional example with $A=\operatorname{diag}(0, La(1+\epsilon))$, replace $b$ by $\sqrt{M/(L(1+\epsilon))}/B$ in the equality pair. The probe energy is exactly $Ma$ and the overlap exactly $c$. This approaches the bound as $\epsilon\downarrow0$ for $La<1$, respecting the closed low window. For $M/L\ge c^2$ the infimum is zero. All examples are abstract, not actual Wilson slices.

## Verification and limitations

Candidate declaration `W654R2H2.sharpProbeInversion` formalizes only the final scalar rotation inequality given $r\le ud+vb$ and the sign premises; the Cauchy--Schwarz, spectral projection, optimization and physical applicability are not kernel-verified. A second candidate proves the algebraic equality identities. Local Lean/Lake unavailable; no axiom verdict. Exact-rational synthetic tests exercise the entire scalar inequality and equality cases. Nothing here proves a physical probe exists, a uniform continuum limit, or the Yang--Mills mass gap. No new independent literature priority or official submission is claimed.

Predecessor: I. Manoharan, W6-54 Theorem 2, [PR #12](https://github.com/ilakkmanoharan/YangMillsResearch/pull/12), head 95345eb12a46093c45cc85ef2cec0d73983a1a88. Ordinary Cauchy--Schwarz and orthogonal rotation are standard. Research direction Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416; derivation, code and writing substantially AI-assisted. Author/independent peer-review not recorded. CC BY 4.0 manuscript where compatible.
