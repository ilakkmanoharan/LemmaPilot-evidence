---
title: "Action-Budget Partitions and Coarse-Transfer Gap Comparison"
subtitle: "Historical lemma YM-53B.6f | Standalone research preprint"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "28 December 2026 (reconciled from 24 December 2026 research)"
geometry: margin=1in
fontsize: 11pt
colorlinks: true
---

# Abstract

We isolate a finite-cutoff comparison theorem from the earlier Wilson action-budget research: cells with a fixed total kinetic-action oscillation budget yield a uniform within-cell transition-row comparison, even when arbitrary positive spatial interactions and the ground-state tilt are retained. Reversibility and two-sided averaging yield a lower Dirichlet-form comparison with the exact compressed transfer. The full centered physical gap is comparable to the coarse gap, up to an explicit constant independent of lattice size and coupling when the cells refine with the total action budget. Uniform mixing of the exact coarse labels at microscopic order \(a\) remains open. Restricted natural-number order certificates were historically Lean checked; the measure-theoretic and operator statements are analytical proofs.

# 1. Definitions and assumptions

Let \(G\) be a compact matrix group with a faithful \(d\)-dimensional unitary representation \(\rho\), let \(X=G^J\) for a finite number \(J\) of positively oriented spatial links, and let \(\lambda\) be product normalized Haar measure. Let \(V(g)=1-\Re\operatorname{Tr}(\rho(g))/d\) and define
\(d_R(u,v)=\|\rho(u)-\rho(v)\|_{\rm op}\).
For \(\beta>0\) consider the symmetric positive-kernel finite Wilson transfer
\[
T(x,y)=W(x)^{1/2} K(x,y) W(y)^{1/2},
\quad
K(x,y)=\int e^{-\beta\sum_i V(x_i(u.y)_i^{-1})}\,du.
\]
Here \(W\) is the actual strictly positive spatial Boltzmann factor and \(u\) ranges over the normalized finite-lattice gauge-group Haar measure. The proof also works without gauge projection for a symmetric temporal-gauge kernel with the same row oscillation. We assume the normalized positive eigenfunction \(h\) and eigenvalue \(\Lambda>0\) satisfy \(Th=\Lambda h\), and that the resulting transfer is positive semidefinite on the Hilbert space under consideration. The ground-state Markov operator is
\[
P(x,dy)=T(x,y)h(y)\lambda(dy)/(\Lambda h(x)),
\qquad \pi=h^2\lambda.
\]
Stationarity and reversibility follow from symmetry and the eigenfunction identity. Positivity is used for the gap-to-norm identification, not for the form comparison. At finite cutoff these are assumptions or standard transfer properties, not a continuum construction.

Fix \(\eta>0\). Partition each group factor into finitely many measurable cells of positive Haar mass (discard null sets), so every product cell \(C_z\) satisfies
\[
\beta\sum_i {\rm diam}_{d_R}(C_{z_i})\le\eta.
\]
Compactness allows such partitions with per-link diameter at most \(\eta/(\beta J)\). Thus the label count can grow very rapidly as cutoff or volume changes. Let \(Z(x)\) be the product label, \(E\) the \(L^2(\pi)\) orthogonal conditional expectation onto label-measurable functions, and \(Q=I-E\).

# 2. Focal lemma

**Theorem (uniform action-budget coarse-transfer comparison).** Set \(d_0=e^{-2\eta}\), \(\theta=d_0^2=e^{-4\eta}\). For every integer \(b\ge1\), define \(P_{c,b}=EP^bE\) on the label space. Then
\[
\langle f,(I-P^b)f\rangle_\pi\ge
\theta\big(\|Qf\|_\pi^2+\langle Ef,(I-P_{c,b})Ef\rangle_\pi\big).
\]
If \(P\) is positive semidefinite and the auxiliary centered label space is nontrivial, let \(g_b=1-\|P^b\|_0\) and \(B_b=1-\|P_{c,b}\|_0\), with norms on their corresponding centered spaces. Then
\[
\boxed{\theta B_b\le g_b\le B_b}.
\]
When the label space is trivial the lower bound holds with \(B_b=1\); the upper bound \(g_b\le1\) is automatic. The operator \(P_{c,b}\) is the compression of the physical \(b\)-step transfer, not necessarily the \(b\)-th power of the one-step compression.

# 3. Proof via exact reductions

**R1: oscillation and row domination.** For \(x,x'\) in a common product cell and arbitrary \(y,u\), the unitary representation, trace bound \(|\operatorname{Tr}A|/d\le\|A\|_{\rm op}\), and right multiplication by a unitary imply
\[
\left|\beta\sum_i[V(x_i(u.y)_i^{-1})-V(x'_i(u.y)_i^{-1})]\right|\le\eta.
\]
Exponentiating and integrating gives two-sided ratios of \(K(x,y)\) and \(K(x',y)\) between \(e^{-\eta}\) and \(e^\eta\). With
\(N(x)=\int K(x,y)W(y)^{1/2}h(y)\lambda(dy)\),
the same ratios hold for \(N\); the eigenfunction identity cancels the \(x\)-specific spatial weight and tilt:
\[
P(x,dy)=K(x,y)W(y)^{1/2}h(y)\lambda(dy)/N(x).
\]
Thus \(P(x,\cdot)\ge d_0P(x',\cdot)\) for same-cell pairs, as measures. Integrating the same continuation kernel proves the comparison for every \(P^b\), and for the entire future Markov history from step one. The analogous reversible past/future product comparison gives factor \(d_0^2\).

A consequence for a future statistic \(Y\) is conditional posterior domination \(\mathrm{law}(X_0\mid Z,Y)\ge d_0\mathrm{law}(X_0\mid Z)\), almost surely, using the mixture within each prior label fiber. The infimum-over-constants variance formula gives \(E\,\mathrm{Var}(f(X_0)\mid Z,Y)\ge d_0\|Qf\|^2\). This is a finite-cutoff statement about the refined labels, not older large-diameter charts.

**R2: double endpoint comparison.** Let \(p_b\) denote the \(P^b\) density relative to \(\pi\). Reversibility yields symmetry \(\pi\otimes\pi\)-almost everywhere. Applying R1 in the first coordinate and using symmetry in the second gives \(p_b(x,y)\ge d_0^2 p_b(x',y')\) for almost every pair of points within their respective endpoint labels. Average over the independent \(\pi\)-conditional fibers to obtain \(p_b(x,y)\ge\theta p_{c,b}(Z(x),Z(y))\). Here \(p_{c,b}\) is the density of the lifted \(EP^bE\); it is constant on both labels and exactly the averaged density. No approximation of the spatial action was used.

Since \(0<\theta<1\), the residual kernel \(R_b=(P^b-\theta EP^bE)/(1-\theta)\) is nonnegative, has row sums one, and is stationary reversible. It need not be positive semidefinite. Any reversible stationary Markov kernel has nonnegative Dirichlet energy, by the identity
\[
\langle f,(I-R_b)f\rangle=\tfrac12\int|f(x)-f(y)|^2\,\pi(dx)R_b(x,dy).
\]
This proves the form comparison after decomposing \(f=Ef+Qf\). Orthogonality eliminates the cross term of the lifted coarse form.

**R3: variational gap.** For centered \(f\), both \(Ef\) and \(Qf\) are centered. Positivity of \(P^b\) and its compression identifies their centered gaps with the Rayleigh-form infima. Because \(B_b\in[0,1]\), the lower bound gives energy at least \(\theta B_b(\|Qf\|^2+\|Ef\|^2)\). Restricting the full Rayleigh infimum to centered label functions gives the upper bound. If \(P\) is gauge-projected and kills the orthogonal complement of the physical subspace, that complement contributes gap one; the auxiliary centered full-space norm equals the physical centered norm. In other settings do not silently equate the auxiliary and physical gaps.

# 4. Microscopic criterion and unresolved gate

**R4 (conditional passage to fixed physical time).** If the one-step compressed gap satisfies \(B_1(a,V)\ge c a\) uniformly on the required ordered volume/cutoff tails, with \(c>0\), then
\[
\|P^{\lceil\tau/a\rceil}\|_0\le
(1-\theta c a)^{\lceil\tau/a\rceil}\le e^{-\theta c\tau}
\]
for sufficiently small \(a\). Conversely, a uniform contraction \(q<1\) at \(b=\lceil\tau/a\rceil\) yields \(g_1\ge1-q^{1/b}\), bounded below by a positive constant times \(a\) for small \(a\) (for \(q=0\) the bound is trivial; otherwise use \(1-e^{-x}\sim x\)). Since \(B_1\ge g_1\), the microscopic label-gap order is necessary as well as sufficient, up to constants at this refined interface.

**Open R4.H2.** Establish \(B_1(a,V)\ge c a\) for the actual interacting Wilson label chain. Finiteness of the label set, positivity at any fixed cutoff, and the refined within-cell form comparison do not supply this mesh-uniform bound. The cell width can be \(O((\beta J)^{-1})\), much smaller than conventional weak-coupling charts. No claim of efficient RG, continuum-limit existence, relativistic reconstruction or a mass-gap solution follows.

# 5. Formal verification boundaries

The original exact `ActionBudgetScalar.lean` contains historically checked natural-number statements `two_sided_positive`, `two_sided_budget`, `coarse_fine_energy` and `strict_physical_budget`. They certify only division-free order propagation and strict scalar slack; they do not certify Haar-integral comparison, measure disintegration, reversibility, Hilbert-space positivity, spectral calculus, or exponential time passage. Exact historical source, per-declaration named axiom outputs and source hashes accompany the paper. Reproduce using `lean +leanprover/lean4:v4.33.1 ActionBudgetScalar.lean`. Additional historical declarations in that file are retained unchanged but concern other research targets. Finite rational regression checks the scalar certificates; no simulation of the interacting continuum or new kernel run is asserted.

# References and provenance

- I. Manoharan, *Action-budget refinement, physical coarse transfer and time-axis reconstruction*, 24 Dec 2026, sections 1-2. [Original public archived note](https://github.com/ilakkmanoharan/YangMillsResearch/blob/535af49495b4c692719b422ac841f1da147c23d0/archive/research/yang-mills-wilson-2026-12-24/ActionBudgetCoarseTransfer.md).
- [ilak-conjectures PR 6](https://github.com/ilakkmanoharan/ilak-conjectures/pull/6) and [LemmaLib PR 23](https://github.com/ilakkmanoharan/lemmalib/pull/23), historical source provenance.
- Related later work: [Conditional microscopic and physical spectral-gap assembly](https://sci-layer.vercel.app/articles/ym-l5f-conditional-spectral-gap). This edition isolates the action-budget comparison and does not republish the later assembly theorem as a separate result.

**Disclosure.** Human-directed research by Ilakkuvaselvi Manoharan, assisted by AI for derivation review, drafting and formalization. Archival research preprint, not independently refereed. The uniform physical hypotheses remain open.
