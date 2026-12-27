---
title: "Interaction, Rotation and Curvature: Vortices, Gauge Fields, Horizons and Causal Information"
author: "Ilakkuvaselvi Manoharan"
date: "27 December 2026"
geometry: margin=0.85in
fontsize: 11pt
---

Independent Researcher, Naperville, Illinois, USA. ORCID: [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416). LemmaPilot / SpacetimeGeometryLab. AI-assisted research and formalization; version 1, not independently refereed. Manuscript license: CC BY 4.0. This is not a solution of the Yang–Mills Millennium Prize problem.

## Abstract

We ask whether energy redistribution, angular momentum transport, curvature, horizons and causal information accessibility admit a common modular mathematical framework. A whirlpool illustrates distinct mechanisms: rotation plus inward flow produces spirals; pressure balance produces a depression; sufficiently fast inward flow creates an effective wave horizon. In classical Einstein–Yang–Mills (EYM), gauge-field stress-energy sources geometry, but spacetime is not thereby a literal fluid and black holes are not established garbage collectors. We formulate twelve Interaction–Rotation–Curvature (IRC) and six YM–GR objectives with precise restrictions, proof reductions, elementary analytic results, counterexamples, acceptance criteria and a finite/scalar Lean companion. We derive vortex profiles, conserved budgets, causal-closure and compactness-margin lemmas, and a conditional quadratic-form gap transfer criterion. The open problems concern interacting gauge fields, continuum horizons, redshift-sensitive energy spectra and observational discrimination. Exact finite tests are not quantum-gravity experiments.

## 1. Motivation and foundations

The author's questions compare a computational universe with a video game's state and garbage collection; hypothesize that interacting particles concentrate energy, exchange angular momentum and produce spiral structures; and ask whether a central black hole drives a galaxy's rotation. The analogy is a research heuristic, not an assertion that reality is simulated. Energy density, momentum and stress influence geometry. Interactions redistribute energy, not create it without a source. Central gravity supplies no torque about the center. Rotation can resist collapse; nonrotating black holes exist. A black hole does not remove the gravitational effect of absorbed matter. Quantum information preservation during evaporation is a separate problem [R6]. Galaxies include distributed mass, not just a central object [R7,R8].

Use geometrized units $G=c=1$ in GR unless stated otherwise. In fluids, $g>0$ is external gravitational acceleration, $\rho>0$ density, $r>0$ radius, $v_\theta$ tangential and $v_r$ radial velocity. A = elementary analytical result under stated assumptions; C = conditional reduction; O = open proposed target; F = finite model or counterexample. No priority or novelty is asserted for standard identities. The Lean declarations are finite/integer/logical abstractions and their observed verification status is in a separate audit.

For compact gauge group with positive invariant inner product, $F=dA+A\wedge A$, $D_A *F=0$ and $G_{\mu\nu}+\Lambda g_{\mu\nu}=8\pi T_{\mu\nu}$. With signature $(-,+,+,+)$ and a positive coupling normalization,

$$T_{\mu\nu}^{YM}=g_{YM}^{-2}\left(\langle F_{\mu\alpha},F_\nu{}^\alpha\rangle-\tfrac14g_{\mu\nu}\langle F_{\alpha\beta},F^{\alpha\beta}\rangle\right).$$

For unit timelike observer $u$, $T(u,u)=(|E|^2+|B|^2)/(2g_{YM}^2)$. The classical trace is zero in four dimensions; with $\Lambda=0$, scalar curvature $R=0$ even if gauge energy is nonzero. Thus a universal monotone relation between gauge energy and scalar curvature is false. Ricci components, Weyl curvature, tidal observables and quasi-local mass are distinct. Quantum trace anomalies require separate treatment.

## 2. IRC-01 — Energy concentration and curvature

**Question:** under which conditions does increased energy density increase a specified curvature or compactness observable?

**A/C:** On a time-symmetric spherically symmetric untrapped slice, with areal radius $r$ and matched boundary mass, the Misner–Sharp mass satisfies $m'(r)=4\pi r^2\rho(r)$. Integrating the difference of two ordered densities $\rho_2\ge\rho_1$ yields $m_2(r)\ge m_1(r)$ on the matched interval. Hence compactness $2m/r$ is monotone there. This does not compare arbitrary metrics or Kretschmann scalars.

**O:** For paired regular spherical EYM constraint solutions with identical inner mass, prove a gauge-invariant comparison for quasi-local compactness including an explicit error from nonzero extrinsic curvature. Reduction: fix matched areal gauge, prove constraint propagation, derive mass flux, compare barriers, test equal total masses with distinct radial profiles. Acceptance requires genuine constraint solutions and regularity, not raw density ordering in unmatched coordinates. Lean candidate: energy_proxy_monotone, an integer proxy.

## 3. IRC-02 — Angular momentum and orbital stability

**Question:** does faster rotation increase gravity, or can it oppose collapse?

**A:** With Newtonian central force, $L=mr^2\dot\theta$ is conserved, so $v_\theta=L/(mr)$. The radial equation is $\ddot r=L^2/(m^2r^3)-GM/r^2$. The centrifugal term can obstruct collapse. Central gravity produces zero torque. Two internal signed torques of opposite sign cancel in the total budget.

**O:** In an axisymmetric class of asymptotically flat EYM initial data with fixed ADM mass, charge and support radius, derive a quantitative obstruction to trapped-surface formation from angular momentum, or construct counterexamples to the proposed monotonicity. Reduction: solve constraints, bound angular kinetic term and null expansions, compare spherical and rotating data. Acceptance: GR inequality in an explicit data class, not Newtonian extrapolation. Lean: torque_balance, internal_torque_cancels.

## 4. IRC-03 — Torque-driven inward transport

**A:** Let annular angular momentum $J_i$ change by $J_i'=J_i+\Phi_{i-1}-\Phi_i+T_i$. Summation telescopes to boundary flux and external torque. For circular Keplerian orbits, specific angular momentum $\ell(r)=\sqrt{GMr}$ increases with radius, so loss of $\ell$ while remaining on that family gives $r'=r(\ell'/\ell)^2<r$. This does not apply directly to eccentric or pressure-supported orbits. An inward spiral requires radial and angular motion.

**O:** For a finite annular viscous or magnetohydrodynamic disk, prove positivity-preserving flux updates and a discrete energy/entropy inequality implying mean inward drift of selected parcels under specified boundary conditions. Extend to stress flux on Kerr. Reduction: separate mass, torque, energy; derive timestep criterion and conservation; compare no-viscosity/zero-torque baselines. Accept real flux laws and stability estimates. Lean: transfer_conserves, spin_flux (bookkeeping only).

## 5. IRC-04 — Vortex depression geometry

**A:** In stationary inviscid circular flow, $\partial_r p=\rho v_\theta^2/r$ and $\partial_z p=-\rho g$. Constant-pressure free surface $z=h(r)$ implies $h'(r)=v_\theta^2/(gr)\ge0$. Forced vortex $v_\theta=\omega r$ gives $h(r)-h(0)=\omega^2r^2/(2g)$. Free vortex outside a core, $v_\theta=K/r$, gives $h(r)=h_\infty-K^2/(2gr^2)$. The ideal central singularity is nonphysical. The depression arises from existing gravity and motion, not newly generated gravity [R1].

**O:** For a finite core with $v_\theta=\omega r$ inside $R_c$ and $\omega R_c^2/r$ outside, derive a matched finite-depth equilibrium and prove perturbative stability under small draining radial flow satisfying free-boundary equations. The unperturbed surface is $C^1$ at the join because velocities agree; generally not $C^2$. Reduction: match integration constants, enforce volume and boundary conditions, bound radial acceleration and viscous error; compare with measured tank profiles. Lean: height_monotone checks finite increments only.

## 6. IRC-05 — Collective particle interactions

**A/F:** Conservative transfer $e'_1=e_1-q$, $e'_2=e_2+q$ for $0\le q\le e_1$ preserves the sum. Uniform even- and odd-parity laws on $\{0,1\}^n$, $n\ge2$, have identical proper-subset marginals (the missing bit pairs completions) but disjoint full supports. Local behavior cannot certify a collective sector. This relates to the prior Wilson hidden-charge countermodel; it is not a demonstration of that behavior in the actual Wilson theory.

**O:** Find a sequence of charge-resolving multiscale observations of connected Wilson models with uniformly summable conditional affinity loss in spacing and volume, or exhibit a counterexample for the actual interacting theory. Reduction: disintegrate measures, retain all center and holonomy labels needed by physical energy forms, bound renormalized likelihood losses and neutral/charged estimates. Acceptance: uniform actual running-coupling control, not parity toys. Lean: two_cell_budget; test finite parity in extended work.

## 7. IRC-06 — Gauge-field energy and spacetime

**A/C:** In classical EYM with zero cosmological constant, $R(u,u)=8\pi T(u,u)$ owing to trace-free stress-energy. This is a matched-point/frame statement, not a universal full-curvature comparison. A vacuum black hole may have zero Ricci curvature yet nonzero Weyl curvature.

**O:** Construct a gauge-invariant coarse-graining map for classical EYM stress and curvature test observables and prove convergence to weak Einstein equations for a controlled family. Quantum extension requires renormalized stress-tensor expectations, not bare lattice energy. Reduction: choose covariant discretization, control constraint errors, tightness, nonlinear products and fluxes; compare to reference smooth solution. Acceptance: genuine continuum classical limit or clearly stated weaker result. Lean: source_sum_bound, scalar positivity.

## 8. IRC-07 — Gauge-field gravitational collapse

**C:** In spherical symmetry, $1-2m/r=g^{ab}\partial_a r\partial_b r$. With future ingoing expansion negative and consistently normalized future null normals, $2m/r>1$ implies negative outgoing expansion, hence a trapped sphere. It does not alone prove a global event horizon. The margin $2m-r>0$ survives perturbations when $2\delta m-\delta r\ge0$.

**O:** For smooth spherical compact-group EYM characteristic data with fixed support, prove an explicit integrated incoming gauge-flux threshold guaranteeing a future trapped sphere before a controlled affine parameter. Reduction: derive null constraints, mass evolution, focusing, bootstrap regularity, compare subcritical and supercritical solutions. Existing colored and critical-collapse results motivate the question [R4,R5]. Acceptance: real EYM solution, correct null-expansion signs and regular development. Lean: compactness_perturbation.

## 9. IRC-08 — Effective vortex horizons

**A:** Ideal nondispersive waves in a radial inflow of speed $u\ge0$ have outward radial characteristic $\dot r=c_s-u$ for wave speed $c_s>0$. When $u>c_s$, this characteristic points inward; for draining $u=A/r$, constant $c_s$, the sonic radius is $r_h=A/c_s$. Equality at one point alone is not a global horizon. Swirl affects the effective metric and possible ergoregion; rotation alone need not block radial escape. Dispersion and boundaries matter [R2,R3].

**O:** Bound outgoing low-frequency transmission through a perturbed acoustic metric with transverse sonic crossing and absorbing inner boundary. Specify admissible dispersion and exclude modes with group speed exceeding inflow. Reduction: characteristics, wave energy estimates, perturbative errors, no-drain and no-rotation controls. Acceptance: quantitative wave propagation estimate, not literal GR identification. Lean: sonic_outward_nonpositive, sonic_strict_inward.

## 10. IRC-09 — Galactic rotation and density waves

**A:** Spherical Newtonian circular speed obeys $v_c^2(r)=GM(<r)/r$. A point mass gives $v_c\propto r^{-1/2}$; a flat curve $v_c=v_0$ instead requires $M(<r)=v_0^2r/G$ over the interval in this approximation. For a nonspherical disk $v_c^2=r\partial_r\Phi(r,0)$. Spiral arms can be moving density patterns, not streams of stars falling into a central hole. The Milky Way's approximately four-million-solar-mass black hole is a tiny fraction of its estimated 1.5-trillion-solar-mass total [R7,R8].

**O:** Fit a disk+bulge+halo+black-hole model with torque diagnostics and determine whether it predicts held-out spiral pattern speeds and rotation curves more accurately than standard baselines. Reduction: compare central-only, spherical distributed and axisymmetric disk models; include uncertainties and preregister holdout. Acceptance: out-of-sample discrimination. Lean: enclosed_mass_split, no galaxy dynamics.

## 11. IRC-10 — Black-hole causal information boundary

**A:** In a directed graph $G=(V,E)$, let $I\subset V$ be forward-closed: $x\in I$ and $(x,y)\in E$ imply $y\in I$. Induction on finite path length proves no path beginning in $I$ ends outside it. This is an abstract reachability theorem; a GR black-hole region in asymptotically flat spacetime is the complement of the causal past of future null infinity, not simply a locally identified graph sink.

**O:** Given a specified globally hyperbolic exterior spacetime and known causal boundary, prove causal graph reachability converges for endpoint pairs separated from the causal boundary by a positive margin; quantify false positives/negatives. Extend to null infinity only with controlled asymptotic limits. Reduction: embedding, causal edge soundness, path approximation completeness, limit control. Acceptance: causal consistency, not a claim that all unused particles fall into holes. Lean: Reach, closed_region, inaccessible.

## 12. IRC-11 — Conservation-preserving archival analogue

**A:** Encode a global state $s$ into visible and hidden components $(o(s),a(s))$. A decoder $D$ satisfying $D(o(s),a(s))=s$ implies injectivity. A visible observation alone can be many-to-one: the first bit of a two-bit state loses the second; retaining both allows reconstruction. For a visible value with $k$ compatible states, at least $k$ distinct archive values are necessary for exact decoding (pigeonhole argument). Energy transfer into an archive can preserve an additive count without preserving information; conversely information injectivity alone says nothing about energy.

**O:** Design finite reversible information dynamics with nonnegative energy, finite archive capacity and specified observation channel; derive joint energy and information-capacity constraints and compare with irreversible deletion. Quantum variant: isometric encoding and partial trace, not a literal Hawking mechanism. Reduction: prove capacity and budget separately; characterize observer inaccessibility versus destruction. Acceptance: reversible model and explicit limitations. Lean: archive_transfer, decoder_implies_injective.

## 13. IRC-12 — Emergent geometry in computational models

**A/C:** Equal observation maps for two hypotheses cannot distinguish them via deterministic tests; equal induced laws imply identical statistics for randomized tests. Thus an unobservable simulator is not established by analogy. A computational model reproducing known equations is not evidence that reality is simulated.

**O:** Choose finite local graph or cellular rules with energy/flux constraints, define scale-dependent causal relation and distances, and prove convergence of independently specified propagation and geometry observables on a benchmark family. Begin with a known acoustic metric before EYM. Reduction: metric or causal axioms, compactness, approximation, convergence, held-out predictions. Acceptance: specify a falsifiable prediction differentiating the proposed model from known physics. Lean: identical_observation.

## 14. YM-GR-01 — Interaction energy to curvature

**C:** Trace-free classical matter gives $R(u,u)=8\pi T^{YM}(u,u)$ in matched frames with $\Lambda=0$. A bound on differences in stress components gives a corresponding Ricci-component difference, not a full Riemann bound, since Weyl curvature is independent.

**O:** Derive gauge-invariant uniform-in-cutoff stress-energy and curvature-energy bounds for a specified regular classical EYM family with matched initial data. Establish constraint preservation, nonlinear product estimates and a verified continuum passage. Separate quantum renormalized stress-energy and fluctuations. Related IRC-01/06. Lean: source_sum_bound only.

## 15. YM-GR-02 — Rotational gauge energy and frame-dragging

**C:** With axial Killing vector $\phi^\mu$ and symmetric conserved stress, $j^\mu=T^{\mu\nu}\phi_\nu$ obeys $\nabla_\mu j^\mu=0$ by contraction with the Killing antisymmetry. Its integrated flux yields matter angular-momentum balance, not all ADM angular momentum. Define frame-dragging by a specific operational observable, not coordinate rotation.

**O:** For regular slowly rotating stationary EYM perturbations with prescribed gauge currents, derive the first-order response of precession or a fixed-clock Sagnac delay and bound the nonlinear remainder. Compare opposite angular momentum and a nonrotating reference. Reduction: solve linearized constraints, prove gauge invariance and remainder estimates. Lean: spin_flux and internal_torque_cancels.

## 16. YM-GR-03 — Vortex–horizon correspondence

**C:** A barotropic inviscid irrotational background and nondispersive linear perturbations support an acoustic effective metric [R2,R3]. A sonic surface differs from an event horizon in vacuum GR. Surface gravity comparisons require compatible time normalization.

**O:** On a prescribed rotating black-hole slice and draining-fluid annulus, construct an explicit map comparing wave characteristics and prove a residual error estimate including boundaries and dispersion. Distinguish ergoregion from horizon. Acceptance: quantified comparison and invariant observables; no claim that Earth-gravity-driven depression generates spacetime curvature. Lean: scalar characteristic signs.

## 17. YM-GR-04 — Curvature–energy feedback

**C:** For a nonnegative energy functional $\mathcal E'(t)\le K\mathcal E(t)+f(t)$, multiply by $e^{-Kt}$ and integrate to obtain $\mathcal E(t)\le e^{Kt}\mathcal E(0)+\int_0^t e^{K(t-s)}f(s)\,ds$. Negative $K$ with zero forcing implies decay; positive $K$ merely allows an upper bound on growth and is not an instability proof. Coupled energies can use weighted sums if cross terms are controlled.

**O:** Derive a gauge-compatible energy for coupled curvature/gauge derivatives near a chosen EYM reference and establish a coercive bound with integrable or dissipative coefficients and boundary flux. If there is an unstable linear mode, separately prove nonlinear relevance. Reduction: commute covariant equations, estimate nonlinear coupling, bootstrap continuity, compare against colored-black-hole instabilities. Lean: two_step_loss is a discrete budget.

## 18. YM-GR-05 — Mass gap on curved spacetime

**C:** Let closed semibounded forms $q_0,q_1$ share a dense form domain on a common centered Hilbert subspace. Assume $q_0[v]\ge\Delta\|v\|^2$, $\Delta>0$, and $|q_1[v]-q_0[v]|\le\epsilon\|v\|^2$, $0\le\epsilon<\Delta$. Then $q_1[v]\ge(\Delta-\epsilon)\|v\|^2$. The variational principle yields a lower spectral bound if the subspace reduces the operator and vacuum normalization is compatible. With relative error, $q_1\ge(1-\eta)q_0-\epsilon\|\cdot\|^2$ gives $(1-\eta)\Delta-\epsilon>0$ as sufficient condition. A lapse tending to zero at a horizon may redshift local energies toward zero for asymptotic time; local rest-mass scales do not guarantee a global Killing-energy gap. Nonstationary backgrounds may lack a preferred energy spectrum.

**O:** Prove or refute stability of a physical-time gap on a horizon-free static background with lapse bounded above and below, compatible gauge-invariant physical sector and *assumed* verified flat-space gap. Then separately study whether trial sequences near a horizon invalidate the global estimate or require a weighted replacement. Flat-space Yang–Mills existence and mass gap remain open [R9]. Prior conditional reductions and lattice estimates [R10,R11] do not supply this premise. Reduction: common form cores, vacuum identification, metric/renormalized interaction errors and controlled continuum limits. Lean: gap_survives_error is an integer analogue.

## 19. YM-GR-06 — Horizon formation by gauge energy

**C:** For an affinely parameterized twist-free future null congruence in four dimensions, Raychaudhuri gives $\theta'=-\theta^2/2-\sigma_{ab}\sigma^{ab}-R_{ab}k^ak^b$. Under the null energy condition, $\theta'\le-\theta^2/2$. If initially $\theta_0<0$, compare to the explicit equality solution: focusing occurs by $2/|\theta_0|$ if the congruence remains extendible. Compact-group classical Yang–Mills satisfies the null energy condition. This is focusing, not a standalone black-hole theorem.

**O:** For initially untrapped regular characteristic spherical EYM data, quantify an incoming gauge-flux threshold that makes the outgoing expansion negative while the ingoing expansion remains negative and the solution is regular up to the candidate sphere. Then apply IRC-07. Reduction: constraints, Raychaudhuri, flux mass evolution, local development, correct signs. Acceptance: distinguish trapped sphere, apparent horizon and global event horizon; no cosmic censorship conclusion. Lean: compactness_perturbation, compact_without_spin (scalar counterexample to the necessity of spin in the proxy model).

## 20. Verification, dependency plan and falsification

Dependencies: IRC-01/06 -> YM-GR-01 -> IRC-07/YM-GR-06; IRC-02/03 -> YM-GR-02; IRC-04/08 -> YM-GR-03; IRC-05 + YM-GR-01 -> YM-GR-04; prior YM conditional reductions + form comparison -> YM-GR-05; IRC-10/11 -> IRC-12. Prior work is not silently assumed as a solved physical premise.

The companion IRC.lean contains 20 named kernel-checked supporting theorems and an inductive reachability relation, with printed axiom dependencies (six axiom-free, fourteen using only standard axioms). Reproduce with Lean 4.33.1 (lean +leanprover/lean4:v4.33.1 IRC.lean). The separate audit records observed toolchain, digest and kernel status. The exact rational and finite regression program test_irc.py has 12 test methods; run python3 test_irc.py. They check finite arithmetic, vortex profiles and graph examples, not continuum experiments. No theorem here formalizes the full EYM PDE, non-Abelian quantum fields, cosmic censorship or galaxy formation. No claim of new physical law or novelty is made.

Reject unqualified energy-to-scalar-curvature monotonicity (trace-free YM), rotation-required black holes (Schwarzschild), central-only galaxy mass model (distributed mass), local-to-global inference (parity), and equating inaccessibility with deletion (injective encoding). Original conjecture acceptance requires explicit domains, reproducible inputs, error budgets, reference baselines, independent review, and proof or counterexample.

## References and prior work

1. A. Smits, rotating flows and free vortex profile, *A Physical Introduction to Fluid Mechanics*, https://courses.washington.edu/me431/handouts/Smits_text_part1.pdf
2. W. G. Unruh, Experimental Black-Hole Evaporation?, Phys. Rev. Lett. 46 (1981), 1351. https://doi.org/10.1103/PhysRevLett.46.1351
3. E. S. Oliveira, S. R. Dolan and L. C. B. Crispino, Absorption of planar waves in a draining bathtub, Phys. Rev. D 81 (2010), 124013. https://doi.org/10.1103/PhysRevD.81.124013
4. P. Bizoń, Colored black holes, Phys. Rev. Lett. 64 (1990), 2844. https://doi.org/10.1103/PhysRevLett.64.2844
5. C. Gundlach and J. M. Martín-García, Critical Phenomena in Gravitational Collapse, Living Reviews (2007). https://doi.org/10.12942/lrr-2007-5
6. X. Calmet and S. D. H. Hsu, A brief history of Hawking's information paradox (2022). https://doi.org/10.1209/0295-5075/ac81e8
7. NASA/ESA, spiral-arm density patterns, https://science.nasa.gov/missions/hubble/hubble-comes-face-to-face-with-spirals-arms/
8. NASA/ESA, Hubble and Gaia mass estimate, https://science.nasa.gov/missions/hubble/what-does-the-milky-way-weigh-hubble-and-gaia-investigate/
9. A. Jaffe and E. Witten, Yang–Mills Existence and Mass Gap, Clay Mathematics Institute, https://www.claymath.org/millennium/yang-mills-the-maths-gap/
10. I. Manoharan, Two Kernel-Checked Finite-Measure Implications in a Yang–Mills Reduction Chain, https://doi.org/10.5281/zenodo.25641912
11. I. Manoharan, Wilson midpoint free energy obstruction and localized conditional criterion, https://doi.org/10.5281/zenodo.25638541
12. I. Manoharan, public concept archive, https://github.com/ilakkmanoharan/ilak-conjectures/blob/main/CONCEPTS.md
13. CERN, asymptotic freedom and hadronization, https://home.cern/partons-hadrons/
14. NASA, black hole anatomy, https://science.nasa.gov/universe/black-holes/anatomy/

High energy is not synonymous with strong coupling: asymptotic freedom in QCD [R13] motivates distinct ultraviolet and infrared analyses.
