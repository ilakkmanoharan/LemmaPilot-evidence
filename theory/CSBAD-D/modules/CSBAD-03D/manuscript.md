---
title: "CSBAD-03D | Emergent Curved Spacetime from Interaction Graphs"
author: "Ilakkuvaselvi Manoharan, Independent Researcher (ORCID 0009-0008-8073-5416)"
date: "2026-12-28 | Version 0.1 | Research-stage preprint draft"
geometry: margin=0.9in
fontsize: 11pt
---

# Abstract

A locally updated interaction label produces evolving causal cones and a nonflat optical continuum. We define a graph using propagation budgets rather than an input Lorentzian metric, prove an exact discrete reachability formula, uniform cone convergence on finite time intervals, an explicit curvature estimator, and proper-time stability for uniformly timelike curves. The construction is a homogeneous restricted model, not background-independent quantum gravity or a derivation from arbitrary graphs.

# 1. Definitions and objectives

Q1: Can causal relationships be generated from interaction dynamics without supplying a curved target metric? Q2: Can their limit exhibit measurable curvature? Q3: What clock calibration is necessary for proper time? Work in dimensionless time and space units, setting the calibrated speed scale to one. Choose time tick h>0 and spatial addressing mesh $\delta=h^2$ in fixed dimensionless units. At each layer n use a shared positive interaction label $a_n$, initially 1, with local homogeneous feedback

$$a_{n+1}=a_n+\lambda h a_n,\quad \lambda\geq0.$$

Vertices are $(n,k)$ indexed by integer address k. At each tick, a signal can persist at the same vertex address or transfer to an address j with

$$|j-k|\leq R_n,\quad R_n=\left\lfloor h/(\delta a_n)\right\rfloor.$$

This is an explicit discrete propagation-budget rule, not a prescribed continuum metric. It models interaction congestion via declining address advance per tick. Homogeneity, preferred slicing, Euclidean address layout, the chosen feedback and a clock/length calibration are inputs. The feedback law is phenomenological; no independently demonstrated microscopic process selects lambda. It is not a bare unlabeled graph reconstruction.

# 2. Reachability theorem

For any finite integer-radius sequence $R_n,\ldots,R_{m-1}$, reachability between two layers is equivalent to

$$|j-k|\leq\sum_{l=n}^{m-1}R_l.$$

Every path satisfies the bound by the triangle inequality. Conversely, any integer displacement within the summed budget can be decomposed into permitted displacements. Induct on the schedule: if x exceeds the first radius, take that radius and leave the remainder; if x is below its negative, take the negative radius and leave the remainder; otherwise take x and leave zero. The remainder fits the tail budget. This is an exact Lean-checked recursive theorem for the 1D integer model, not an approximation.

# 3. Continuum cones and emergent metric

Let $t_n=nh\leq T$. The recurrence gives $a_n=(1+\lambda h)^n$. For $u\geq0$, $0\leq u-\log(1+u)\leq u^2/2$ by integrating $v/(1+v)$ over $[0,u]$. Therefore

$$0\leq\lambda t_n-\log a_n\leq T\lambda^2 h/2.$$

With $a_n\geq1$, the reciprocal difference obeys $|a_n^{-1}-e^{-\lambda t_n}|\leq T\lambda^2h/2$ because $e^{-x}$ is 1-Lipschitz for nonnegative x. The maximum physical 1D advance during a tick is $\delta R_n$ and differs from $h/a_n$ by less than $\delta$. The cone radius between layers hence satisfies

$$\left|\delta\sum_{l=n}^{m-1}R_l-\int_{t_n}^{t_m}e^{-\lambda t}dt\right|\leq
(m-n)\delta+T^2\lambda^2h/2+T\lambda h.$$

The last term bounds the left Riemann quadrature using the Lipschitz constant lambda. Since $\delta=h^2$, this is uniform $O(h)$ on compact time intervals. Causal reachability therefore converges off the null boundary (a strict interior/exterior margin eventually fixes the decision); the null boundary itself may have rounding ambiguity at finite h.

The limiting local signal speed is $v_{\rm null}=e^{-\lambda t}$. Assuming the time calibration gives unit proper time to the comoving observer, the homogeneous reflection-symmetric metric with these cones and normalization is

$$ds^2=-dt^2+a(t)^2 dx^2,\qquad a(t)=e^{\lambda t}.$$

Indeed the cone slopes determine the ratio of spatial and temporal coefficients, reflection excludes a cross term, and the comoving clock fixes the conformal factor. No curved target metric enters the graph updates; the continuum form is inferred from these restrictions and calibration. Causal order alone cannot determine the conformal factor.

# 4. Curvature theorem

For the inferred 1+1 metric, the only nonzero connection coefficients (up to lower-index symmetry) are $\Gamma^0_{11}=aa'$ and $\Gamma^1_{01}=a'/a$. Under the convention yielding positive de Sitter scalar curvature, direct substitution gives $R_{00}=-a''/a, R_{11}=aa''$ and scalar $R=2a''/a=2\lambda^2$. This is strictly nonflat for lambda>0. Define a graph-label curvature estimator on interior layers:

$$\mathcal R_h(n)=2\frac{a_{n+1}-2a_n+a_{n-1}}{h^2a_n}
=\frac{2\lambda^2}{1+\lambda h}.$$

The equality is exact by substituting neighboring scale ratios; its error is $2\lambda^3h/(1+\lambda h)$. This proves uniform curvature convergence for the *label-based* estimator, not convergence of arbitrary graph curvature. Inferring second derivatives directly from rounded adjacency speeds would amplify rounding noise and is not justified by cone convergence alone.

A homogeneous isotropic 3D address-lattice extension permits Euclidean displacement norm at most $h/a_n$ per tick in physical coordinates. Its limiting cones give the corresponding spatially flat FLRW form $-dt^2+a^2d\mathbf x^2$ under the same normalization. For a rigorous reach-set approximation, each continuous step ball can be rounded inward to a lattice vector with error $\leq C\delta$ (shrink its radius by $\sqrt3\delta$, then round; if radius is smaller use zero). Minkowski sums accumulate error at most $C(m-n)\delta$, and the sum of Euclidean balls is the ball of summed radii. Consequently the 3D limit follows by the same bound with a dimension constant. Its scalar curvature is $6(a''/a+(a'/a)^2)=12\lambda^2$; the analogous estimator uses the central second difference and forward first difference, giving $6\lambda^2(1+1/(1+\lambda h))$. This extension uses a supplied Euclidean address structure; the 3D calculation and curvature are analytic, not Lean-verified or directly simulated.

# 5. Proper-time stability

Let $x(t)$ be a fixed $C^2$ curve on [0,T] with uniform coordinate speed margin $a(t)|x'(t)|\leq1-\eta$ for some $0<\eta<1$. Snap its addresses to the nearest mesh point at every tick. The secant velocity $v_n=(x_{n+1,h}-x_{n,h})/h$ differs from $x'(t_n)$ by $O(h+\delta/h)=O(h)$ uniformly. The strict margin ensures the snapped sequence is eventually an allowed path, by the update budget inequality and $a_n\leq a(t_n)$. Define its model clock estimator

$$\tau_h=\sum_n h\sqrt{1-a_n^2 v_n^2}.$$

The continuum proper time is $\tau=\int_0^T\sqrt{1-a(t)^2x'(t)^2}\,dt$. On a closed subinterval separated from null slope, $u\mapsto\sqrt{1-u^2}$ is Lipschitz. Uniform convergence of a and velocities plus quadrature for a smooth integrand proves $|\tau_h-\tau|=O(h)$. This is a calibrated model clock, not a derivation of a physical clock from unlabeled event order. Near null trajectories the derivative is unbounded and this linear error estimate need not hold.

# 6. Synthetic evidence and limitations

8,955 synthetic checks test all integer-radius schedules of length 0..5 with radii 0..3, exact rational scale and second differences for 5 rates and 6 refinements, 1D cone bounds, and numerical clock quadrature on a constant-speed curve. For lambda=1 at T=1 the expected cone radius is $1-e^{-1}\approx0.63212056$; for h=1/256 the graph radius is 0.63203430 and curvature estimator 1.99221790 (limit 2). Accuracy need not improve monotonically due to rounding. The clock experiment evaluates unsnapped sample velocities; the rounded-path bound above is analytic. Ten Lean supporting statements verify the reachability theorem, budget positivity, scale recurrence, rounding and curvature numerator algebra. The continuum convergence proof, connection calculation and higher-dimensional extension are not formalized.

H03D.1: Derive the update law and dimensional isotropic cone from genuinely metric-independent interaction dynamics rather than a hand-chosen address layout and feedback. H03D.2: Prove curvature convergence for locally inhomogeneous interacting graphs with intrinsic volume and clocks, coordinate independence, and no imposed global foliation. H03D.3: Obtain conserved Einstein-compatible dynamics and compare actual clock and curvature data. All are open.

# References

- S. Surya, The causal set approach to quantum gravity, Living Reviews in Relativity 22, 5 (2019), https://arxiv.org/abs/1903.11544.
- L. Bombelli et al., Space-time as a causal set, Phys. Rev. Lett. 59, 521 (1987), https://doi.org/10.1103/PhysRevLett.59.521.
- I. Manoharan, CSBAD-03C (2026), https://sci-layer.vercel.app/articles/csbad-03c-intrinsic-diamond-counts-flat-causal-geometry.

# Verification, provenance and license

Lean 4.19.0 and Python/NumPy tests are archived with the editable source and audit. Ilakkuvaselvi Manoharan originated the research questions and directed this investigation; ChatGPT developed the models, mathematical derivations, formalization, synthetic tests and draft. No independent human derivation or review of this specific draft, observational validation, or original claim to standard geometry identities is asserted. Manuscript proposed CC BY 4.0; no DOI or peer-review claim. Run tests/verify.sh with pinned Lean and Python/NumPy.
