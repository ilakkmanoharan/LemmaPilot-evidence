# Quantum Motion and Wave Emergence: Local Dynamics, Dispersion, and Limits of a Moving-Particle Interpretation

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA
ORCID: https://orcid.org/0009-0008-8073-5416
Research ID: QMWE-00 | Version: 0.1 | 2026-12-28
Status: Research-program preprint draft; restricted supporting proofs checked; independent review pending.

## Abstract
This paper separates the emergence of waves from the stronger assertion that a quantum particle is merely a classical particle in motion. We investigate a periodic nearest-neighbor oscillator chain and real-coordinate complex amplitudes. Analytic derivations recover lattice dispersion, pairwise energy and momentum balance, interference cross terms, and stationary-intensity compatibility. The restricted Lean theorems do not derive the quantum postulates, the Born rule, relativistic field theory, or Bell correlations from classical trajectories. The research program defines those residual obligations. Numerical tests verify the discrete eigenmode and consistency of its long-wavelength dispersion, not physical evidence for a universal substrate.

## 1. Research questions
1. Can a local microscopic Hamiltonian generate dispersive waves?
2. What additional structures distinguish quantum amplitudes from classical trajectories?
3. Can a proposed microscopic system reproduce the complete quantum operational predictions without assuming them?

## 2. Background and prior work
A quantum state is an amplitude vector (or density operator), not a classical list of alternative trajectories. A wave can transport energy and information without transporting each constituent through the same waveform. A plane wave is a mode; a localized wavepacket is a superposition. The classical oscillator chain provides a test of emergent waves, not a model of the full quantum state. Quantum walks are a relevant existing approach to local unitary evolution and continuum limits [1,2]. The de Broglie and Born rules are established physical relations, not derived from the oscillator chain [3]. Related owner research: UQSD (e.g. https://github.com/ilakkmanoharan/lemmalib/pull/55); the present batch focuses on falsifiable distinctions and the exact real-valued oscillator/phase algebra, not a duplicate claim of UQSD.

## 3. Definitions, assumptions and mathematical derivations
For N periodic sites j modulo N, spacing a>0, mass m>0, coupling K>0, positions q_j(t) and velocity v_j=qdot_j, define
E= sum_j [m*v_j^2/2 + K*(q_(j+1)-q_j)^2/2].
Newton's equations are m*qddot_j=K*(q_(j+1)-2*q_j+q_(j-1)). Differentiating E and shifting indices cancels all terms; summing forces gives zero total momentum derivative. For two isolated masses with a single spring, the checked substituted derivative is exactly zero. The general chain and derivative steps are analytical, not kernel-checked here.
With q_j=Re(C*exp(i*(k*j*a-w*t))), substituting gives m*w^2=2K*(1-cos(ka)); cos(2z)=1-2*sin(z)^2 yields w^2=(4K/m)*sin^2(ka/2). The formal theorem assumes the first eigenmode identity, then proves the trigonometric conversion. If K/m=c^2/a^2, w^2 tends to c^2 k^2 as a tends to 0 at fixed k. Taylor expansion on C^4 functions gives second-difference consistency; full time-evolution convergence requires a stability estimate and norm.
For quantum coordinates (x,y) representing x+i*y, I(x,y)=x^2+y^2. A phase rotation with c^2+s^2=1 preserves I; a sum of amplitudes has the interference cross term, which is absent from adding intensities. Destructive interference follows by opposite amplitudes. A plane-wave phase can have unit stationary intensity and nonzero current p/m in this model. Conversely, a massive rest state obeys relativistic dispersion E^2=p^2c^2+m^2c^4 at p=0. The plane-wave calculation alone is not an L2 eigenstate on the whole real line. A periodic box supplies normalizable spatial modes.
A candidate universal dynamics must separately recover complex amplitudes, probabilities, spin/statistics, entanglement and operational locality constraints.

## 4. Numbered reductions and hypotheses
This is the 24-objective dependency map for the present program. It is not an exhaustive statement of every possible mathematical obligation; additional dependencies must be registered as the microscopic model becomes precise. Each R.H identifier points to a separate checked theorem or unresolved obligation. Mathematical results that are known from the literature but not formalized here are explicitly labeled.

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


## 5. Checked supporting theorems and human-readable proofs
**QMWE-03.R1.H1** — Expand both squares; mixed terms cancel and the result factors as (c^2+s^2)I. Exact Lean declaration: `QMWE.QMWE_03_R1_H1`.

**QMWE-04.R1.H1** — Substitute m*a1=-K*(q1-q2) and m*a2=K*(q1-q2) into the derivative; distributivity cancels the spring contribution. Exact Lean declaration: `QMWE.QMWE_04_R1_H1`.

**QMWE-05.R1.H1** — Distribute m and add equal and opposite forces. Exact Lean declaration: `QMWE.QMWE_05_R1_H1`.

**QMWE-08.R1.H1** — Use c^2+s^2=1 and c2=c^2-s^2 to obtain m*w2=4K*s^2; divide by nonzero m. Exact Lean declaration: `QMWE.QMWE_08_R1_H1`.

**QMWE-08.R1.H2** — Apply the previous result with real cosine and sine, using the actual library double-angle and Pythagorean identities. Exact Lean declaration: `QMWE.QMWE_08_R1_H2`.

**QMWE-09.R1.H1** — Expand (x+u)^2+(y+v)^2 and collect cross terms. Exact Lean declaration: `QMWE.QMWE_09_R1_H1`.

**QMWE-09.R1.H2** — Opposite coordinates sum to zero. Exact Lean declaration: `QMWE.QMWE_09_R1_H2`.

**QMWE-13.R1.H1** — Multiply the desired equality by nonzero wavelength; the result is the assumed relation. Exact Lean declaration: `QMWE.QMWE_13_R1_H1`.

**QMWE-20.R1.H1** — Use cos^2+sin^2=1; p/m is nonzero for p,m nonzero. Exact Lean declaration: `QMWE.QMWE_20_R1_H1`.

**QMWE-21.R1.H1** — At p=0 expand (mc^2)^2=m^2c^4; positivity follows from positive m,c. Exact Lean declaration: `QMWE.QMWE_21_R1_H1`.

## 6. Counterexamples, limitations and falsification
Nonzero classical velocity is not a definition of quantumness. Stationary energy eigenstates have time-independent measurement distributions, and a nonzero rest mass does not require nonzero momentum. Classical linear oscillators generate waves but do not thereby reproduce Bell-violating correlations or the quantum measurement law. Input-basis probabilities cannot reconstruct phase. These are obstacles to the literal moving-particle assertion, not disproof of every possible microscopic quantum substrate.

## 7. Reproducibility and experimental results
Periodic oscillator chain, N=8,16,32,64,128,256, a=2*pi/N, k=c=m=1, K=1/a^2. The computed mode satisfies the discrete eigenrelation within numerical tolerance and frequency approaches 1. The script contains explicit assertions. No laboratory measurements were performed.

N=8: omega=0.974495358; error=0.0255; residual=3.33e-16
N=16: omega=0.993586851; error=0.00641; residual=5.11e-15
N=32: omega=0.998394393; error=0.00161; residual=2.1e-14
N=64: omega=0.999598453; error=0.000402; residual=9.31e-14
N=128: omega=0.999899604; error=0.0001; residual=3.61e-13
N=256: omega=0.999974900; error=2.51e-05; residual=1.48e-12

Reproduce Lean from the pinned toolchain and Mathlib checkout, using the commands below. The source contains 10 named theorems with explicit #print axioms calls. All compiled with exit code 0 on the local toolchain and all audited declarations depend only on the standard axioms propext, Classical.choice and Quot.sound. No sorry, admit, unjustified axiom or synthetic proof. The formal results are supporting statements with exact assumptions; the remaining continuum and physical claims are not formally established. The logs preserve the initial pass and, where relevant, the intermediate import error; only lean-final.log is the successful final audit. Remote CI has not yet been observed.
Run: git clone --branch v4.33.1 https://github.com/leanprover-community/mathlib4.git
In that checkout verify commit 0df444a360eaa60ab8c11dca51a86af692955474; install Lean 4.33.1 via elan; run lake exe cache get. Then run lake env lean /absolute/path/to/QMWE-00/lean/QMWE.lean (retain stdout/stderr and exit). Use Python 3 to execute experiments/run.py and tests/test_experiment.py. Verify SHA256SUMS from the research directory. See evidence/proof_matrix.json for per-atom exact declarations and LEAN_AUDIT.md for scope.

## 8. Remaining hypotheses and next decisive objective
QMWE-15: derive a controlled lattice-to-Schrodinger continuum limit with a specified Hilbert-space embedding, domain and propagator convergence. QMWE-22: define the substrate mechanism and test the Bell constraints before claiming classical trajectory equivalence.
See OPEN_PROBLEMS.md for the full list of outstanding obligations. The exact scope and generalizations are not established by elementary algebra. No claim of a completed quantum-gravity theory or proof of simulation is made.

## 9. Authorship, disclosure and release metadata
Research concept and requested questions: Ilakkuvaselvi Manoharan. AI assistance: ChatGPT developed the reduction catalog, supporting derivations, Lean sources, synthetic regression, and manuscript draft under the author's direction. Independent scientific and author review of this new exact version is not represented as completed. Research manuscript intended for CC BY 4.0 subject to venue rules; source licenses of imported dependencies are unchanged. No new DOI or peer-reviewed acceptance claimed.

## References
[1] Arrighi, Facchini and Forets, Discrete Lorentz covariance for quantum walks and quantum cellular automata, New J. Phys. 16 (2014) 093007. https://doi.org/10.1088/1367-2630/16/9/093007

[2] Di Molfetta and Debbasch, Quantum walks in curved spacetime, arXiv:1505.07023. https://arxiv.org/abs/1505.07023

[3] OpenStax, University Physics, Vol. 3, section 7.2 (uncertainty) and chapter 7 summary. https://openstax.org/books/university-physics-volume-3/pages/7-2-the-heisenberg-uncertainty-principle

[4] OpenStax, University Physics, Vol. 1, section 16.1 (traveling waves). https://openstax.org/books/university-physics-volume-1/pages/16-1-traveling-waves
