---
title: 'CCGV-11B: Double-null Einstein–Yang–Mills flux thresholds for trapped spheres'
author: 'Ilakkuvaselvi Manoharan (research-program owner; AI-assisted draft)'
date: '27 December 2026 | v0.3'
---
ORCID: <https://orcid.org/0009-0008-8073-5416>. Research preprint draft; intended CC BY 4.0; author review pending. Parent: [CCGV-11, PR 18](https://github.com/ilakkmanoharan/ilak-conjectures/pull/18).

## Abstract
We derive two integrated null constraints in spherical symmetry and convert them into a sufficient common-corner trapped-sphere condition. For a purely magnetic spherically symmetric SU(2) ansatz, weighted Cauchy–Schwarz yields explicit lower flux bounds from changes in its gauge amplitude. Results are conditional on a regular coupled solution and compatible characteristic data; construction of such solutions is unresolved.

## 1. Questions and assumptions
Q1: Which null-energy budgets force both future expansions negative? Q2: Can a Yang–Mills amplitude increment lower-bound each budget? Q3: Do compatible characteristic EYM data force those inequalities before a regular domain ends? On a double-null rectangle use metric
$$ds^2=-\Omega^2du\,dv+r^2d\omega^2,$$
$g_{uv}=-\Omega^2/2$, $r>0$, $\Omega>0$ at regular $C^2$ points, both null coordinate vectors future directed. Einstein equation $G_{ab}=8\pi G T_{ab}$ with positive Newton constant. The matter field has positive invariant inner product on a compact gauge Lie algebra, stress tensor
$$T_{ab}=g_{YM}^{-2}(\langle F_{ac},F_b{}^c\rangle-\tfrac14 g_{ab}\langle F_{cd},F^{cd}\rangle),$$
for positive coupling $g_{YM}$. No assumption that energy density alone guarantees positive flux.

## 2. Lemma: exact double-null constraints
The warped-product Ricci formula for the null-null component gives $R_{vv}=-2r^{-1}(r_{vv}-2(\partial_v\log\Omega)r_v)$: the two-dimensional base Ricci is proportional to its metric and $g_{vv}=0$. The Christoffel symbol on the base is $\Gamma^v_{vv}=2\partial_v\log\Omega$. Einstein's equation therefore yields
$$\partial_v(\Omega^{-2}r_v)=-4\pi G r\Omega^{-2}T_{vv},$$
and by exchanging $u,v$, the corresponding $u$ equation. For Yang–Mills the null contractions are sums of squared transverse curvature components: in a null frame $T(k,k)=g_{YM}^{-2}\sum_{A=1}^{2}\|F(k,e_A)\|^2\ge0$ because the component in the conjugate null direction multiplies the identically zero $F(k,k)$, and the trace term vanishes. Each normalized radius derivative is nonincreasing along its respective null ray.

## 3. Theorem: two-flux sufficient trapping criterion
Take one common corner $p=(u_1,v_1)$ of a regular rectangle. Define $A_v=(\Omega^{-2}r_v)(u_1,v_0)$ and $A_u=(\Omega^{-2}r_u)(u_0,v_1)$. Put
$$I_v=4\pi G\int_{v_0}^{v_1}r\Omega^{-2}T_{vv}(u_1,v)\,dv,$$
$$I_u=4\pi G\int_{u_0}^{u_1}r\Omega^{-2}T_{uu}(u,v_1)\,du.$$
The constraint and the fundamental theorem of calculus give $(\Omega^{-2}r_v)(p)=A_v-I_v$ and analogously for $u$. If $I_v>A_v$ and $I_u>A_u$, both derivatives are negative, hence both future expansions $2r_v/r$ and $2r_u/r$ are negative. $p$'s symmetry sphere is future trapped; signs are invariant under positive null rescalings. Strict inequalities are needed for strictly trapped rather than marginal surfaces. This is a sufficient conditional criterion, not a theorem that arbitrary Yang–Mills initial data produce trapping.

## 4. Corollary: magnetic amplitude lower bound
In a purely magnetic SU(2) spherical ansatz, in normalized angular basis the mixed angular field strengths have squared norm proportional to $w_v^2$ and $w_v^2\sin^2\theta$ (similarly $u$), where $w$ is the real gauge amplitude. With the coupling and generator normalization absorbed into a fixed $c_{YM}>0$, $T_{vv}=c_{YM}r^{-2}w_v^2$. For a regular ray, define $J_v=\int r\Omega^2\,dv>0$. Weighted Cauchy–Schwarz applied to $w_v/\sqrt{r\Omega^2}$ and $\sqrt{r\Omega^2}$ gives
$$I_v\ge 4\pi G c_{YM}\frac{(w(u_1,v_1)-w(u_1,v_0))^2}{J_v}.$$
The identical derivation holds along the other ray. If both displayed lower bounds strictly exceed the corresponding $A$, trapping follows. The bound is gauge-ansatz specific; the flux itself is gauge invariant. Equality requires $w_v$ proportional to $r\Omega^2$ along that ray. A closed amplitude excursion can have zero bound despite positive flux, so it is not necessary.

## 5. Counterexamples and evidence
A radial embedded Abelian electric field can have nonzero energy density but zero radial null flux; the transverse $F(k,e_A)$ vanish. Thus generic heavy interaction or high energy density alone does not force radial null focusing through these constraints. The identity $1-2Gm_H/r=-4\Omega^{-2}r_ur_v$ implies a positive product if $2Gm_H>r$, but the product alone cannot distinguish future trapped from past trapped spheres. The numerical example integrates toy weights $r\Omega^2=1+st$, $w'=a(1+t)$ on $[0,1]$, normalized prefactor 1, 16 distinct cases. It checks all weighted lower bounds and one mock common-corner sign criterion. The illustrative outgoing and incoming normalized signs are -4.0493 and -0.8873 in an arbitrary labeling. They are not a solved EYM geometry. Run python3 experiments/run.py and python3 tests/test_regression.py; 17 checks. Lean candidates certify strict sign reduction for exact integer budgets, not the geometric derivation.

## 6. Remaining CCGV-11C
Prove existence and controlled continuation of compatible characteristic EYM data meeting both bounds on a common rectangle, including $r>0$, gauge regularity, and upper estimates for $J_u,J_v$. Investigate constraints at the center and whether one flux can be guaranteed by transport. Do not claim a Yang–Mills mass gap or generic black-hole formation.

## References and disclosure
1. L. M. Burko and A. Ori, eds., *Internal Structure of Black Holes and Spacetime Singularities*, 1997 (double-null formulations).
2. L. Kehrberger, *The Case Against Smooth Null Infinity I*, <https://doi.org/10.1007/s00023-021-01108-2> (double-null spherical Einstein equations, different matter).
3. M. S. Volkov and D. V. Gal'tsov, *Gravitating non-Abelian solitons and black holes with Yang–Mills fields*, Physics Reports 319 (1999), 1–83.
4. Original hypothesis: <https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16>.

Owner supplied research direction; substantial ChatGPT assistance with derivations, manuscript and mock numerical evidence. Human review pending.
