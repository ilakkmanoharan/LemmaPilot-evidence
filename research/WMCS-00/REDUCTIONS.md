# Dependency and hypothesis register

## WMCS-01 — Wave representation
Dependencies: primitive definitions.

**WMCS-01.R1.H1** (not kernel checked): Define traveling wave f(x,t)=Re(A exp(i(kx-wt))) for linear homogeneous systems; classify state, medium, dispersion, amplitude and conserved quantities.

Status: Known restricted representation; not all solutions are traveling waves.

## WMCS-02 — Water waves
Dependencies: 01.

**WMCS-02.R1.H1** (not kernel checked): Linearize free-surface inviscid flow in depth d, derive w^2=g*k*tanh(k*d) (neglect surface tension).

Status: Known conditional result; continuum proof pending.

## WMCS-03 — Sound waves
Dependencies: 01.

**WMCS-03.R1.H1** (not kernel checked): Linearize mass and momentum equations about homogeneous rest, derive p_tt=c_s^2 Delta p.

Status: Known conditional result; formal PDE pending.

## WMCS-04 — Electromagnetic waves
Dependencies: 01.

**WMCS-04.R1.H1** (not kernel checked): Use vacuum Maxwell curl equations and div E=0 to derive E_tt=c^2 Delta E; retain vector polarization and vacuum propagation.

Status: Known conditional result; formal PDE pending.

## WMCS-05 — Matter waves
Dependencies: 01.

**WMCS-05.R1.H1** (not kernel checked): For free Schrodinger plane waves obtain w=hbar*k^2/(2m) in nonrelativistic model; prove normalized packet evolution separately.

Status: Known model; not identical to sound or light.

## WMCS-06 — Gravitational waves
Dependencies: 01.

**WMCS-06.R1.H1** (not kernel checked): Linearize vacuum Einstein equations in transverse-traceless gauge and derive two tensor wave polarizations with speed c.

Status: Known conditional result; formal geometry pending.

## WMCS-07 — Shared wave equation
Dependencies: 02,03,04,05,06.

**WMCS-07.R1.H1** (checked reduction): Rearrange mode identity to (w^2-c^2*k^2)*u=0; cancel nonzero u.
Exact declaration: `WMCS.WMCS_07_R1_H1`.

**WMCS-07.R2.H1** (residual): does not encompass all dispersion laws..

Scope / dependency target: If nonzero scalar mode u satisfies -w^2*u=c^2*(-k^2*u), show w^2=c^2*k^2.
Status: R1.H1 checked scalar algebra; does not encompass all dispersion laws.

## WMCS-08 — Dispersion discrimination
Dependencies: 07.

**WMCS-08.R1.H1** (not kernel checked): For positive k compare w=c*k, w=hbar*k^2/(2m), and w^2=g*k*tanh(k*d); show no single nondispersive constant c fits all k in a free-particle spectrum.

Status: Analytic counterexample; detailed formal derivative and limits pending.

## WMCS-09 — Detector interaction
Dependencies: 01.

**WMCS-09.R1.H1** (not kernel checked): Construct unitary premeasurement map |i>|D0> -> |i>|Di> for orthogonal states; specify instrument and environment trace.

Status: Known model; detector-specific Hamiltonian pending.

## WMCS-10 — Discrete records
Dependencies: 09.

**WMCS-10.R1.H1** (not kernel checked): For orthogonal macroscopic record sectors define outcome random variable i and prove normalization of its probability law; distinguish recorder from system.

Status: Known finite-dimensional reduction; general instrument formalization pending.

## WMCS-11 — Born rule
Dependencies: 10.

**WMCS-11.R1.H1** (checked reduction): Each square is nonnegative and the two sums add to 1; subtract the other nonnegative sum to get upper bounds.
Exact declaration: `WMCS.WMCS_11_R1_H1`.

**WMCS-11.R2.H1** (residual): R2.H1 derive Born law from proposed microscopic dynamics rather than assume..

Scope / dependency target: For a,b,x,y real with a^2+b^2+x^2+y^2=1 prove both squared-amplitude weights in [0,1].
Status: R1.H1 checked; R2.H1 derive Born law from proposed microscopic dynamics rather than assume.

## WMCS-12 — State update
Dependencies: 09,11.

**WMCS-12.R1.H1** (not kernel checked): For orthogonal projector P_i and p_i>0, define psi_i=P_i psi/sqrt(p_i) and prove norm one.

Status: Known projection postulate; full complex norm proof pending.

## WMCS-13 — Repeatability
Dependencies: 12.

**WMCS-13.R1.H1** (checked reduction): Apply P0 twice; the discarded coordinate is already zero.
Exact declaration: `WMCS.WMCS_13_R1_H1`.

**WMCS-13.R1.H2** (checked reduction): Apply P1 twice; the discarded coordinate is already zero.
Exact declaration: `WMCS.WMCS_13_R1_H2`.

**WMCS-13.R2.H1** (residual): normalized physical probability-one repeatability pending..

Scope / dependency target: Coordinate projectors P0(a,b)=(a,0), P1(a,b)=(0,b) satisfy P_i(P_i s)=P_i s.
Status: R1.H1/H2 checked; normalized physical probability-one repeatability pending.

## WMCS-14 — Continued evolution
Dependencies: 13.

**WMCS-14.R1.H1** (checked reduction): The second coordinate differs from zero and intensity is normalized.
Exact declaration: `WMCS.WMCS_14_R1_H1`.

**WMCS-14.R2.H1** (residual): physical particle momentum case needs an actual instrument..

Scope / dependency target: For normalized rotation pair (c,s) with s!=0, prove (c,s)!=(1,0) and its intensity is 1.
Status: R1.H1 checked counterexample to permanent freezing; physical particle momentum case needs an actual instrument.

## WMCS-15 — Momentum transfer
Dependencies: 09,14.

**WMCS-15.R1.H1** (not kernel checked): For closed particle+detector with [H_total,P_total]=0 show total momentum expectation conserved, while subsystem momentum can change.

Status: Known conditional dynamics; formal operator-domain proof pending.

## WMCS-16 — Observer-independent dynamics
Dependencies: 09,15.

**WMCS-16.R1.H1** (not kernel checked): Construct unitary premeasurement plus environmental decoherence without observer input; prove reduced state under trace and characterize records.

Status: Known modeling framework; interpretation underdetermined.

## WMCS-17 — Coin toss
Dependencies: 10.

**WMCS-17.R1.H1** (not kernel checked): Given classical initial phase space and deterministic flow plus threshold, define outcome; integrate initial law to get head/tail distribution.

Status: Known classical model; numerical calibration pending.

## WMCS-18 — Coherence vs mixture
Dependencies: 11,17.

**WMCS-18.R1.H1** (checked reduction): Expand the square and subtract individual intensities.
Exact declaration: `WMCS.WMCS_18_R1_H1`.

**WMCS-18.R1.H2** (checked reduction): Compute the two signs and sums directly.
Exact declaration: `WMCS.WMCS_18_R1_H2`.

**WMCS-18.R2.H1** (residual): normalized Hadamard model pending..

Scope / dependency target: Coherent real amplitudes have cross term (a+b)^2-(a^2+b^2)=2ab; opposite phase changes interference despite unchanged squared amplitudes.
Status: R1.H1/H2 checked (unnormalized illustration); normalized Hadamard model pending.

## WMCS-19 — Bell correlations
Dependencies: 18.

**WMCS-19.R1.H1** (checked reduction): Exhaust the sixteen binary sign assignments; equivalently, one of b0+b1 or b0-b1 is zero and the other is +/-2.
Exact declaration: `WMCS.WMCS_19_R1_H1`.

**WMCS-19.R1.H2** (checked reduction): The preceding identity is incompatible with squared score 8.
Exact declaration: `WMCS.WMCS_19_R1_H2`.

**WMCS-19.R2.H1** (checked reduction): Multiply each score bound by its nonnegative weight, sum over S, and use total weight 1.
Exact declaration: `WMCS.WMCS_19_R2_H1`.

Scope / dependency target: For deterministic +/-1 local outcomes CHSH score squared=4 and !=8; finite shared convex mixture of scores in [-2,2] retains bound.
Status: R1.H1/H2 and R2.H1 checked. Full experimental and quantum CHSH derivation pending.

## WMCS-20 — Lazy evaluation
Dependencies: 10,16.

**WMCS-20.R1.H1** (not kernel checked): Define deterministic seeded replay evaluator and eager evaluator using identical transition/kernel and event order; prove observational equivalence by induction on trace length.

Status: Open for specified implementation; computational modeling not cosmology.

## WMCS-21 — Measurement-as-render
Dependencies: 11,20.

**WMCS-21.R1.H1** (not kernel checked): Provide a causal state-update algorithm reproducing all sequential quantum instrument probabilities, including interference and joint entangled measurements.

Status: Open for proposed mechanism; ordinary quantum simulation already models such records.

## WMCS-22 — Observational equivalence
Dependencies: 20,21.

**WMCS-22.R1.H1** (checked reduction): Apply equality of summands to the finite sum via congruence.
Exact declaration: `WMCS.WMCS_22_R1_H1`.

**WMCS-22.R2.H1** (residual): R2.H1 extend to adaptive protocols and measurable observations..

Scope / dependency target: For finite outcomes S and identical p(x)=q(x) on S, prove all expected real statistics are equal.
Status: R1.H1 checked; R2.H1 extend to adaptive protocols and measurable observations.

## WMCS-23 — Physical substrate
Dependencies: 06,19,21.

**WMCS-23.R1.H1** (not kernel checked): Specify microscopic state, local rules, conservation, Lorentz behavior and predicted departures from established equations; prove that its continuum limit matches tested physics.

Status: Open; simulation interpretation alone is not evidence.

## WMCS-24 — Simulation discrimination
Dependencies: 22,23.

**WMCS-24.R1.H1** (not kernel checked): Choose alternative hypothesis with explicit observable distribution q!=p independent of tuning; derive statistical power and preregister a physical experiment.

Status: Open; identical laws are indistinguishable in specified observation space.

