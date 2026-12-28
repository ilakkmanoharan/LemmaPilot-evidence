# Dependency and hypothesis register

## BHVE-01 — Mass conservation
Dependencies: primitive definitions.

**BHVE-01.R1.H1** (checked reduction): Cancel nonzero r in r*(-A/r).
Exact declaration: `BHVE.BHVE_01_R1_H1`.

**BHVE-01.R2.H1** (residual): divergence PDE R2.H1 pending..

Scope / dependency target: For r>0, establish r*v_r=-A for v_r=-A/r, the constant-density axisymmetric radial mass flux per 2*pi*rho times depth.
Status: R1.H1 checked; divergence PDE R2.H1 pending.

## BHVE-02 — Radial inflow
Dependencies: 01.

**BHVE-02.R1.H1** (not kernel checked): Solve steady radial continuity with sink boundary flux Q and thickness d: v_r=-Q/(2*pi*rho*d*r); prove mass balance on each annulus.

Status: Analytic conditional model; real boundary-value problem pending.

## BHVE-03 — Initial angular momentum
Dependencies: 02.

**BHVE-03.R1.H1** (not kernel checked): Define circulation Gamma=integral v dot dl, and show B=Gamma/(2*pi) in a circular annulus; permit B=0.

Status: Known analytic case; no requirement that all black holes rotate.

## BHVE-04 — Angular momentum
Dependencies: 03.

**BHVE-04.R1.H1** (checked reduction): Cancel nonzero r in r*(B/r).
Exact declaration: `BHVE.BHVE_04_R1_H1`.

Scope / dependency target: For v_theta=B/r, prove r*v_theta=B at all r!=0; derive material conservation for torque-free axisymmetry separately.
Status: R1.H1 checked, torque-free PDE R2.H1 pending.

## BHVE-05 — Free vortex
Dependencies: 04.

**BHVE-05.R1.H1** (checked reduction): Multiply both sides by positive r1*r2; monotonicity follows from B>0 and r1<r2.
Exact declaration: `BHVE.BHVE_05_R1_H1`.

Scope / dependency target: With B>0 and 0<r1<r2 prove B/r2<B/r1.
Status: R1.H1 checked.

## BHVE-06 — Pressure equilibrium
Dependencies: 05.

**BHVE-06.R1.H1** (checked reduction): Normalize the rational power expression rho*(B/r)^2/r.
Exact declaration: `BHVE.BHVE_06_R1_H1`.

**BHVE-06.R2.H1** (residual): R2.H1 differential derivation pending..

Scope / dependency target: Algebraically rho*v_theta^2/r=rho*B^2/r^3 for circular flow; derive dp/dr=rho*v_theta^2/r from radial Euler equation.
Status: R1.H1 checked algebraically; R2.H1 differential derivation pending.

## BHVE-07 — Pressure depression
Dependencies: 06.

**BHVE-07.R1.H1** (checked reduction): The pressure deficit is strictly positive by rho>0, B^2>0 and r>0.
Exact declaration: `BHVE.BHVE_07_R1_H1`.

**BHVE-07.R2.H1** (residual): radial-flow Bernoulli correction and derivative pending..

Scope / dependency target: For A=0 and p=p_inf-rho*B^2/(2r^2), prove p<p_inf for r,rho>0 and B!=0.
Status: R1.H1 checked; radial-flow Bernoulli correction and derivative pending.

## BHVE-08 — Viscosity
Dependencies: 04,06.

**BHVE-08.R1.H1** (not kernel checked): For incompressible Navier-Stokes with positive viscosity and no-slip/periodic boundaries, establish energy dissipation balance and angular momentum flux from stresses.

Status: Known conditional continuum identity; no black-hole equivalence.

## BHVE-09 — Finite core
Dependencies: 05,08.

**BHVE-09.R1.H1** (checked reduction): At r=R, cancel nonzero R to match B/R.
Exact declaration: `BHVE.BHVE_09_R1_H1`.

**BHVE-09.R2.H1** (residual): energy integral and stability pending..

Scope / dependency target: At R!=0 prove solid-body prescription B*r/R^2 matches B/r at r=R; prove finite energy per length on bounded annulus+core.
Status: R1.H1 checked continuity; energy integral and stability pending.

## BHVE-10 — Vortex stability
Dependencies: 08,09.

**BHVE-10.R1.H1** (not kernel checked): Specify boundary forcing, Re and perturbation norms; prove spectral or nonlinear stability of the chosen regularized draining solution.

Status: Open.

## BHVE-11 — Quantum circulation
Dependencies: 03.

**BHVE-11.R1.H1** (not kernel checked): For a superfluid order parameter rho^1/2 exp(i*n*theta), derive v_theta=n*hbar/(mr), Gamma=n*h/m; include core density depletion.

Status: Known ideal formula; derivation and physical substrate claim pending.

## BHVE-12 — Acoustic metric
Dependencies: 01,04,06.

**BHVE-12.R1.H1** (not kernel checked): For barotropic inviscid irrotational background away from core, linearize continuity and Euler to obtain acoustic metric and wave operator.

Status: Known conditional analogue; Lean PDE/geometry pending.

## BHVE-13 — Acoustic horizon
Dependencies: 12.

**BHVE-13.R1.H1** (checked reduction): Substitute r=A/cs, with A and cs nonzero.
Exact declaration: `BHVE.BHVE_13_R1_H1`.

**BHVE-13.R2.H1** (residual): R2.H1 characteristic and causal proof pending..

Scope / dependency target: For A,c_s>0, verify v_r(A/c_s)=-c_s; derive radial outgoing characteristic dr/dt=c_s-A/r and prove no outward crossing from inside in the ideal model.
Status: R1.H1 checked; R2.H1 characteristic and causal proof pending.

## BHVE-14 — Ergosurface
Dependencies: 12,13.

**BHVE-14.R1.H1** (checked reduction): After multiplying by cs^2>0, the inequality is A^2<=A^2+B^2.
Exact declaration: `BHVE.BHVE_14_R1_H1`.

**BHVE-14.R2.H1** (residual): horizon nature pending..

Scope / dependency target: With c_s>0, prove (A/c_s)^2 <= (A^2+B^2)/c_s^2; show equality at B=0 and derive stationary-limit condition from g_tt=0.
Status: R1.H1 checked squared inequality; horizon nature pending.

## BHVE-15 — Schwarzschild correspondence
Dependencies: 12,13.

**BHVE-15.R1.H1** (checked reduction): Substitute the assumed escape-speed square into the coefficient.
Exact declaration: `BHVE.BHVE_15_R1_H1`.

**BHVE-15.R2.H1** (residual): physical metric equality not established..

Scope / dependency target: Prescribe v^2=2GM/r and show -(c^2-v^2)=-c^2+2GM/r; then compare full 3+1 acoustic metric, density conformal factor and Einstein tensor.
Status: R1.H1 checked coefficient; physical metric equality not established.

## BHVE-16 — Kerr correspondence
Dependencies: 12,14,15.

**BHVE-16.R1.H1** (not kernel checked): Construct a tensorial correspondence or prove obstruction for full Kerr exterior including causal structure, curvature invariants and frame dragging.

Status: Open; same spiral visual appearance insufficient.

## BHVE-17 — Nonrotating collapse
Dependencies: 13,15.

**BHVE-17.R1.H1** (checked reduction): A/cs>0 and the radial speed identity follow from positivity and BHVE-13.R1.H1.
Exact declaration: `BHVE.BHVE_17_R1_H1`.

**BHVE-17.R2.H1** (residual): Schwarzschild collapse not deduced..

Scope / dependency target: Show positive acoustic horizon A/c_s and radial crossing speed even when B=0; separately derive a general relativistic collapse solution with zero angular momentum from matter dynamics.
Status: R1.H1 checked acoustic algebra; Schwarzschild collapse not deduced.

## BHVE-18 — Newtonian limit
Dependencies: 05,15.

**BHVE-18.R1.H1** (checked reduction): Subtract two matching conditions to obtain mu*r=0, contradicting nonzero factors.
Exact declaration: `BHVE.BHVE_18_R1_H1`.

**BHVE-18.R1.H2** (checked reduction): Substitute the prescribed Kepler speed, then normalize the fraction.
Exact declaration: `BHVE.BHVE_18_R1_H2`.

**BHVE-18.R2.H1** (residual): R2.H1 derive, not assume, Kepler profile..

Scope / dependency target: Prove a 1/r free vortex cannot match mu/r^2 acceleration at r and 2r for mu,r!=0. If v^2=mu/r, then v^2/r=mu/r^2.
Status: R1.H1/H2 checked; R2.H1 derive, not assume, Kepler profile.

## BHVE-19 — Frame dragging
Dependencies: 16.

**BHVE-19.R1.H1** (not kernel checked): Recover weak-field gravitomagnetic precession dependence on J and r and compare with angular velocity field of the proposed substrate; distinguish coordinate effects.

Status: Open.

## BHVE-20 — Stress-energy
Dependencies: 08,16.

**BHVE-20.R1.H1** (not kernel checked): Construct a diffeomorphism-invariant action and a stress tensor T with covariant divergence zero on-shell, including coupling to matter.

Status: Open microscopic proposal.

## BHVE-21 — Einstein emergence
Dependencies: 15,16,20.

**BHVE-21.R1.H1** (not kernel checked): Derive Einstein tensor plus cosmological constant from a continuum limit with conserved source, appropriate low-energy Newton constant, and controlled error.

Status: Open; acoustic metric alone does not imply Einstein dynamics.

## BHVE-22 — Horizon thermodynamics
Dependencies: 13,16,21.

**BHVE-22.R1.H1** (not kernel checked): For regular stationary horizon compute surface gravity and entropy; derive Hawking-like spectrum under stated conditions and compare with physical black-hole thermodynamics.

Status: Analogue kinematics known; microscopic physical entropy open.

## BHVE-23 — Radiation
Dependencies: 16,21.

**BHVE-23.R1.H1** (not kernel checked): Derive outgoing tensor perturbations, two polarizations, energy flux and spectral ringdown; compare to GR, not just sound scattering.

Status: Open.

## BHVE-24 — Observational equivalence
Dependencies: 18,19,21,22,23.

**BHVE-24.R1.H1** (not kernel checked): Specify likelihoods for nonrotating and rotating sources, lensing, timing, waves; match GR across tests or identify statistically distinguishable residuals.

Status: Open. No physical equivalence claim.

