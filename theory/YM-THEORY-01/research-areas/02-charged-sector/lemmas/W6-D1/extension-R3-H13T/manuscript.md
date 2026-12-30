---
title: "Relocatable center twists and exact cut-score decorrelation for the finite Wilson transfer law"
author: "Ilakkuvaselvi Manoharan (research direction; AI-assisted derivation)"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---
**Research ID: W6-D1.R3.H13T-v0.1.** Finite-cutoff analytic theorem and conditional continuum criterion. Not a mass-gap proof, an independently reviewed preprint, or a Lean-accepted full theorem.

## Abstract

We identify the stationary Wilson transfer endpoint law on the gauge quotient as a common pushforward of an open temporal slab with exact ground-state boundary weights. A spatial center symmetry can be inserted at any temporal cut without changing the desired twisted endpoint marginal. The resulting path likelihood scores have unit means and exact mixed first moments on distinct cuts. Consequently the squared endpoint likelihood deviation admits an inverse-number-of-cuts bound by an actual single-cut second moment. The endpoint mixture's inverse moment at exponent one follows. This replaces an arbitrary common-history assumption with an explicit finite-volume construction; the second moment may be exponentially large at weak coupling, and controlling it uniformly remains open.

## R1: the actual physical endpoint lift

Take a fixed finite periodic spatial lattice with independent positively oriented links, side lengths at least three, group SU(2), and normalized product Haar measure $dx$ on its spatial link space $X$. Let $V(x)$ be the sum of normalized real traces of spatial plaquettes. A time strip has temporal link variables $v$ (one per vertex), product Haar $dv$, and normalized temporal plaquette traces $t_e(x,v,y)$ for spatial links $e$. With $\beta\ge0$, set
$$
K(x,y)=e^{\beta(V(x)+V(y))/2}\int e^{\beta\sum_e t_e(x,v,y)}\,dv.
$$
This is the conventional gauge-projected Wilson transfer kernel (with an irrelevant constant normalization). It is continuous, strictly positive and symmetric by time reversal and Haar invariance. Independent spatial gauge transformations of $x$ and $y$ can be absorbed into $v$, so it descends to the compact gauge quotient. Here we consider the vacuum, stationary ground-state transform of this kernel, not a finite-temperature trace ensemble or a measure with charged external sources.

The compact self-adjoint integral operator $T$ with this kernel has a strictly positive simple top eigenfunction $h$, normalized by $\int h^2 dx=1$, with eigenvalue $\lambda>0$. For clarity, a maximizing Rayleigh vector exists by compactness; replacing it by its absolute value cannot lower the quotient. Strict kernel positivity makes its eigenfunction positive everywhere (using $h=Th/\lambda$); a sign-changing eigenfunction at the same top eigenvalue would strictly improve its quotient upon taking absolute values. Orthogonality therefore forces simplicity. Gauge invariance of the kernel makes $h$ gauge invariant. The spatial center cocycle symmetry $R_g$ multiplies selected spatial links by signs whose product around every spatial plaquette is +1. Simultaneous center transport of $x,y$ leaves $K$ unchanged, so uniqueness and normalization also give $h\circ R_g=h$. Here $g$ belongs to the finite group of these transformations on the quotient; the individual transformations are involutions.

The Doob transform $P(x,dy)=K(x,y)h(y)dy/(\lambda h(x))$ is Markov, with stationary law $\pi(dx)=h(x)^2dx$. For integer $b\ge1$ define the probability measure $\nu$ on spatial slices $x_0,\ldots,x_b$ and temporal variables $v_1,\ldots,v_b$ by density
$$
\lambda^{-b}h(x_0)h(x_b)
\exp\left(\beta\sum_{j=1}^b
\left[\frac{V(x_{j-1})+V(x_j)}{2}+
\sum_e t_e(x_{j-1},v_j,x_j)\right]\right).
$$
Integrating the temporal links gives the product of transfer kernels; normalization is $\lambda^{-b}\langle h,T^b h\rangle=1$. Thus the common endpoint map $E=(\pi_{\rm gauge}(x_0),\pi_{\rm gauge}(x_b))$ pushes $\nu$ to the actual stationary finite transfer endpoint law $Q=\pi P^b$ on the gauge quotient. Gauge information is not discarded by replacing the endpoint with an SO(3) quotient. We keep full SU(2) links in the lift.

## R2.H1: cut scores and exact decorrelation

Fix $g$ and its spatial sign set $D_g$, of cardinality $d_g$. For cut $j$ multiply every spatial slice with time index at least $j$ by $R_g$, leaving all temporal variables unchanged. This is a product-Haar-preserving involution. Spatial plaquette factors and boundary $h$ remain unchanged; only the timelike plaquettes of $D_g$ crossing cut $j$ change sign. Define
$$
H_j=-2\beta\sum_{e\in D_g}t_e(x_{j-1},v_j,x_j),
\qquad F_j=e^{H_j}.
$$
The transformed slab law is $F_j\nu$, with endpoint marginal $Q_g=(1,R_g)_*Q$. In particular $E_\nu F_j=1$ and $E_\nu[F_j\mid E]=dQ_g/dQ=:r_g$. For any subset $A$ of distinct cuts, apply the same center map to a slice precisely when the number of selected cuts up to it is odd. This flips exactly the timelike sign sets at cuts in $A$; all other terms are invariant. The density ratio is $\prod_{j\in A}F_j$, and it integrates to one. In particular for distinct $i,j$, $E_\nu F_iF_j=1$. No independence of the scores or plaquette variables is assumed.

With $\overline{F}=b^{-1}\sum_j F_j$ the conditional Jensen inequality yields
$$
\chi^2(Q_g\Vert Q)=E_Q[(r_g-1)^2]
\le E_\nu[(\overline{F}-1)^2]
=\frac{1}{b^2}\sum_{j=1}^b (E_\nu F_j^2-1).
$$
Indeed all cross-covariances vanish exactly. The strip marginal of $(x_{j-1},v_j,x_j)$ is the same at every cut: integrating the other strips multiplies the two endpoint weights by powers of $\lambda$, using $Th=\lambda h$ on each side. Denote its score variance by $v_g$. The bound therefore equals $v_g/b$. This improvement is genuine compared with a single-cut Jensen bound $v_g$, even though it may still diverge with cutoff.

The involution on the second endpoint sends $Q$ to $Q_g$ and $Q_g$ to $Q$, so $\chi^2(Q\Vert Q_g)=\chi^2(Q_g\Vert Q)$. For $m$ center sectors, define $M=m^{-1}\sum_h Q_h$ and $L_g=dQ_g/dM$. All endpoint measures are mutually absolutely continuous by positivity. The pointwise convexity inequality for the square of an average gives
$$
E_M L_g^{-1}=\int\frac{(dM)^2}{dQ_g}
\le 1+\frac{1}{mb}\sum_h v_{g^{-1}h}.
$$
The integrals use a common dominating reference, and the pairwise divergence equals the divergence for the relative group element by simultaneous pushforward. At $g=1$, $F_j=1$ and $v_1=0$.

## R2.H2: weak-coupling threshold and obstruction

The actual single-strip statistic is
$$
v_g=E_\nu\exp\left(-4\beta\sum_{e\in D_g}t_e\right)-1.
$$
The cut involution gives $E F_j^2=E F_j^{-1}$ (change variables, using $F_j$ inverted under the involution and the transformed density). Hence
$$
\exp\left(2\beta\sum_{e\in D_g}E_\nu t_e\right)-1
\le v_g\le e^{2\beta d_g}-1 .
$$
The lower bound is Jensen, and the upper bound follows from $F_j^2\le e^{2\beta d_g} F_j$. These are actual finite Wilson statements. If the affected expected timelike plaquette traces stay above $c>0$, the cut-score variance itself is at least $e^{2\beta c d_g}-1$. This diagnoses a limitation of the raw estimator, **not** a lower bound on endpoint divergence. For spatial center sheets with growing area, neither a finite-volume pointwise estimate nor a claim of score independence suffices.

A sufficient actual endpoint criterion for inverse moment $p=1$ is $\sup_a b(a)^{-1}\max_g v_g(a)<\infty$, with $b(a)=\lceil t/a\rceil$ and a fixed finite group size. The criterion is not proved along a physical running-coupling sequence. It bypasses the need for a specific reveal ordering for this one global inverse moment, but does not prove W6-D1's stronger sum of conditional essential-supremum budgets, other exponents, the W6-E1 contraction, a positive physical gap, or OS reconstruction. A next step is to Rao-Blackwellize the scores over hidden strips or find a physically valid block score with an actual improved second moment; any such estimate must retain the full endpoint information. No claim of novelty of Jensen, transfer operators, or center symmetry is made.

## Evidence, provenance and limitations

The exact rational synthetic test uses finite reversible kernels with a center involution and nonuniform stationary weights. Exhaustive paths check unit mixed moments, exact endpoint pushforward at every cut, unconditional and conditional variance bounds and reverse/mixture inverse moments. It is not SU(2) sampling or numerical evidence for continuum scaling. The scoped Lean file targets scalar covariance-free bookkeeping only; its pinned Lean 4.19.0 / Mathlib environment is unexecuted. No full-transfer, measure-theoretic, or axiom verdict is claimed. No official registered target or external publication receipt demonstrated. Independent scientific and manuscript-specific author review pending.

References: W6-D1 original PR [#11](https://github.com/ilakkmanoharan/YangMillsResearch/pull/11), H7 [#72](https://github.com/ilakkmanoharan/YangMillsResearch/pull/72), H11 [#86](https://github.com/ilakkmanoharan/YangMillsResearch/pull/86), and H12 [#89](https://github.com/ilakkmanoharan/YangMillsResearch/pull/89). For transfer matrix background, K. Osterwalder and E. Seiler, Gauge field theories on a lattice, Annals of Physics 110 (1978), 440--471, [DOI](https://doi.org/10.1016/0003-4916(78)90039-8). The cited positivity result is not a continuum existence proof.

Research direction: Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416. Substantial AI-assisted derivation, writing, implementation and audit. CC BY 4.0 manuscript, prepared for review.
