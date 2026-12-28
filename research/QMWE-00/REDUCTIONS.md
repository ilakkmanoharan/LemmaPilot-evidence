# Dependency and hypothesis register

## QMWE-01 — State representation
Dependencies: primitive definitions.

**QMWE-01.R1.H1** (not kernel checked): Define q=(q_j,p_j) for a classical lattice and psi in a complex Hilbert space for a quantum lattice; construct an explicit map preserving all operational probabilities.

Status: Open: no such universal map is supplied.

## QMWE-02 — Local interaction
Dependencies: 01.

**QMWE-02.R1.H1** (not kernel checked): For a nearest-neighbor chain, m*qddot_j=K*(q_(j+1)-2*q_j+q_(j-1)); derive this from a specified local Hamiltonian with periodic boundary conditions.

Status: Known derivation; full Hamiltonian formalization pending.

## QMWE-03 — Probability conservation
Dependencies: 01,02.

**QMWE-03.R1.H1** (checked reduction): Expand both squares; mixed terms cancel and the result factors as (c^2+s^2)I.
Exact declaration: `QMWE.QMWE_03_R1_H1`.

**QMWE-03.R2.H1** (residual): general unitarity R2.H1 pending..

Scope / dependency target: Prove norm preservation under unitary update U; in a single complex coordinate prove I(cx-sy,sx+cy)=I(x,y) when c^2+s^2=1.
Status: R1.H1 checked for a phase rotation only; general unitarity R2.H1 pending.

## QMWE-04 — Energy conservation
Dependencies: 02.

**QMWE-04.R1.H1** (checked reduction): Substitute m*a1=-K*(q1-q2) and m*a2=K*(q1-q2) into the derivative; distributivity cancels the spring contribution.
Exact declaration: `QMWE.QMWE_04_R1_H1`.

**QMWE-04.R2.H1** (residual): chain derivative and conservation R2.H1 pending..

Scope / dependency target: For a closed two-mass spring pair with m*a1=-K*(q1-q2) and m*a2=K*(q1-q2), prove the substituted energy derivative is zero.
Status: R1.H1 checked algebraically; chain derivative and conservation R2.H1 pending.

## QMWE-05 — Momentum conservation
Dependencies: 02.

**QMWE-05.R1.H1** (checked reduction): Distribute m and add equal and opposite forces.
Exact declaration: `QMWE.QMWE_05_R1_H1`.

**QMWE-05.R2.H1** (residual): periodic-chain result pending..

Scope / dependency target: Under the same equal/opposite forces prove m*(a1+a2)=0.
Status: R1.H1 checked; periodic-chain result pending.

## QMWE-06 — Continuum limit
Dependencies: 02,04.

**QMWE-06.R1.H1** (not kernel checked): With K/m=c^2/a^2, show second differences of C^4 functions converge to second derivatives with O(a^2) error; then prove solution convergence on finite times with energy stability.

Status: Known consistency under smoothness; full convergence open in this model.

## QMWE-07 — Oscillatory modes
Dependencies: 02.

**QMWE-07.R1.H1** (not kernel checked): For periodic N-chain with k=2*pi*l/(Na), diagonalize translation and derive eigenvalues of the discrete Laplacian.

Status: Analytic derivation; finite DFT formalization pending.

## QMWE-08 — Wave propagation
Dependencies: 07.

**QMWE-08.R1.H1** (checked reduction): Use c^2+s^2=1 and c2=c^2-s^2 to obtain m*w2=4K*s^2; divide by nonzero m.
Exact declaration: `QMWE.QMWE_08_R1_H1`.

**QMWE-08.R1.H2** (checked reduction): Apply the previous result with real cosine and sine, using the actual library double-angle and Pythagorean identities.
Exact declaration: `QMWE.QMWE_08_R1_H2`.

Scope / dependency target: Assuming m*w^2=2K*(1-cos(ka)), prove w^2=4K/m*sin^2(ka/2).
Status: R1.H1/H2 checked, conditional on eigenmode equation. R2.H1 derive mode equation in Lean.

## QMWE-09 — Interference
Dependencies: 03,07.

**QMWE-09.R1.H1** (checked reduction): Expand (x+u)^2+(y+v)^2 and collect cross terms.
Exact declaration: `QMWE.QMWE_09_R1_H1`.

**QMWE-09.R1.H2** (checked reduction): Opposite coordinates sum to zero.
Exact declaration: `QMWE.QMWE_09_R1_H2`.

**QMWE-09.R2.H1** (residual): actual detector interference remains a physics modeling step..

Scope / dependency target: For complex coordinates show intensity of a sum has the cross term 2*(xu+yv), and vanishes for opposite amplitudes.
Status: R1.H1/H2 checked; actual detector interference remains a physics modeling step.

## QMWE-10 — Superposition
Dependencies: 02,09.

**QMWE-10.R1.H1** (not kernel checked): For any linear homogeneous evolution operator L, Lf=Lg=0 implies L(af+bg)=0.

Status: Known linearity; formal operator-domain theorem pending.

## QMWE-11 — Wave packet
Dependencies: 07,10.

**QMWE-11.R1.H1** (not kernel checked): For spectral amplitude A(k) in L2, construct packet integral A(k)e^(i(kx-wt)) and prove its norm is constant for real w(k).

Status: Known Fourier/Plancherel implication; functional-analysis formalization pending.

## QMWE-12 — Group/phase velocity
Dependencies: 08,11.

**QMWE-12.R1.H1** (not kernel checked): For positive k on a smooth dispersion branch, v_phase=w/k and v_group=dw/dk; prove group velocity transports a narrow envelope to leading order with remainder control.

Status: Known asymptotic result; quantitative wavepacket error pending.

## QMWE-13 — De Broglie relation
Dependencies: 11.

**QMWE-13.R1.H1** (checked reduction): Multiply the desired equality by nonzero wavelength; the result is the assumed relation.
Exact declaration: `QMWE.QMWE_13_R1_H1`.

**QMWE-13.R2.H1** (residual): R2.H1 operator derivation pending..

Scope / dependency target: Given p*lambda=h and lambda!=0 derive p=h/lambda; derive the relation from translation generator P=-i*hbar*d/dx separately.
Status: R1.H1 checked algebraic rearrangement; R2.H1 operator derivation pending.

## QMWE-14 — Energy-frequency relation
Dependencies: 11,13.

**QMWE-14.R1.H1** (not kernel checked): Given unitary time translations exp(-iHt/hbar), show energy eigenmode phase frequency E/hbar (up to energy-origin shift).

Status: Known spectral statement; formal spectral theorem application pending.

## QMWE-15 — Schrodinger emergence
Dependencies: 06,14.

**QMWE-15.R1.H1** (not kernel checked): For H_a=-hbar^2 Delta_a/(2m)+V on a lattice, prove convergence of unitary propagators to continuum Schrodinger evolution under stated potential/initial-data conditions.

Status: Open model-specific theorem; does not derive quantum amplitudes from classical positions.

## QMWE-16 — Continuity equation
Dependencies: 15.

**QMWE-16.R1.H1** (not kernel checked): For smooth solutions with real V, show dt|psi|^2 + div[(hbar/m)Im(conj(psi)grad psi)]=0.

Status: Known analytic derivation; Lean PDE proof pending.

## QMWE-17 — Madelung representation
Dependencies: 16.

**QMWE-17.R1.H1** (not kernel checked): On a nonvanishing smooth wavefunction write psi=sqrt(rho)exp(iS/hbar); derive rho transport and gradient Hamilton-Jacobi equation.

Status: Known locally; phase nodes/topology and Lean analysis pending.

## QMWE-18 — Quantum potential
Dependencies: 17.

**QMWE-18.R1.H1** (not kernel checked): Derive Q=-(hbar^2/2m)Delta sqrt(rho)/sqrt(rho) and quantify its contribution in smooth positive-density regions.

Status: Known conditional identity; no proof of microscopic origin.

## QMWE-19 — Quantized circulation
Dependencies: 17.

**QMWE-19.R1.H1** (not kernel checked): On closed loop not crossing nodes, show integral grad S/m = n*h/m from single-valued phase and winding degree.

Status: Known topology; Lean covering-space proof pending.

## QMWE-20 — Stationary-state compatibility
Dependencies: 13,16.

**QMWE-20.R1.H1** (checked reduction): Use cos^2+sin^2=1; p/m is nonzero for p,m nonzero.
Exact declaration: `QMWE.QMWE_20_R1_H1`.

**QMWE-20.R2.H1** (residual): plane wave is not normalizable on R, use periodic box for physical state..

Scope / dependency target: For a plane-wave phase z, intensity cos^2(z)+sin^2(z)=1 while current (p/m)*I is nonzero for p,m!=0.
Status: R1.H1 checked algebraically; plane wave is not normalizable on R, use periodic box for physical state.

## QMWE-21 — Relativistic dispersion
Dependencies: 14.

**QMWE-21.R1.H1** (checked reduction): At p=0 expand (mc^2)^2=m^2c^4; positivity follows from positive m,c.
Exact declaration: `QMWE.QMWE_21_R1_H1`.

**QMWE-21.R2.H1** (residual): full Lorentz covariance open..

Scope / dependency target: For m,c>0 verify E=mc^2 is positive and satisfies E^2=p^2c^2+m^2c^4 at p=0.
Status: R1.H1 checked counterexample to universal nonzero momentum; full Lorentz covariance open.

## QMWE-22 — Entanglement correlations
Dependencies: 09,10.

**QMWE-22.R1.H1** (not kernel checked): A candidate substrate must reproduce CHSH value 2sqrt(2) while respecting no-signalling; derive correlations and specify assumptions evading the local classical mixture bound.

Status: Open for proposed substrate; Bell-local predetermined model excluded.

## QMWE-23 — Particle statistics
Dependencies: 01,15.

**QMWE-23.R1.H1** (not kernel checked): Construct symmetric and antisymmetric N-particle states and derive exchange rules for bosons/fermions under explicit field-theory assumptions.

Status: Known quantum structure; substrate derivation open.

## QMWE-24 — Empirical equivalence
Dependencies: 15,19,21,22,23.

**QMWE-24.R1.H1** (not kernel checked): Prove equality of operational predictions for all prescribed preparations, channels and measurements, or exhibit a reproducible discrepancy with confidence intervals.

Status: Open; not a proof of physical identity.

