---
title: "CSBAD-03C: Intrinsic Diamond Counts and Quantitative Flat Causal Geometry"
author: "Ilakkuvaselvi Manoharan, Independent Researcher"
date: "2026-12-27 | Version 1.0 | CSBAD-03C | ORCID 0009-0008-8073-5416"
---

# Abstract

A directed graph generated solely by two commuting update counters admits a graph-intrinsic interval invariant derived from interval cardinality and path length. After fixing a length per edge the invariant gives the squared proper-time interval of an emergent flat 1+1-dimensional embedding, with explicit refinement errors. Eleven Lean statements verify walk soundness/completeness, interval enumeration and the exact product and metric identity. 22,323 synthetic checks pass. Neither curved four-dimensional spacetime nor general Lorentz-invariant graph dynamics has been established.

# 1. Questions and graph construction

Q03C.1: Can a causality graph be defined prior to any metric? Q03C.2: Given only interval order and counting, what geometry can it encode? Q03C.3: Does a sequence of graphs converge to a measurable proper time, including near null separations?

Start with the free commutative monoid on two distinct generators. State (i,j) consists of nonnegative integer counts. One local update increases exactly one count by one. There is no metric, continuous coordinate, or speed in the definition. Directed paths define the causal order. This is a deliberately regular combinatorial choice with two generators; it already encodes 1+1 causal anisotropy and is not a generic consequence of arbitrary graph dynamics.

# 2. Exact path and count theorems

For events p and q, a path of length n exists exactly when the two component differences a=q1-p1 and b=q2-p2 are nonnegative and n=a+b. Soundness follows by induction over directed updates; completeness follows by performing a updates of the first generator and b of the second. Thus every connecting path has the same length. A graph-intrinsic closed directed interval comprises all vertices both reachable from p and able to reach q. Translating by p puts its vertices in bijection with the rectangle of indices 0..a and 0..b; the two interval order boundaries are intrinsic, and swapping labels leaves cardinality unchanged. The explicit enumeration is a Cartesian product (implemented by flatMap of two ranges). Let H be the number of edges on a connecting path and V be the number of vertices in the closed interval. Then

$$H=a+b,\qquad V=(a+1)(b+1).$$

Subtract boundary correction H+1 to get the graph-intrinsic invariant $I=V-H-1=ab$. It is zero exactly on a one-generator directed path (including identical events). If two intervals have equal V and H, they have equal product ab. More strongly their unordered pair of counts is determined over the real numbers as roots of $z^2-Hz+I=0$; proof expansion gives sum and product, so uniqueness follows from the quadratic factorization. This root statement is analytic, not part of Lean. The invariant requires the lattice-product structure; equal cardinality alone is insufficient. In particular (a,b)=(0,5) and (1,2) both have V=6 but different H and I.

# 3. Calibrated flat embedding

Choose a positive time/length unit h assigned to each edge (c=1). Define the chart t=h(i+j), x=h(j-i). This is a derived embedding constructed from update counts and their symmetry, not a metric used to define the graph. For causally ordered p and q,

$$\Delta t=h(a+b),\qquad \Delta x=h(b-a),$$

$$\tau_h^2=(\Delta t)^2-(\Delta x)^2=4h^2 I.$$

The sign convention gives the timelike interval squared of flat Minkowski space. Null boundaries match a single-generator path and the graph metric assigns an intrinsic proper-time two-event estimator $2h\sqrt{I}$. No claim that every graph edge measures actual proper time; each edge is null in the embedding, while this estimator is obtained by diamond counts, not adding null proper times along a zigzag. Calibration h supplies a dimensionful scale; causal order without counts/scale gives no unique metric normalization. This regular lattice is not Lorentz invariant at nonzero h; the continuum correspondence in this chart is flat, not dynamical gravity.

# 4. Quantitative continuum reduction

For bounded real causal separations write u=(t-x)/2 and v=(t+x)/2 with increments A,B nonnegative. For each h snap coordinates down to their h-grid, so the snapped coordinate increments A_h, B_h are nonnegative and satisfy $|A_h-A|<h$ and $|B_h-B|<h$ (subtract two floor residuals). Define continuum tau=2 sqrt(AB) and tau_h=2 sqrt(A_h B_h). Expanding the product difference gives

$$|\tau_h^2-\tau^2|\leq4[h(A+B)+h^2].$$

For nonnegative z,w the inequality $|\sqrt{z}-\sqrt{w}|\leq\sqrt{|z-w|}$ follows by squaring and using the larger root. Hence

$$|\tau_h-\tau|\leq2\sqrt{h(A+B)+h^2}.$$

On compact causal coordinate sets this is uniform O(sqrt(h)). If tau has positive lower bound tau0, division by tau_h+tau gives the sharper $4[h(A+B)+h^2]/\tau_0=O(h)$. The boundary-degenerate order is unavoidable: a timelike pair with A small and B fixed may snap to a null pair. Near-null convergence is not uniformly linear. If a noncausal comparison violates one null coordinate by at least h, snapping keeps that violation (since the error is strictly less than h). These are exact analytic estimates under the declared embedding, not a general convergence theorem for Lorentzian manifolds. The graph-intrinsic proper-time estimator is a two-event maximal geodesic interval in the flat embedding, not arbitrary accelerated worldline proper time.

# 5. Hypotheses and synthetic checks

H03C.1 (open): find a genuinely metric-independent update dynamics whose continuum limit includes curved, four-dimensional Lorentzian geometry without a prescribed flat embedding. H03C.2 (open): construct compactness, order/volume convergence and regularity for that class with intrinsic scales and quantitatively stable reconstruction; establish coordinate and boost independence. H03C.3 (open): derive curvature and gravitational redshift from independent graph equations satisfying conservation and fit actual measured clock data.

Brute breadth-first vertex enumeration over a,b=0..20 tested 441 diamonds, path endpoints, count/product and coordinate identities, for 1,323 checks. For seven h values, 1,000 independently seeded rational causal-coordinate samples per h tested order, squared metric and proper-time bound (21,000 checks). Sampled maxima need not decrease monotonically because samples differ per h; every test satisfies the analytical bound. No physical data. Lean 4.19.0 checks eleven restricted statements, including actual inductive walk completeness, path length uniqueness, explicit enumerated interval cardinality and signed algebraic metric identity. The real floor/square-root analysis is not checked by Lean.

# 6. References

1. S. Surya, The causal set approach to quantum gravity, Living Reviews in Relativity 22, 5 (2019), https://arxiv.org/abs/1903.11544.
2. L. Bombelli, J. Lee, D. Meyer, R. D. Sorkin, Space-time as a causal set, Physical Review Letters 59, 521 (1987), https://doi.org/10.1103/PhysRevLett.59.521.
3. The author's CSBAD-B predecessor (2026), prior causal lattice benchmark; this paper uses its order statement but adds graph-intrinsic interval counts and quantitative proper-time inference.


# Provenance, license and reproducibility

Research program: CSBAD (Computational Spacetime and Biological Agent Dynamics). Ilakkuvaselvi Manoharan originated the conceptual questions and directed the research. ChatGPT GPT-6.2 performed substantial mathematical/model development, literature search, Lean implementation, synthetic testing and drafting of this sequel. No independent human derivations, laboratory results, expert review or originality of the standard background identities is asserted. Sole named author: Ilakkuvaselvi Manoharan, independent researcher, ORCID 0009-0008-8073-5416. Manuscript CC BY 4.0; no DOI assigned to this sequel at release. The preceding CSBAD-B is a distinct preprint at https://sci-layer.vercel.app/articles/csbad-b-causal-lattice-information-cuts-conservative-transport. Run `LEAN=/path/to/lean bash tests/verify.sh` from the packet root with Lean 4.19.0, Python 3 and standard libraries. See `evidence/FINAL_CHECKS.log`, `LEAN_AUDIT.md`, `REDUCTIONS.md`, and `SHA256SUMS`. The final audit and synthetic tests are not peer review or physical evidence. This is a research-stage benchmark, not a proof of simulation ontology.
