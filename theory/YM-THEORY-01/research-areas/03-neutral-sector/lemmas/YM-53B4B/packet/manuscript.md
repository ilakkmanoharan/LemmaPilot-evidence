---
title: "Quadratic Interscale Leakage and Uniform Conditional-Channel Contraction"
subtitle: "Historical lemma YM-53B.4b | Standalone research preprint"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "28 December 2026 (reconciled from 24 December 2026 research)"
geometry: margin=1in
fontsize: 11pt
colorlinks: true
---

# Abstract

A conditional expectation between two Hilbert spaces may be compressed along nested orthogonal scales. This note reconstructs an independent analytical lemma from the author's earlier Wilson chart-RG research: if the original coarse channel has norm at most \(q_0<1\), new diagonal detail blocks have norm at most \(d_*<q_0\), and the two leakage blocks coupling each new scale to **all** preceding scales have norms at most \(e_j\), then the full finite-scale compression has norm at most \(q_0+\sum_{j\leq J}e_j^2/(q_0-d_*)\). The criterion requires a strict cumulative slack, not summability of the leakage amplitudes. A discrete, division-free determinant and slack proof was previously checked by Lean. The continuous operator statement is proved analytically here, not formalized in Lean. Establishing its actual continuum-uniform Wilson inputs remains open.

# 1. Background and definitions

Let \(U,V\) be real or complex Hilbert spaces and \(C:U\to V\) a bounded linear operator. For a conditional-expectation channel in a joint probability law, \(U,V\) can be the two centered \(L^2\) spaces; \(C f=E[f(X)\mid Y]\) is a contraction by Jensen's inequality. No symmetry of \(C\) is required.

For fixed finite \(J\), let
\[
U^{(j)}=\bigoplus_{i=0}^j U_i,\qquad
V^{(j)}=\bigoplus_{i=0}^j V_i
\]
be closed orthogonal sums, with corresponding orthogonal projections. Define \(C_j=P_{V^{(j)}}C|_{U^{(j)}}\); its old-old block at step \(j\) is \(C_{j-1}\). Let \(D_j:U_j\to V_j\) be its new-new block, \(A_j:U_j\to V^{(j-1)}\) and \(B_j:U^{(j-1)}\to V_j\) its off-diagonal blocks. These are actual compressions, not independent surrogate probability laws.

Assume \(0\le d_*<q_0<1,\ \|C_0\|\le q_0,\ \|D_j\|\le d_*\), and
\[
\max(\|A_j\|,\|B_j\|)\le e_j,\qquad e_j\ge0.
\]
The leakage bound concerns the entire old subspace in each direction. Put \(g=q_0-d_*>0\).

# 2. Focal lemma and proof

**Theorem (quadratic leakage).** Under the preceding assumptions,
\[
\boxed{\|C_J\|\le q_J=q_0+\frac{1}{g}\sum_{j=1}^J e_j^2.}
\]
In particular if \(\sum_{j=1}^J e_j^2\le S<g(1-q_0)\) uniformly in \(J\), then \(\|C_J\|\le q_0+S/g<1\).

**Reduction R1: block-norm domination.** Suppose \(\|C_{j-1}\|\le r\). For \(u\in U^{(j-1)},v\in U_j\), the two orthogonal output components satisfy
\[
\|C_{j-1}u+A_jv\|\le r\|u\|+e_j\|v\|,
\qquad
\|B_ju+D_jv\|\le e_j\|u\|+d_*\|v\|.
\]
By Pythagoras, \(\|C_j\|\le \|M_j\|_2\) with
\(M_j=\begin{pmatrix}r&e_j\\e_j&d_*\end{pmatrix}\).
The vector of input norms has Euclidean norm \(\|(u,v)\|\). This argument works for different input/output spaces and does not require commuting projections or a self-adjoint channel.

**Reduction R2: quadratic pivot.** All entries of \(M_j\) are nonnegative, so for a real vector \(x\), \(|x^\top M_jx|\le |x|^\top M_j|x|\). Hence its symmetric operator norm is its largest eigenvalue (the same reasoning or spectral theorem covers complex vectors). Take \(r=q_{j-1}\), \(\delta=e_j^2/g\), \(q=r+\delta\). The matrix
\[
qI-M_j=\begin{pmatrix}\delta&-e_j\\-e_j&q-d_*\end{pmatrix}
\]
has nonnegative diagonal and determinant
\(\delta(q-d_*)-e_j^2\ge \delta g-e_j^2=0\). It is positive semidefinite, including when \(e_j=0\), giving \(\|M_j\|_2\le q\). The induction begins at \(q_0\) and yields the displayed bound. The determinant fact itself can be checked by completing the square when the upper diagonal entry is positive; if it vanishes, the nonnegative determinant forces the off-diagonal entry to vanish.

**Reduction R3: strict slack.** Since \(g>0\), \(S<g(1-q_0)\) is equivalent to \(q_0+S/g<1\). The strict inequality is essential to this sufficient certificate. A weak inequality does not furnish a gap margin. If the compressions converge strongly on dense orthogonal unions then \(\|C\|\le q_0+S/g\): for a vector of finite scale support, the output projections converge in norm, and density and boundedness extend the bound. Completeness of the unions is a separate assumption.

# 3. Refinements and limitations

The exact one-step comparison is
\[
\lambda_+(r,d,e)=\frac{r+d+\sqrt{(r-d)^2+4e^2}}2 .
\]
This follows directly from the characteristic polynomial. When \(r>d\),
\(\lambda_+-r=2e^2/(\sqrt{(r-d)^2+4e^2}+(r-d))\le e^2/(r-d)\).
The quadratic dependence is sharp to leading order as \(e\to0\) in the scalar two-block model. Without a diagonal margin, \(r=d\), the increment is exactly \(e\): merely controlling the squared leakages cannot give this proof's conclusion. A diagonal scalar block matrix with \(e=0\) also illustrates that no decay of an already uncontracted coarse block can follow from this method.

For example, set \(q_0=3/4,d_*=1/4\) and \(e_j\le(1/4)/(j+1)\), \(j\ge1\). Because \(1/(j+1)^2\le1/(j(j+1))\), the cumulative squared budget is at most \(1/16\), and the bound is \(\|C_J\|\le7/8\). The harmonic sum of the amplitudes can diverge. These inputs are a synthetic illustration, not observed Wilson constants.

If \(A_j\) is decomposed into old output blocks \(A_{kj}\) satisfying \(\|A_{kj}\|\le a_{jk}\), then orthogonality gives \(\|A_j\|^2\le\sum_{k<j}a_{jk}^2\). For \(B_j\), triangle inequality followed by Cauchy-Schwarz gives the same bound when \(\|B_{jk}\|\le a_{jk}\). Pairwise estimates alone are insufficient without a summable whole-old-subspace bound.

# 4. Wilson research question and scope

In the interacting chart-conditioned Wilson construction of the 24 December note, a pair of spatial/temporal detail spaces with sufficiently separated supports can be estimated by a conditional correlation envelope. The present theorem would assemble these estimates if there were an orthogonal gauge-compatible hierarchy with controlled whole-old-subspace leakage, uniform \(q_0,d_*\), and positive strict slack in the required ordered continuum limits. This theorem is independent of whether such a hierarchy exists. The actual chart-label mixture can retain collective slow modes even when every conditioned chart mixes. Neither a uniform gauge-compatible hierarchy nor a uniform coarse channel and leakage budget on the unconditioned Wilson law have been proved.

**Open R4.H1.** Construct such a hierarchy on the actual interacting measure without removing physical modes. **Open R4.H2.** Prove uniform \(q_0,d_*,S\) satisfying the strict slack on ordered cutoffs. These are mathematical research targets, not verified statements.

# 5. Formal verification and reproducibility

The original exact `WeakCouplingScalar.lean` companion contains the named Lean declarations `LemmaPilot.WeakCoupling.quadratic_pivot` and `combined_slack`. In natural-number, division-free form, the first establishes \(e^2\le(q-r)(q-d)\) when the displayed pivot assumptions hold, and the second establishes \(gq+s<g\,one\) under strict slack. These supporting arithmetic statements do not formalize the Hilbert-space block norm, positive semidefiniteness, real division, induction or actual Wilson hypotheses. The original historical run used Lean 4.33.1 and its named axiom output is recorded separately, with source hashes. Other declarations in the source are preserved as historical companions, not counted as proofs of this focal lemma.

Reproduce the exact source using `lean +leanprover/lean4:v4.33.1 WeakCouplingScalar.lean`. A finite exact regression tests the determinant and slack at rational examples; such checks are not universal mathematical proofs. No new Lean kernel success is asserted in this archival edition unless separately verified.

# References and provenance

- I. Manoharan, *Weak-coupling chart control, square-summable leakage, and the coarse-sector gate*, 24 Dec 2026, section 2. Original public archived note: [WeakCouplingChartRG.md](https://github.com/ilakkmanoharan/YangMillsResearch/blob/535af49495b4c692719b422ac841f1da147c23d0/archive/research/yang-mills-wilson-2026-12-24/WeakCouplingChartRG.md).
- Historical owner review: [ilak-conjectures PR 6](https://github.com/ilakkmanoharan/ilak-conjectures/pull/6) and [LemmaLib PR 23](https://github.com/ilakkmanoharan/lemmalib/pull/23).
- Related later work: [Overlapping-block maximal correlation and multiscale Wilson coercivity](https://sci-layer.vercel.app/articles/ym-w2-overlapping-block-coercivity). This archival note isolates the earlier block comparison; it does not claim priority over standard matrix inequalities or replace that later paper.

**Disclosure.** Human-directed research by Ilakkuvaselvi Manoharan; AI tools assisted derivation review, drafting, formalization and archival reconciliation. This is a preprint of a historical analytical result with restricted verified companions, not an independently reviewed or new proof of the Yang-Mills mass-gap problem.
