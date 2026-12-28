# Wave Measurement and Computational Spacetime: Operational Equivalence, Interference, and Simulation Discrimination

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA
ORCID: https://orcid.org/0009-0008-8073-5416
Research ID: WMCS-00 | Version: 0.1 | 2026-12-28
Status: Research-program preprint draft; restricted supporting proofs checked; independent review pending.

## Abstract
The proposed measurement-as-render analogy is assessed in the language of wave equations, quantum measurement instruments, discrete records, and observational laws. We show why water, sound, electromagnetic, matter, and gravitational waves share selected mathematical structures without representing identical particles or identical dispersion. Finite-dimensional reductions establish normalization of Born weights, idempotent projectors, post-record state evolution, interference cross terms, a deterministic local CHSH identity and finite convex-mixture bound, and equality of expected observations under identical finite distributions. These results do not prove a computational universe. They identify what an operational model would have to predict differently from conventional quantum theory to be testable.

## 1. Research questions
1. Which wave properties are common and which are system-specific?
2. Can measurement be represented as a record without assuming that measured particles stop?
3. Can an on-demand computational model be observationally distinguished from standard quantum theory?

## 2. Background and prior work
Classical mechanical waves are perturbations of matter; electromagnetic waves propagate in vacuum; matter waves are complex probability amplitudes; weak gravitational waves are tensor perturbations of spacetime. Common oscillations do not establish common ontology. Quantum projective measurement uses projections and outcome probabilities, with normalized postmeasurement state conditioned on result [1]. The proposed coin analogy describes uncertainty about a classical outcome but does not represent coherent quantum phases. Bell-type experiments constrain local hidden-variable explanations, and a generic simulator hypothesis must specify its assumptions and predicted deviations. Related owner work includes UQSD-11 record interactions (https://github.com/ilakkmanoharan/lemmalib/pull/67) and CSBAD; this batch distinguishes observation-law equivalence and local classical bounds.

## 3. Definitions, assumptions and mathematical derivations
A scalar plane-wave ansatz u=Re(A exp(i(kx-wt))) for u_tt=c^2*u_xx satisfies w^2=c^2*k^2 for nonzero mode. This is a conditional scalar identity, not a universal dispersion law. Gravity water waves (ignoring capillarity) obey w^2=g*k*tanh(k*d) at depth d. Acoustic and vacuum electromagnetic modes are nondispersive in ideal homogeneous media, while a free nonrelativistic quantum matter wave has w=hbar*k^2/(2m). Linearized vacuum gravity has a tensor wave equation and two polarizations. These are separate approximations.
For psi=(alpha,beta), with complex amplitudes alpha=a+i*b, beta=x+i*y, assume I(alpha)+I(beta)=1. Born probabilities are I(alpha),I(beta). Their normalization and bounds are mathematically checked; the Born law is assumed, not derived. A two-coordinate real abstraction of projectors P0(a,b)=(a,0), P1(a,b)=(0,b) is idempotent. More generally a nonzero-probability projective measurement changes state to P_i psi/||P_i psi||. Immediate repetition with the same ideal projective instrument and no intervening evolution reproduces the outcome; evolution afterwards can change it. A rotation sends basis state (1,0) to (c,s), c^2+s^2=1; s!=0 proves the post-record state can change. A position measurement is not a zero-momentum measurement, and a destructive detector can absorb the excitation.
Classical coin outcomes can be represented by a probability law over deterministic initial conditions; probabilities alone do not encode relative quantum phase. For normalized |+>=(|0>+|1>)/sqrt(2), |->=(|0>-|1>)/sqrt(2), both input-basis laws are (1/2,1/2); Hadamard maps them to |0> and |1>. The incoherent 50:50 mixture remains uniform. Real interference cross terms express the difference.
For deterministic local binary assignments a0,a1,b0,b1 in {-1,+1}, CHSH=a0(b0+b1)+a1(b0-b1)=+/-2: either b0=b1 or b0=-b1. A shared nonnegative normalized convex mixture (independent of setting choice) retains the interval [-2,2]. Ideal quantum entanglement can produce 2sqrt(2), so a Bell-local model with setting-independent hidden distribution cannot reproduce it. This does not rule out nonlocal/contextual computational models.
Let S be a finite observation set, p,q probability weights, and f any real statistic. If p(x)=q(x) for all x in S, every expected statistic Sum_S p(x)f(x) equals Sum_S q(x)f(x). A simulated system with the same observations as a nonsimulated system cannot prove simulation from those observations. A lazy rendering algorithm must specify state, update order, quantum instrument and noise, predict a different law on a predeclared observable, then be tested.

## 4. Numbered reductions and hypotheses
This is the 24-objective dependency map for the present program. It is not an exhaustive statement of every possible mathematical obligation; additional dependencies must be registered as the microscopic model becomes precise. Each R.H identifier points to a separate checked theorem or unresolved obligation. Mathematical results that are known from the literature but not formalized here are explicitly labeled.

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


## 5. Checked supporting theorems and human-readable proofs
**WMCS-07.R1.H1** — Rearrange mode identity to (w^2-c^2*k^2)*u=0; cancel nonzero u. Exact Lean declaration: `WMCS.WMCS_07_R1_H1`.

**WMCS-11.R1.H1** — Each square is nonnegative and the two sums add to 1; subtract the other nonnegative sum to get upper bounds. Exact Lean declaration: `WMCS.WMCS_11_R1_H1`.

**WMCS-13.R1.H1** — Apply P0 twice; the discarded coordinate is already zero. Exact Lean declaration: `WMCS.WMCS_13_R1_H1`.

**WMCS-13.R1.H2** — Apply P1 twice; the discarded coordinate is already zero. Exact Lean declaration: `WMCS.WMCS_13_R1_H2`.

**WMCS-14.R1.H1** — The second coordinate differs from zero and intensity is normalized. Exact Lean declaration: `WMCS.WMCS_14_R1_H1`.

**WMCS-18.R1.H1** — Expand the square and subtract individual intensities. Exact Lean declaration: `WMCS.WMCS_18_R1_H1`.

**WMCS-18.R1.H2** — Compute the two signs and sums directly. Exact Lean declaration: `WMCS.WMCS_18_R1_H2`.

**WMCS-19.R1.H1** — Exhaust the sixteen binary sign assignments; equivalently, one of b0+b1 or b0-b1 is zero and the other is +/-2. Exact Lean declaration: `WMCS.WMCS_19_R1_H1`.

**WMCS-19.R1.H2** — The preceding identity is incompatible with squared score 8. Exact Lean declaration: `WMCS.WMCS_19_R1_H2`.

**WMCS-19.R2.H1** — Multiply each score bound by its nonnegative weight, sum over S, and use total weight 1. Exact Lean declaration: `WMCS.WMCS_19_R2_H1`.

**WMCS-22.R1.H1** — Apply equality of summands to the finite sum via congruence. Exact Lean declaration: `WMCS.WMCS_22_R1_H1`.

## 6. Counterexamples, limitations and falsification
The coin's unknown future result is not equivalent to a quantum superposition: phase-sensitive interference discriminates equal basis probabilities. Projective measurement does not imply cessation of system evolution. Longitudinal sound, transverse electromagnetic waves, quantum dispersion and tensor gravitational waves have different state spaces and equations. A generic simulator can reproduce a specified finite observable law, but the equality theorem establishes underdetermination rather than evidence for a simulation.

## 7. Reproducibility and experimental results
Exact 16-case deterministic local CHSH enumeration gives only +/-2. Ideal two-level Hadamard calculations give opposite deterministic output distributions for plus/minus inputs, while an incoherent mixture remains 50:50. This is a synthetic reference model; no actual detector or cosmological data were collected.

Input plus, minus: probability (0.5,0.5) each. Hadamard output plus=(1,0), minus=(0,1), mixture=(0.5,0.5). All 16 deterministic CHSH assignments gave magnitude 2. Quantum ideal reference: 2.828427.

Reproduce Lean from the pinned toolchain and Mathlib checkout, using the commands below. The source contains 11 named theorems with explicit #print axioms calls. All compiled with exit code 0 on the local toolchain and all audited declarations depend only on the standard axioms propext, Classical.choice and Quot.sound. No sorry, admit, unjustified axiom or synthetic proof. The formal results are supporting statements with exact assumptions; the remaining continuum and physical claims are not formally established. The logs preserve the initial pass and, where relevant, the intermediate import error; only lean-final.log is the successful final audit. Remote CI has not yet been observed.
Run: git clone --branch v4.33.1 https://github.com/leanprover-community/mathlib4.git
In that checkout verify commit 0df444a360eaa60ab8c11dca51a86af692955474; install Lean 4.33.1 via elan; run lake exe cache get. Then run lake env lean /absolute/path/to/WMCS-00/lean/WMCS.lean (retain stdout/stderr and exit). Use Python 3 to execute experiments/run.py and tests/test_experiment.py. Verify SHA256SUMS from the research directory. See evidence/proof_matrix.json for per-atom exact declarations and LEAN_AUDIT.md for scope.

## 8. Remaining hypotheses and next decisive objective
WMCS-20/21: define competing eager/lazy evaluator models with the same causal instrument interface, then prove trace-distribution equivalence or identify a concrete deviation. WMCS-24: preregister a discrimination experiment only after a nonzero predicted difference is specified.
See OPEN_PROBLEMS.md for the full list of outstanding obligations. The exact scope and generalizations are not established by elementary algebra. No claim of a completed quantum-gravity theory or proof of simulation is made.

## 9. Authorship, disclosure and release metadata
Research concept and requested questions: Ilakkuvaselvi Manoharan. AI assistance: ChatGPT developed the reduction catalog, supporting derivations, Lean sources, synthetic regression, and manuscript draft under the author's direction. Independent scientific and author review of this new exact version is not represented as completed. Research manuscript intended for CC BY 4.0 subject to venue rules; source licenses of imported dependencies are unchanged. No new DOI or peer-reviewed acceptance claimed.

## References
[1] IBM Quantum Learning, Inner products and projections (projective measurement). https://quantum.cloud.ibm.com/learning/en/courses/basics-of-quantum-information/quantum-circuits/inner-products-and-projections

[2] OpenStax, University Physics, Vol. 1, section 16.1 (traveling waves). https://openstax.org/books/university-physics-volume-1/pages/16-1-traveling-waves

[3] J. S. Bell, On the Einstein Podolsky Rosen paradox, Physics 1 (1964), 195-200. https://doi.org/10.1103/PhysicsPhysiqueFizika.1.195

[4] Clauser, Horne, Shimony and Holt, Proposed experiment to test local hidden-variable theories, Phys. Rev. Lett. 23 (1969), 880. https://doi.org/10.1103/PhysRevLett.23.880

[5] Nielsen and Chuang, Quantum Computation and Quantum Information (Cambridge University Press, 2010).
