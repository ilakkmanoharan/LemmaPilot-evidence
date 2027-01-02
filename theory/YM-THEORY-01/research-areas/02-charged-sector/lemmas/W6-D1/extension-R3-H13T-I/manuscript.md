---
title: "H13T-I: Wilson neutral-bridge occupation from center-fixed flat connections"
author: "Ilakkuvaselvi Manoharan (research direction; AI-assisted derivation)"
date: "30 December 2026"
geometry: margin=0.85in
fontsize: 10pt
---

**W6-D1.R3.H13T-I | task3.1.1 | v0.1 | finite-cutoff analytic checkpoint.** Substantial AI assistance in derivation/writing; independent mathematical review and manuscript-specific human attestation not recorded. Full physical uniform occupation and Yang--Mills mass gap remain open. This manuscript is a review candidate, not a journal submission or acceptance.

## Abstract

We obtain an actual interacting finite Wilson neutral-bridge occupation estimate, conditional only on the finite stationary transfer construction in H13T and the character semigroup in H13T-H. For each nontrivial center character choose a flat SU(2) configuration fixed modulo gauge by a twist of negative character. A product Haar neighborhood of this configuration gives a uniform-in-endpoints good transition event. Conditioning the neutral bridge on its even skeleton produces independent midpoint fields and an explicit lower bound on each midpoint event, yielding exponential-in-time occupation and character damping. The resulting certified lower bound degenerates rapidly under cubic physical weak-coupling scaling, so it is not a continuum-uniform estimate. A localized midpoint lower bound is the sharpened open obligation.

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

## 3. R02.H01: neutral-bridge midpoint conditional occupation

For a bridge of m steps, $k=\lfloor m/2\rfloor$. Condition on the even-indexed fields $x_0,x_2,\ldots,x_{2k}$ and the endpoint $x_m$ if odd m. Exactly the k odd internal midpoints become conditionally independent, each with density proportional to $L_0(x_{2j},y)L_0(y,x_{2j+2})$ relative to product Haar. This follows directly from the factorized bridge density, including the final edge if m odd. The bounds of section 1 give uniformly in the even fields

$$\Pr(x_{2j+1}\in U_\delta\mid\text{even skeleton})\ge p_\delta
=e^{-4\beta(P+E)}(8\delta^3/(3\pi^3))^E.$$

Each good midpoint makes *both* incident edges good, hence with $N_\chi$ the number of good edges, $N_\chi\ge 2\sum_{j=0}^{k-1}I_j$. For $t>0$, conditional independence and the uniform probability lower bound give

$$\Pr(N_\chi<2\ell)\le e^{t\ell}(1-p_\delta+p_\delta e^{-t})^k$$

for integer $0\le\ell\le k$ (also bound by one). Indeed $N<2\ell$ implies $\sum I_j<\ell$, and Markov on $e^{-t\sum I_j}$ gives the displayed inequality. This is a genuine Wilson conditional bridge estimate, not a synthetic random-walk substitute.

Even more directly, conditional on the even skeleton the product of paired contrasts has conditional expectation at most $(1-p_\delta(1-\rho^2))^k$: on a good midpoint the two-edge product is at most $\rho^2$, and elsewhere at most one. A possible remaining edge is bounded by one. The H13T-H signed semigroup bound implies

$$\frac{|K_{\chi,m}^{\rm stationary}(x,y)|}{K_{0,m}^{\rm stationary}(x,y)}
\le (1-p_\delta(1-\rho^2))^{\lfloor m/2\rfloor}.$$

All inequalities are finite-cutoff and endpoint-uniform. They do not assume a charged mass gap. Conditioning reduces dependence but does not make odd fields independent without the even skeleton.

## 4. Physical scaling and next decisive obligations

For a cubic L-by-L-by-L lattice, E,P are order $L^3$ and $\delta$ is order $(\beta E)^{-1}$ at weak coupling. In the physical window $m=O(L)$ and increasing beta, the explicit guaranteed $p_\delta$ decays at least exponentially rapidly in $\beta(P+E)$; $m p_\delta\to0$ for this guarantee. Therefore this estimate cannot establish a strictly positive continuum damping exponent. This is a limitation of the bound, **not** a proof that the actual neutral bridge has tiny good-step occupation or that no mass gap exists.

New precise objectives:

- I1: replace the all-link Haar ball by a gauge-invariant localized good midpoint tube with weaker contrast but favorable volume/scaling cost under the true conditional bridge. Quantify the tradeoff $p_a(1-\rho_a^2)$.
- I2: derive lower bounds for the actual two-step conditional bridge probability using localized/distributed twist geometry and Gibbs conditional laws instead of the global $e^{-4\beta(P+E)}$ density comparison; handle arbitrary even endpoints without a circular mass-gap assumption.
- I3: independently check the finite SU(2) fixed-point/Haar arguments and formalize the scalar product contraction plus conditional integration steps. Prove exact scope; do not promote to the continuum statement.

The target is a favorable $m(a)p_a(1-\rho_a^2)$ or an alternative signed cancellation estimate sufficient for the existing physical inverse-moment budget. Other W6-E1, W6-54, W6-55 and continuum reconstruction remain independent.

## 5. Evidence and limitations

Analytic derivations are stated in Sections 1--3 and companion papers. The supplied Python rational checks validate scalar two-edge comparison and product inequalities only, not SU(2) integration or physical data. The supplied Lean file is a **candidate**, pending actual pinned kernel and axiom checks; the geometric measure statements are not formalized. No upstream target or independent novelty audit established. No peer-reviewed or formal upstream acceptance claimed.

References: H13T finite stationary Wilson lift, [YangMillsResearch PR 92](https://github.com/ilakkmanoharan/YangMillsResearch/pull/92); H13T-H neutral majorant, [PR 118](https://github.com/ilakkmanoharan/YangMillsResearch/pull/118), exact predecessor 2348d2ba5b955f22523f93de1c1d3f0a408260e3; K. Osterwalder and E. Seiler, Gauge field theories on a lattice, Ann. Phys. 110 (1978), 440--471, DOI 10.1016/0003-4916(78)90039-8 (background, not proof of this new bound). Related H13T-E obstruction, [PR 108](https://github.com/ilakkmanoharan/YangMillsResearch/pull/108). Earlier owner work is not independent validation.
