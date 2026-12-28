---
title: "CSBAD-03E | Order-Volume Reconstruction and Four-Dimensional Curvature"
author: Ilakkuvaselvi Manoharan
date: "2026-12-28 | Version 1 | CC BY 4.0"
---

# Abstract
The focal lemma is conditional order-volume curvature consistency in a four-dimensional conformally flat sector. Causal order alone cannot determine scales or curvature. With a continuum causal realization, calibrated local volume measure and sufficiently accurate local estimates of the conformal factor, finite-difference curvature converges. We distinguish graph-invariant observables from external coordinate calibration and demonstrate a curved example with exactly the same order as a flat representative. No arbitrary-graph embedding, Einstein equation continuum limit or background-independent dynamics is proved.

# 1. Observations and questions
Q1: Determine what information intrinsic graph observations can carry. Q2: Reconstruct the metric and proper time where an order-volume continuum realization is available. Q3: give a quantitative four-dimensional curvature convergence theorem and identify the dynamical gap.

Let the causal DAG be finite, with chronological reachability relation $p\prec q$ (transitive closure). Observables computed without vertex labels include interval cardinality $N(p,q)=\#\{v:p\prec v\prec q\}$, longest directed-chain length, and order-isomorphism types. Relabeling changes none of these. Choose a positive counting density $\rho$ so weighted cardinality estimates continuum volume. We do not assume that an arbitrary DAG admits a Lorentzian manifold realization or consistent density. At finite resolution there can be many continuum realizations. The source of physical units remains a separately calibrated density or clock.

# 2. R1 -- Causal-order obstruction
For positive smooth conformal factor $\Omega$, $g'=\Omega^2g$ preserves the time orientation and sign of $g(v,v)$; hence the classes of timelike and causal curves, chronological relation and causal order remain unchanged. H1.1 (Lean cone_invariance) proves the scalar sign statement. This is an explicit no-go: order alone cannot in general recover absolute durations or curvature. For example on Minkowski coordinates choose $\Omega(t)=1+\kappa t^2$, $\kappa>0$. The flat and conformally rescaled metrics have identical chronology on the domain, but the latter has nonzero scalar curvature computed below. Under constant scaling proper time scales by $\Omega$ and scalar curvature by $\Omega^{-2}$; the order cannot choose the scale (Lean curvature_scale). This is a structural counterexample, not a statistical claim.

# 3. R2 -- Order plus measure reconstructs a continuum metric
State the established Hawking-King-McCarthy-Malament result in its applicable form: a chronological bijection between time-oriented future- and past-distinguishing Lorentzian spacetimes of dimension greater than two is a conformal isometry. We use it as a literature theorem, not a new formal proof. Assume the finite graph sequence admits such a continuum realization and a convergent calibrated volume measure on regions, with densities known in physical units.

In four dimensions $dV_{\Omega^2g}=\Omega^4dV_g$. If two metrics have the same chronology and same measure under the chronological bijection, their positive conformal factors must coincide pointwise: equality of measures implies equality of smooth densities, and positive fourth powers are injective. H2.1 (Lean fourth_power_injective, volume_scale) verifies that final scalar step. H2.2 (analytic conditional application of the cited theorem) is uniqueness of the metric up to isometry. If the density is only known up to a global constant, the residual constant scale remains. This reconstruction removes externally supplied vertex labels at the continuum identifiability level, not all embeddings or choices of reconstruction gauge.

For a timelike curve $\gamma$ the recovered metric determines proper time $\tau=\int\sqrt{-g(\dot\gamma,\dot\gamma)}ds$. The causal equivalence alone cannot determine this integral; volume scale matters. If conformal factors converge uniformly relative to a reference representative and $\gamma$ is fixed with finite representative proper time, the proper-time error is bounded by the uniform factor error times that representative duration. H2.3 (open): recover consistent local charts, physical density and curves algorithmically from arbitrary unlabeled finite graphs.

# 4. R3 -- Four-dimensional curvature focal lemma
Restrict to a time-oriented conformally flat four-dimensional chart $g=\Omega(t)^2(-dt^2+dx^2+dy^2+dz^2)$ with smooth homogeneous $\Omega\ge m>0$. Here a conformal coordinate representative is a reconstruction gauge; the actual factor is an output of calibrated volume estimates, not prescribed to the estimator. With curvature convention giving $R=6a''/a^3$ in conformal time, the scalar curvature is

$$R(t)=6\Omega''(t)/\Omega(t)^3.$$

This follows from the conformal scalar curvature identity $R_{\Omega^2\eta}=-6\Omega^{-3}\Box_\eta\Omega$ and $\Box_\eta\Omega=-\Omega''$.

Let $\widehat\Omega_h(t_j)$ be the positive fourth root of the ratio of calibrated graph-cell volume to representative four-volume. Assume $\sup_j|\widehat\Omega_h(t_j)-\Omega(t_j)|\le e_h$ and $\Omega\in C^4$ on an enlarged compact interval, with $K=\sup|\Omega^{(4)}|$. Define the second-difference stencil

$$D_h f(t)=[f(t-h)-2f(t)+f(t+h)]/h^2.$$

Taylor's theorem with centered cancellation bounds $|D_h\Omega-\Omega''|\le Kh^2/12$. For pointwise factor errors bounded by $e_h$, the stencil noise is at most $4e_h/h^2$ (H3.1 Lean stencil_error, stencil_quadratic). Consequently $|D_h\widehat\Omega-\Omega''|\le Kh^2/12+4e_h/h^2$. For $e_h<m/2$, $\widehat\Omega\ge m/2$ and the map $s\mapsto s^{-3}$ is Lipschitz on $[m/2,\infty)$ with constant $48/m^4$. Thus the curvature estimator $\widehat R_h=6 D_h\widehat\Omega/\widehat\Omega^3$ satisfies

$$|\widehat R_h-R|\le 48(Kh^2/12+4e_h/h^2)/m^3+288\Vert\Omega''\Vert_\infty e_h/m^4.$$

H3.2 (analytic conditional theorem): if $e_h=o(h^2)$, curvature converges uniformly on interior grid points; if $e_h=O(h^4)$, convergence is second order. Uniform metric convergence alone is insufficient: oscillations of size $h^2$ have second differences of order one. The algebraic decomposition is Lean curvature_numerator_difference. This is a quantitative 4D restricted result, not nonlinear arbitrary-geometry convergence.

# 5. R4 -- Synthetic verification and missing dynamics
A manufactured test chooses $\Omega=1+\kappa t^2$ only to generate volume observations: $R=12\kappa/(1+\kappa t^2)^3$. Quantize volume density on each cell with error $O(h^4)$, reconstruct positive fourth roots, then apply the stencil without using the generating factor. The numerical experiment records expected convergence and an adversarial high-frequency error case; a separately constructed small causal graph demonstrates identical reachability under positive scaling and invariance under vertex relabeling. This is a synthetic count-density surrogate, not an empirically generated causal set or a proof of adequate random sampling.

For real graph intervals, establishing $e_h=o(h^2)$ includes bias from cell averaging and counting fluctuation. For Poisson intensity $\rho_h$ on a small cell of volume $v_h$, relative standard deviation is $(\rho_h v_h)^{-1/2}$; pointwise $o(h^2)$ in probability requires $\rho_h v_h h^4\to\infty$, plus controlling bias and simultaneous estimates. A symmetric smaller cell of diameter $o(h)$ can suppress smooth-density bias; proving the required intrinsic construction and uniform estimate is open.

H4.1 (open): find a relabeling-invariant evolving graph action and continuum limit that selects a metric solving Einstein-like equations. Causal order and volume are kinematics, not evolution laws. The arbitrary positive $\Omega$ example shows why the kinematic reconstruction alone cannot fix the field equations. Jacobson's thermodynamic derivation requires additional horizon entropy and energy-flux assumptions; it does not establish them for our graph. H4.2 (open): curved inhomogeneous and generic four-dimensional graph reconstruction, tensor curvature convergence and units without supplied chart or clock.

# References and disclosure
1. S. Surya, The causal set approach to quantum gravity, Living Reviews in Relativity 22, 5 (2019), https://doi.org/10.1007/s41114-019-0023-1 (order and volume; theorem 1).
2. D. Malament, The class of continuous timelike curves determines the topology of spacetime, J. Math. Phys. 18, 1399 (1977).
3. T. Jacobson, Thermodynamics of Spacetime: The Einstein Equation of State, Phys. Rev. Lett. 75, 1260 (1995), https://arxiv.org/abs/gr-qc/9504004.
4. CSBAD-03D (2026), https://sci-layer.vercel.app/articles/csbad-03d-emergent-curved-spacetime.

Lean real algebra and deterministic error statements are in lean/CSBAD03E.lean; differential geometry, the literature reconstruction theorem, and consistency of finite sampling are not mechanized. Reproduce with tests/verify.sh and experiments/run.py. Author: Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416. AI assistance: ChatGPT mathematical derivation, draft, Lean code and numerical checks; human author review and independent scientific review outstanding. CC BY 4.0.
