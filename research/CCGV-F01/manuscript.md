---
title: 'CCGV-F01: Real-analysis decomposition and normalized eight-vortex collision separation'
author: 'Ilakkuvaselvi Manoharan (research-program owner; AI-assisted research draft)'
date: '27 December 2026 | v0.1'
---
ORCID: <https://orcid.org/0009-0008-8073-5416>. Companion to the four CCGV B-stage papers; preprint draft, independent review pending. AI assistance includes derivation, formalization and writing; author review of the earlier B papers was expressly confirmed, not automatically extended to this new paper.

## Abstract
We decompose the earlier CCGV analytical reductions into real-valued proof obligations and an actual interval-integral calculus layer. Separately we connect the rotating-attractor program to the published open classification of eight equal point vortices by deriving a crude uniform collision-separation bound for normalized relative equilibria. This does not enumerate or prove finiteness of relative equilibria. Candidate Lean statements and proofs are supplied, with verification status in the audit.

## 1. Research questions and exact hypotheses
F01.1: certify real dispersion and shear statements from CCGV-07B. Given nonnegative epicycle frequency $\kappa$ and $A=\pi G\Sigma_0$, pressure $c>0$, radial wavenumber magnitude $k\ge0$, define $D=\kappa^2+c^2 k^2-2Ak$. Nonaxisymmetric wave amplitudes obey the linear ODEs of 07B; their derivative predicate appears explicitly in the source. Existence and the derivation from Euler–Poisson remain open formal dependencies.

F01.2: verify Lorentz algebra and interaction rate scaling. Use signature $(-+++)$ and a boost along one axis with $\gamma^2(1-\beta^2)=1$. A fixed nonzero scalar collision rate $W$ scales under a uniform cross-section multiplier $s$. Covariant mass-shell measure and Bianchi coupling still require a full geometric formalization.

F01.3: verify the interval-calculus consequence of the double-null constraints; suppose $Q'=-F$ on a closed interval, $F$ interval-integrable. For the weighted bound, assume $a\le b$, $w>0$ on $[a,b]$, $x,w,x^2/w$ interval-integrable, and $J=\int w>0$. In the physical application $x=w_{YM}'$ and the weight $w=r\Omega^2$. Coupled Einstein–Yang–Mills existence is not assumed proved.

F01.4: verify the real lensing nuisance scaling for $M=\pi\sigma^2 R/G$ with physical $G,R,\sigma>0$. Astrophysical data analysis and the projection formula are separate dependencies.

## 2. Elementary real lemmas
The identity $c^2D=(c^2k-A)^2+(\kappa c)^2-A^2$ gives a nonnegative dispersion if $A\le\kappa c$; at $k=A/c^2$, $D=\kappa^2-A^2/c^2$. A direct expansion of the boost shows that the time/longitudinal part of the Minkowski product is multiplied by $\gamma^2(1-\beta^2)=1$. The remaining components do not change. Integration is linear under constant scaling; hence $(E,W)\ne(E,sW)$ when $W>0$ and $s\ne1$. In the SIS proxy, replacing $\sigma$ by $k\sigma$ multiplies mass by $k^2$.

## 3. Real continuum flux inequality
The fundamental theorem of calculus gives $Q(b)=Q(a)-\int_a^b F$. Applying it to both future rays at a common corner gives negative normalized expansions if both fluxes exceed their respective initial expansions. For $J=\int w>0$, $D=\int x$ and $I=\int x^2/w$, set $c=D/J$. The nonnegative integral
$$0\le\int_a^b (x-cw)^2/w=I-2cD+c^2J$$
implies $D^2\le IJ$. This is a real interval-integral bound, not a finite arithmetic proxy. The geometric derivation of the null constraints and their common-corner compatibility are separate obligations.

## 4. Eight-vortex target and normalization
The registered LeftToSolve physics problem asks for the complete count of relative equilibria of eight identical point vortices, up to translations, orthogonal maps, scaling and relabeling. Its source reports only partial known classes; the official checker requires a certified exhaustive finite upper bound or an exact count [1]. Work with $N=8$, distinct points $p_i\in\mathbb R^2$, centroid zero and $\sum |p_i|^2=1$. The equilibrium equations read
$$\sum_{j\ne i}(p_i-p_j)/|p_i-p_j|^2=\lambda p_i.$$
Summing the dot product with $p_i$ pairs each interaction with its reverse to give $\lambda=N(N-1)/2=28$. Center and scale normalization are valid because all points are distinct; a common positive scale rescales $\lambda$ inversely quadratically. Equivalent normalized shapes can be represented by equality of all pairwise squared distances after relabeling, which determines an orthogonal congruence for centered configurations. The Lean source encodes the normalized classification predicate, including pairwise inequivalent representatives and coverage. The normalization and distance-matrix congruence proofs remain to formalize.

## 5. Theorem: collision separation (analytical reduction)
Let $\delta=\min_{i<j}|p_i-p_j|>0$. Construct the graph at radius $r_j=32^j\delta$, with edges for distance at most $r_j$. Follow the connected component containing a closest pair. Its size starts at at least 2 and increases at most 6 times. Among the seven consecutive comparisons from $j=0$ to $6$ at least one pair of components is equal. For such $j$, call the component $S$, $m=|S|$, $r=r_j$. Its diameter is at most $(m-1)r$, using a path with at most $m-1$ edges; hence $|p_i-c_S|\le(m-1)r$, where $c_S$ is the component centroid. Every cross-component distance exceeds $32r$.

Take dot products of the equilibrium equations on $S$ with $p_i-c_S$ and sum. Internal unordered pairs each contribute exactly 1; the centered terms sum to zero. Therefore
$$28\sum_{i\in S}|p_i-c_S|^2=m(m-1)/2+E$$
with external sum $E$ bounded in absolute value by $m(8-m)(m-1)/32$. Since $8-m\le6$, this is at most $m(m-1)/4$ (indeed $6/32<1/4$). Thus $m(m-1)/4\le28m(m-1)^2r^2$ and $1\le112(m-1)r^2\le784r^2$. As $r>0$, $r\ge1/28$. From $j\le6$ we conclude
$$\delta\ge\frac{1}{28\cdot32^6}.$$
The case $S$ contains all vortices has empty external sum and also satisfies the proof. All coordinates have absolute value at most 1 by normalization.

This establishes compact, collision-excluded normalized configuration space for equilibrium search, a prerequisite of interval certificates. It gives no isolation of zeros, no orbit count, and no finite upper bound on the number of equivalence classes. Compactness alone does not imply finiteness; a compact curve is a counterexample. No novelty claim is made for general collision compactness. The specific constructive constant is deliberately crude. The checker cannot treat this standalone reduction as a solution to the registered target.

## 6. Formalization dependency DAG and scope
Disk: real identity → stability bound → time derivatives → linear Euler–Poisson derivation → nonlinear PDE. Workload: Lorentz algebra → scalar integral → invariant mass-shell measure → conserved action. Yang–Mills: FTC → common-corner signs → weighted integral → geometry → coupled existence. Observation: real SIS scaling → Abel projection → full likelihood. Vortices: centroid normalization → pair symmetry → graph plateau → centroid diameter → external estimate → gap → symmetry-reduced polynomial system → covering/isolation certificate → exact classification.

The supplied Lean file targets real algebra, actual interval integrals, definitions of shearing waves and normalized configurations, and the last algebraic step of the collision separation proof. It does not formalize the entire graph/geometry reduction yet. Exact compiler and audit status are recorded in LEAN_AUDIT.md. No unproved open proposition is disguised as a theorem.

## 7. Reproducibility
Run python3 experiments/run.py and python3 tests/test_regression.py. The experiment verifies only the exact rational numerical constants and pigeonhole count; it is not a search of eight-vortex roots. Lean toolchain 4.33.1 and Mathlib commit 0df444a360eaa60ab8c11dca51a86af692955474; in lean/ run lake update, lake exe cache get, lake env lean Continuum.lean. No sorry/admit/added axiom in candidate source. CI status must be checked.

## References and disclosure
1. LeftToSolve, *The complete list of relative equilibria of eight identical point vortices in the plane*, <https://lefttosolve.com/physics/p/relative-equilibria-eight-identical-point-vortices>.
2. J.-C. Faugère and L. Svartz, ISSAC 2012, <https://doi.org/10.1145/2442829.2442856>.
3. CCGV B-stage source and earlier reductions: <https://github.com/ilakkmanoharan/ilak-conjectures/pull/21>, <https://github.com/ilakkmanoharan/ilak-conjectures/pull/19>, <https://github.com/ilakkmanoharan/ilak-conjectures/pull/18>, <https://github.com/ilakkmanoharan/ilak-conjectures/pull/20>.
4. Original hypothesis: <https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16>.

Owner supplied the research direction and authorization for previous manuscripts; ChatGPT assisted this new reduction and source. The current paper requires its own review, independent mathematical feedback and verification before final venue publication.
