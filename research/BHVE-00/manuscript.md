# Black Hole–Vortex Correspondence: Draining Flows, Causal Analogues, and Obstructions to Physical Identity

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA
ORCID: https://orcid.org/0009-0008-8073-5416
Research ID: BHVE-00 | Version: 0.1 | 2026-12-28
Status: Research-program preprint draft; restricted supporting proofs checked; independent review pending.

## Abstract
We investigate the proposal that black holes and draining water vortices have a common microscopic mechanism. In an ideal axisymmetric acoustic model, radial flow and circulation determine horizon and ergosurface radii. In a purely circular ideal vortex, angular-momentum conservation fixes the velocity and pressure depression. We formally check restricted algebraic implications, including a two-radius obstruction to identifying a free vortex acceleration with inverse-square gravity. A prescribed Painleve-Gullstrand radial coefficient matches the Schwarzschild coefficient, but the prescription is not a derivation of Einstein gravity. Zero circulation still permits the ideal acoustic horizon. The physical equivalence conjecture remains unresolved as a substrate hypothesis; the literal identity with ordinary viscous water fails for nonrotating black holes and different dynamics.

## 1. Research questions
1. How do radial inflow, rotation, pressure and viscosity produce a draining vortex?
2. Which acoustic metric components and characteristic horizons correspond to black-hole geometry?
3. Can an actual microscopic medium recover Einstein dynamics and nonrotating collapse without imposing them?

## 2. Background and prior work
The draining-bathtub analogue is established literature [1,2]; laboratory studies have reported rotational superradiance in water waves [3]. These observations support selected wave-scattering correspondences, not an identity between water and spacetime. General relativity permits Schwarzschild (zero angular momentum) and Kerr (rotating) vacuum exteriors [4]. The event horizon is a one-way causal boundary, not a drain of a material fluid. A gas accretion disc is distinct from the black hole and can have viscous/turbulent angular momentum transport. Related research: existing owner CCGV-02 PR https://github.com/ilakkmanoharan/ilak-conjectures/pull/24; this distinct batch addresses explicit acoustic horizon algebra and impossibility of free-vortex inverse-square identity, not a replacement of CCGV-02.

## 3. Definitions, assumptions and mathematical derivations
Use cylindrical radius r>0 and prescribe v=-A/r e_r+B/r e_theta for constants A>0, B real, with constant sound speed cs>0. For constant density and thickness, radial mass flux is proportional to r*v_r=-A. Specific angular momentum is r*v_theta=B, so an inward parcel speeds up azimuthally if B is unchanged. Steady radial Euler for pure circular flow (A=0) gives dp/dr=rho*v_theta^2/r = rho*B^2/r^3. Integrating from infinity yields p(r)=p_inf-rho*B^2/(2r^2). For combined irrotational inflow and circulation, ideal Bernoulli instead involves A^2+B^2, subject to forcing and boundary conditions. Viscosity is not a requirement for an ideal vortex; it redistributes momentum, dissipates energy and regularizes realistic cores. One piecewise Rankine profile is B*r/R^2 inside core radius R>0 and B/r outside. It is bounded and matches at R, not a full Navier-Stokes existence/stability result.
Assume a locally irrotational, inviscid barotropic background, away from the singular core. Acoustic perturbations see the effective metric, up to conformal factor,
ds^2= -cs^2*dt^2 + (dr+A/r*dt)^2 + (r*dtheta-B/r*dt)^2 + dz^2.
Outgoing radial sound characteristics satisfy dr/dt=cs-A/r (zero azimuthal relative component). The acoustic horizon radius is rH=A/cs and the stationary-limit radius is rE=sqrt(A^2+B^2)/cs, with rE>=rH. At B=0 the horizon remains. The Lean checks concern radii and speed, not global causal structure.
A free circular vortex yields acceleration B^2/r^3. Newtonian acceleration is mu/r^2, mu=GM. Matching at r requires B^2=mu*r and matching at 2r requires B^2=2*mu*r; contradiction for nonzero mu,r. A Keplerian circular speed v^2=mu/r reproduces the law only by assumption.
The radial Painleve-Gullstrand representation of Schwarzschild has velocity magnitude sqrt(2GM/r), not A/r. Its tt coefficient is -c^2+2GM/r; the conditional coefficient calculation is verified. Full metric equality requires corresponding cross terms, metric dimension, conformal factor, curvature and causal cones, and fluid constitutive constraints. Even an isometric analogue for perturbations would not imply self-consistent Einstein gravitational dynamics.

## 4. Numbered reductions and hypotheses
This is the 24-objective dependency map for the present program. It is not an exhaustive statement of every possible mathematical obligation; additional dependencies must be registered as the microscopic model becomes precise. Each R.H identifier points to a separate checked theorem or unresolved obligation. Mathematical results that are known from the literature but not formalized here are explicitly labeled.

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


## 5. Checked supporting theorems and human-readable proofs
**BHVE-01.R1.H1** — Cancel nonzero r in r*(-A/r). Exact Lean declaration: `BHVE.BHVE_01_R1_H1`.

**BHVE-04.R1.H1** — Cancel nonzero r in r*(B/r). Exact Lean declaration: `BHVE.BHVE_04_R1_H1`.

**BHVE-05.R1.H1** — Multiply both sides by positive r1*r2; monotonicity follows from B>0 and r1<r2. Exact Lean declaration: `BHVE.BHVE_05_R1_H1`.

**BHVE-06.R1.H1** — Normalize the rational power expression rho*(B/r)^2/r. Exact Lean declaration: `BHVE.BHVE_06_R1_H1`.

**BHVE-07.R1.H1** — The pressure deficit is strictly positive by rho>0, B^2>0 and r>0. Exact Lean declaration: `BHVE.BHVE_07_R1_H1`.

**BHVE-09.R1.H1** — At r=R, cancel nonzero R to match B/R. Exact Lean declaration: `BHVE.BHVE_09_R1_H1`.

**BHVE-13.R1.H1** — Substitute r=A/cs, with A and cs nonzero. Exact Lean declaration: `BHVE.BHVE_13_R1_H1`.

**BHVE-14.R1.H1** — After multiplying by cs^2>0, the inequality is A^2<=A^2+B^2. Exact Lean declaration: `BHVE.BHVE_14_R1_H1`.

**BHVE-17.R1.H1** — A/cs>0 and the radial speed identity follow from positivity and BHVE-13.R1.H1. Exact Lean declaration: `BHVE.BHVE_17_R1_H1`.

**BHVE-18.R1.H1** — Subtract two matching conditions to obtain mu*r=0, contradicting nonzero factors. Exact Lean declaration: `BHVE.BHVE_18_R1_H1`.

**BHVE-18.R1.H2** — Substitute the prescribed Kepler speed, then normalize the fraction. Exact Lean declaration: `BHVE.BHVE_18_R1_H2`.

**BHVE-15.R1.H1** — Substitute the assumed escape-speed square into the coefficient. Exact Lean declaration: `BHVE.BHVE_15_R1_H1`.

## 6. Counterexamples, limitations and falsification
A Schwarzschild black hole with zero angular momentum is a counterexample to the assertion that black-hole formation necessarily requires initial rotation. Gravity is not ordinary fluid viscosity. The ideal cylindrical vortex and Newtonian gravity have different acceleration exponents; exact matching at two radii is impossible for fixed nonzero circulation and mass parameter. Boundary conditions also differ: a laboratory drain transports material to a sink, whereas an event horizon restricts future causal propagation. An emergent-gravity theory must address rather than assume these distinctions.

## 7. Reproducibility and experimental results
Twelve ideal model cases from A=(0.5,1,2), B=(0,0.5,1,2), cs=1.25 verify horizon speed and radius ordering; B=0 yields coincident squared radii. Four normalized radii show vortex/gravity acceleration ratio 1/r. These are synthetic algebraic checks, not observations.

A=0.5, B=0.0: rH=0.400000, rE=0.400000
A=0.5, B=0.5: rH=0.400000, rE=0.565685
A=0.5, B=1.0: rH=0.400000, rE=0.894427
A=0.5, B=2.0: rH=0.400000, rE=1.649242
A=1.0, B=0.0: rH=0.800000, rE=0.800000
A=1.0, B=0.5: rH=0.800000, rE=0.894427
A=1.0, B=1.0: rH=0.800000, rE=1.131371
A=1.0, B=2.0: rH=0.800000, rE=1.788854
A=2.0, B=0.0: rH=1.600000, rE=1.600000
A=2.0, B=0.5: rH=1.600000, rE=1.649242
A=2.0, B=1.0: rH=1.600000, rE=1.788854
A=2.0, B=2.0: rH=1.600000, rE=2.262742

Reproduce Lean from the pinned toolchain and Mathlib checkout, using the commands below. The source contains 12 named theorems with explicit #print axioms calls. All compiled with exit code 0 on the local toolchain and all audited declarations depend only on the standard axioms propext, Classical.choice and Quot.sound. No sorry, admit, unjustified axiom or synthetic proof. The formal results are supporting statements with exact assumptions; the remaining continuum and physical claims are not formally established. The logs preserve the initial pass and, where relevant, the intermediate import error; only lean-final.log is the successful final audit. Remote CI has not yet been observed.
Run: git clone --branch v4.33.1 https://github.com/leanprover-community/mathlib4.git
In that checkout verify commit 0df444a360eaa60ab8c11dca51a86af692955474; install Lean 4.33.1 via elan; run lake exe cache get. Then run lake env lean /absolute/path/to/BHVE-00/lean/BHVE.lean (retain stdout/stderr and exit). Use Python 3 to execute experiments/run.py and tests/test_experiment.py. Verify SHA256SUMS from the research directory. See evidence/proof_matrix.json for per-atom exact declarations and LEAN_AUDIT.md for scope.

## 8. Remaining hypotheses and next decisive objective
BHVE-12 and BHVE-15: formalize linearized Euler/continuity and acoustic metric with full tensor conventions; compare against the Schwarzschild Painleve-Gullstrand metric and prove a clearly scoped obstruction or constructive equivalence. BHVE-21 requires a conserved source and Einstein continuum derivation.
See OPEN_PROBLEMS.md for the full list of outstanding obligations. The exact scope and generalizations are not established by elementary algebra. No claim of a completed quantum-gravity theory or proof of simulation is made.

## 9. Authorship, disclosure and release metadata
Research concept and requested questions: Ilakkuvaselvi Manoharan. AI assistance: ChatGPT developed the reduction catalog, supporting derivations, Lean sources, synthetic regression, and manuscript draft under the author's direction. Independent scientific and author review of this new exact version is not represented as completed. Research manuscript intended for CC BY 4.0 subject to venue rules; source licenses of imported dependencies are unchanged. No new DOI or peer-reviewed acceptance claimed.

## References
[1] Barcelo, Liberati and Visser, Analogue Gravity, Living Rev. Relativity 14, 3 (2011). https://doi.org/10.12942/lrr-2011-3

[2] Dartmouth engineering course notes, Swirling flows. https://cushman.host.dartmouth.edu/courses/engs250/Swirling-flows.pdf

[3] Torres et al., Rotational superradiant scattering in a vortex flow, Nature Physics (2017). https://nottingham-repository.worktribe.com/OutputFile/967001

[4] NASA Scientific Visualization Studio, Black Hole with Accretion Disk Visualization. https://svs.gsfc.nasa.gov/14619/
