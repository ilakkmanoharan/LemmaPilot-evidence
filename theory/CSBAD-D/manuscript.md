---
title: "CSBAD-D | Operational Gravity, Emergent Curvature and Quantum Recovery"
author: "Ilakkuvaselvi Manoharan, Independent Researcher (ORCID 0009-0008-8073-5416)"
date: "2026-12-28 | Version 0.1 | Consolidated research draft"
geometry: margin=0.9in
fontsize: 11pt
---

# Abstract

CSBAD-D advances three independent questions in Computational Spacetime and Biological Agent Dynamics. We obtain a conserved-source restriction on gravitational workload discrimination, an exact four-gate drift-cancellation and sensitivity theorem; a graph update whose calibrated optical metric is nonflat with quantitative convergence; and optimal single-use recovery bounds for an explicitly defined geometry-indexed quantum erasure channel. These are restricted mathematical models and test proposals, not an experimental result. We report 27 supporting Lean statements and 121,578 deterministic synthetic assertions, with no full continuum or quantum-channel formalization and no physical anomaly discovered.

# 1. Research objectives and dependencies

The predecessor CSBAD-C defined a candidate covariant workload, regular flat causal lattice, and dynamical accessibility. This sequel targets the gaps described below, in priority order. The detailed standalone modules are the authoritative derivations and contain exact assumptions, proofs, counterexamples, validation proposals, limitations, and references.

- CSBAD-07D: calibrated workload proxy, stationary conserved-source reduction, identifiability and drift-canceling null test. Highest priority: constrain a specified workload-associated residual, not declare new gravity.
- CSBAD-03D: derive a nonflat calibrated continuum from an explicit interaction feedback and causal graph. Distinguish proof of a particular restricted construction from background-independent spacetime emergence.
- CSBAD-04D: control observer access via an evolving graph predicate, define a quantum channel with complementary storage, and compute exact recovery limits. Distinguish modeled global reversibility from destruction.

The work advances Q07C.1-3, Q03C.1-3, Q04C.1-3 but does not close the unrestricted hypotheses.

# 2. CSBAD-07D: operational gravitational discrimination

For a fixed operation class with measured energy scale $e_*$ and reference count $N_*$ define $E_*=e_*N_*$. This is a normalization, not stored additional energy. Ordinary stress, energy flows, thermal displacement, supports and electromagnetic effects are part of the baseline.

For stationary compact conserved stress in linearized gravity, $\partial_k T^{kj}=0$ and $\partial_k(x^iT^{kj})=T^{ij}$. Integrating eliminates the stress trace contribution to the isolated monopole: $M_{\rm lin}=E_{\rm total}/c^2$. Matching the full source and compatible initial/boundary data in a unique GR solution gives no geometric distinction. GR does not assign additional gravitating mass to algorithm labels.

Parameterize residual acceleration $y=b_0+b_1t+\alpha s_0 z+u$ with $s_0=GE_* /(c^2r^2)$. For equally spaced four gates and $z=(1,-1,-1,1)$,

$$\hat\alpha=(y_0-y_1-y_2+y_3)/(4s_0).$$

Both constant and linear drift cancel. If each error is at most $\epsilon$, then $|\hat\alpha-\alpha|\leq\epsilon/|s_0|$. With B independent blocks and common independent per-gate standard deviation $\sigma$, an illustrative normal-interval half-width including systematic envelope is

$$w_{95}=\frac{1.96\sigma/(2\sqrt B)+\epsilon_{\rm sys}}{|s_0|}.$$

At 100 J and 10 cm the reference acceleration is $7.42616\times10^{-24}$ m/s$^2$. Hypothetical $\sigma=10^{-12}$ m/s$^2$, B=10,000, $\epsilon_{\rm sys}=10^{-13}$ m/s$^2$ gives half-width about $1.48\times10^{10}$: inadequate for alpha=1. A workload covariate collinear with energy/thermal nuisances makes alpha unidentifiable irrespective of sample count. The standalone module derives the general projection estimate and details randomized/sham controls and a sensor-calibration pilot. No measured precision or residual exists.

# 3. CSBAD-03D: graph-induced curved geometry

With h the clock tick, $\delta=h^2$ the address mesh, choose $a_0=1$, $a_{n+1}=(1+\lambda h)a_n$ and integer jump radius $R_n=\lfloor h/(\delta a_n)\rfloor$. Exact 1D reachability for an arbitrary radius schedule is equivalent to displacement at most the radius sum. On compact time intervals $a_n\to e^{\lambda t_n}$ uniformly, and cone radii converge with an explicit $O(h)$ bound to integrals of $e^{-\lambda t}$. Given homogeneous reflection symmetry and calibrated comoving clocks, the inferred metric is $ds^2=-dt^2+e^{2\lambda t}dx^2$.

The scalar curvature is $2\lambda^2$, and the graph-label estimator is

$$\mathcal R_h=2\lambda^2/(1+\lambda h).$$

Its uniform error is $2\lambda^3h/(1+\lambda h)$. With lambda=1 and h=1/256 the tested cone radius is 0.63203430 (limit 0.63212056) and curvature estimate 1.99221790 (limit 2). Calibrated proper-time sums converge at $O(h)$ along strictly timelike smooth curves after address snapping. The 3D homogeneous isotropic extension gives a spatially flat FLRW metric with scalar curvature $12\lambda^2$ under the same assumptions. These are analytical continuum results; graph reachability and integer algebra have limited Lean verification. The model has a preferred layering, prescribed local feedback, address structure and clock scale. It does not show that arbitrary interaction graphs determine GR or physical clocks.

# 4. CSBAD-04D: time-dependent information recovery

Given route weights $w_r$ and graph-derived access predicate $A_t(r)$, set $p_t=\sum_{A_t(r)=0}w_r$. For each p, the erasure-channel isometry is

$$V_p|\psi\rangle=\sqrt{1-p}|\psi,e\rangle+\sqrt p|e,\psi\rangle.$$

The exterior B and complementary environment E retain the logical state with probabilities 1-p and p respectively. Because V is an isometry, access to both permits perfect recovery. Access only to B yields exact optimal single-use entanglement fidelity $F_e=1-p+p/d^2$ and optimal worst-case state trace error $\epsilon_*=p(1-1/d)$, for d-dimensional input. The proof uses fixed erasure-branch output and a maximally entangled reference or a basis-state averaging argument. At d=2 and p=0.4 these are 0.70 and 0.20.

An exterior-only sequence can implement an additional erasure q to increase p, but cannot decrease p via exterior-only postprocessing because distinguishability cannot increase. If E is replaced by a fixed state, exterior statistics are unchanged but joint declared-output recovery is imperfect for p>0. Larger dilation access may still recover the information. Hence inaccessible information cannot be identified with intrinsic destruction solely by observing an exterior. The toy model requires a separate actual quantum field-to-channel derivation.

# 5. Verification and reproducibility

Three Lean modules, checked with Lean 4.19.0 and axiom reports, contain 8, 10 and 9 named supporting theorems respectively. These verify integer or finite abstractions including exact varying-radius reachability; full GR, analysis, and quantum operators are not formally verified. Initial compile failures were corrected and preserved in the evidence folder. The final run passed with standard axioms only and no sorryAx in checked theorems.

The synthetic suite uses 109,142 gravitational contrast assertions, 8,955 geometry assertions and 3,481 quantum assertions, total 121,578. Run:

```bash
LEAN=/path/to/lean bash tests/verify.sh
```

Python 3 and NumPy required; seed 20261228. Exact rational/grid arithmetic and simulated finite-dimensional matrix calculations are synthetic, not independent empirical evidence. See REDUCTIONS.md and LEAN_AUDIT.md for abstraction map and open obligations.

# 6. Next decisive obligations

07E: independent apparatus and source calibration, metrology collaboration and a preregistered pilot that establishes sensitivity and noncollinearity. 03E: inhomogeneous local update law and intrinsic curvature estimation without prescribed addressing/clock normalization, compactness and dynamical conservation. 04E: a physically motivated non-erasure channel with environment and causal constraints; independently analyze recoverability.

No full physical conjecture is closed. External publication and independent review are separate from repository archiving and kernel checks.

# References

- D. Giulini, Laue's Theorem Revisited, https://arxiv.org/abs/1808.09320.
- S. Surya, The causal set approach to quantum gravity, https://arxiv.org/abs/1903.11544.
- C. H. Bennett, D. P. DiVincenzo and J. A. Smolin, Capacities of Quantum Erasure Channels, https://doi.org/10.1103/PhysRevLett.78.3217.
- D. Kretschmann, D. Schlingemann and R. F. Werner, Information-Disturbance Tradeoff, https://arxiv.org/abs/quant-ph/0605009.
- I. Manoharan, CSBAD-C, https://sci-layer.vercel.app/articles/csbad-c-covariant-workload-causal-geometry-information-boundaries.

# Provenance and license

Ilakkuvaselvi Manoharan originated the conceptual framework and directed the three research objectives. ChatGPT performed substantial mathematical development, research assistance, formalization, code, synthetic experiments and drafting. No independent human review or derivation of these new manuscripts, physical measurements, external review or DOI is attested. Proposed manuscript license CC BY 4.0. Standard background theorems are not claimed as novel discoveries.
