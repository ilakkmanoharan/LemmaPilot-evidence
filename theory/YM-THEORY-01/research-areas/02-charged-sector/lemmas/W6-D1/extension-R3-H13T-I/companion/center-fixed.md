---
title: "R01.H01 — Center-fixed flat connections and good midpoint neighborhoods"
author: "Ilakkuvaselvi Manoharan (research direction; AI-assisted derivation)"
date: "30 December 2026"
geometry: margin=0.85in
fontsize: 10pt
---

**W6-D1.R3.H13T-I | task3.1.1 | v0.1 | finite-cutoff analytic checkpoint.** Substantial AI assistance in derivation/writing; independent mathematical review and manuscript-specific human attestation not recorded. Full physical uniform occupation and Yang--Mills mass gap remain open. This manuscript is a review candidate, not a journal submission or acceptance.


**Scope:** finite analytic, not Lean-verified or continuum-uniform. No manuscript-specific human review recorded. See parent H13T-I for full limitations.

## 1. Exact setting and neutral bridge

Use the H13T finite nondegenerate periodic three-dimensional spatial lattice with E spatial links and P plaquettes. Let X be raw SU(2) link configurations, dx normalized independent Haar, V the sum of normalized spatial plaquette traces, and t_e the normalized temporal plaquette trace. For beta > 0,

$$ K(x,y)=e^{\beta(V(x)+V(y))/2}\int e^{\beta\sum_e t_e(x,v,y)}dv. $$

Then $e^{-\beta(P+E)}\le K(x,y)\le e^{\beta(P+E)}$. H13T assumes/constructs the positive invariant ground state $h$, eigenvalue $\lambda$, and stationary $\mu=h^2dx$. Let $G$ be the group of flat center twists and write $L_\chi=|G|^{-1}\sum_g\chi(g)K(x,R_g y)$; $L_0$ is positive. The kernel relative to $\mu$ is $K(x,y)/(\lambda h(x)h(y))$; since $h$ is twist-invariant, $c_\chi=|L_\chi|/L_0$ is precisely the H13T-H one-step contrast. In the neutral bridge with fixed endpoints, the factors $h$ and $\lambda$ telescope against the intermediate $h^2dx$ densities, leaving density proportional to $\prod L_0$ with respect to raw intermediate product Haar. Gauge invariant functions can be computed in this lift; no assumption of independent bridge links is made.

## 2. R01.H01: explicit center-fixed good midpoint

Take any nontrivial character $\chi$ and choose a flat seam twist $s$ with $\chi(s)=-1$. In standard torus seam coordinates construct $y_*$ having identity on every link except the seams in the directions in $s$, assigning the commuting matrix $J=i\sigma_3$ on these positive oriented seam links (reverse oriented links are inverses). Seams are flat and commute, so all plaquette holonomies are identity. Global gauge conjugation by $W=i\sigma_1$ sends $J$ to $-J$ and fixes identity. Thus $W R_s y_* W^{-1}=y_*$ exactly. This is a configuration fixed *modulo gauge*, not an assertion that arbitrary gauge holonomies are fixed.

Let $U_\delta=\{y:\max_e\|y_e-(y_*)_e\|_{op}\le\delta\}$ with $0<\delta\le1$. Conjugation and sign twists are isometries, so $\|y_e-(W R_s y W^{-1})_e\|_{op}\le2\delta$. The spatial plaquette weight is unchanged exactly under flat center twist and gauge transformations. For each temporal trace $t_e$, its variation when the endpoint link changes by at most $2\delta$ is at most $2\delta$, since the other matrices are unitary and $|\operatorname{ReTr}A|/2\le\|A\|_{op}$. Independent endpoint gauge invariance and pairing $g$ with $g+s$ therefore give both directed ratios

$$\frac{K(x,R_g y)}{K(x,R_{g+s}y)}\in[e^{-2\beta E\delta}, e^{2\beta E\delta}].$$

In a pair of positive weights with ratio at most $A$ in either direction, $|a-b|/(a+b)\le(A-1)/(A+1)$. Sum paired weights, using the sign reversal, to obtain for all x and $y\in U_\delta$:
$$c_\chi(x,y)\le\rho=\tanh(\beta E\delta).$$
The same holds for $c_\chi(y,z)$ by symmetry (flat twists preserve the measure and simultaneous kernel invariance, and all characters are real). In particular choose $\delta=\min(1,1/(2\beta E))$ so $\rho\le\tanh(1/2)<1$.

For normalized Haar on SU(2), the operator norm distance to identity equals Euclidean chord distance on the unit 3-sphere. Its ball has radius angle $2\arcsin(\delta/2)\ge\delta$; the radial density is $(2/\pi)\sin^2 u$. On $[0,\delta]$ use $\sin u\ge 2u/\pi$, giving each link ball mass at least $8\delta^3/(3\pi^3)$. Consequently $\nu(U_\delta)\ge(8\delta^3/(3\pi^3))^E$ for normalized product Haar $\nu$. No physical typicality claim follows.

## 5. Evidence and limitations

Analytic derivations are stated in Sections 1--3 and companion papers. The supplied Python rational checks validate scalar two-edge comparison and product inequalities only, not SU(2) integration or physical data. The supplied Lean file is a **candidate**, pending actual pinned kernel and axiom checks; the geometric measure statements are not formalized. No upstream target or independent novelty audit established. No peer-reviewed or formal upstream acceptance claimed.

References: H13T finite stationary Wilson lift, [YangMillsResearch PR 92](https://github.com/ilakkmanoharan/YangMillsResearch/pull/92); H13T-H neutral majorant, [PR 118](https://github.com/ilakkmanoharan/YangMillsResearch/pull/118), exact predecessor 2348d2ba5b955f22523f93de1c1d3f0a408260e3; K. Osterwalder and E. Seiler, Gauge field theories on a lattice, Ann. Phys. 110 (1978), 440--471, DOI 10.1016/0003-4916(78)90039-8 (background, not proof of this new bound). Related H13T-E obstruction, [PR 108](https://github.com/ilakkmanoharan/YangMillsResearch/pull/108). Earlier owner work is not independent validation.
