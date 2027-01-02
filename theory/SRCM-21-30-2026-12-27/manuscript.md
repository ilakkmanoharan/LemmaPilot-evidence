# Single-Reality Commit Model III: Calibrated Tests, Covariant Record Dynamics and Conditional Model Exclusion

Research ID SRCM-21-30-2026-12-27.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

Research preprint, CC BY 4.0 intended where eligible. Original motivation and research questions supplied by the author; ChatGPT assisted extensively with mathematical development, formal proof programming, experiments (synthetic computations), reference finding and manuscript preparation. No independent human review or physical experiment is asserted. The named author must review and approve before personal attestations. This is not peer reviewed.

## Abstract

We develop ten modules separating the author's record-centered single-reality hypothesis from empirically equivalent quantum models. The strongest results are bounded nuisance identification, invariance of commuting finite schedules, conditional rational Born weighting, finite conservation constraints, coherent nested reversal and conditional statistical model exclusion. Thirty-three supporting declarations compile in Lean 4.19.0; 17,625 exact synthetic checks cover finite examples. Full quantum field dynamics, continuum measure/geometry/analysis, independently calibrated noise, and actual observations are unresolved. No proof of multiverse nonexistence is obtained.

## Research program and dependency graph

21A interval -> 21B identifiability -> 21C calibration -> 28/29/30; 22A covariance -> 22B schedule -> 22C marginal -> 23 marked process; 24A rational weights -> 24B continuous weights -> H24; 25A energy identity -> 25B counterexample -> 25C local stress; 26A gluing -> 26B cover/context -> 27A reversal -> 27B CHSH -> 29A test -> 29B separation -> 30A/B. Every H hypothesis is open. Prior SRCM-I/II are retained as separate revisions. Model rules are stated as assumptions. The formalized finite or abstract mathematical support is mapped explicitly; proof prose is not automatically Lean-verified.

## SRCM-21 — Calibrated environmental noise and collapse identifiability

**Question 21.** Can an additional commit mechanism be identified independently of ordinary noise?

**Definitions and hypotheses.** Run matched randomized control and record arms with identical pulse sequence, physical duration, readout and independently bounded environmental coupling differences. Let interference visibilities be $V_C,V_R$ in $(0,1]$; after controlling preparation and measurement biases let $D= -\log(V_R/V_C)$ be dimensionless differential log-loss. Assume *only as a proposed model* $D=N+\lambda A$, with $A>0$ a preregistered dimensionless exposure (e.g. integrated calibrated distinguishability), $\lambda\ge0$, and nuisance $N\in[n_-,n_+]$. If $V_R>V_C$, $D$ may be negative; do not clip it. For independent trials with Bernoulli outcomes and fixed phase, $V=2p_+-1$ on the positive visibility branch. If phase drifts, estimate both quadratures rather than interpret a single fringe point as visibility.

**21A (identified interval).** If $D\in[d_-,d_+]$ on a simultaneous confidence event, then
$$\max(0,(d_--n_+)/A)\le\lambda\le(d_+-n_-)/A.$$
Proof: subtract nuisance bounds from the observed bounds and divide by positive exposure. If upper endpoint is negative or below lower endpoint the specified model is infeasible. Positive lower endpoint excludes zero for this nuisance model; it does not establish collapse. If $A\in[A_-,A_+]$ with $A_->0$, divide nonnegative lower loss by $A_+$, upper loss by $A_-$.

**21B (non-identifiability).** If $D>0$ with unrestricted nuisance, $(N,\lambda)=(D,0)$ and $(0,D/A)$ predict the same differential visibility. More generally shifting $N$ by $tA$ and $\lambda$ by $-t$ leaves it invariant when permitted. Thus a reduced dephasing channel alone cannot separate collapse from unobserved environment. Fit multiple exposures with an independent nuisance design; no inference from repetitions alone.

**21C (experiment design).** Calibrate matched noise using sham record operations, randomized order, phase reference, temperature and leakage measurements. For $k$ independent Bernoulli arms each $n$ trials, Hoeffding plus union bound gives simultaneous radii $\epsilon=\sqrt{\log(2k/\alpha)/(2n)}$. Map confidence intervals through positive visibility and log; if lower visibility crosses zero, report unbounded log uncertainty. This is conditional on independence and validated error model. Example: $D=0.12$, nuisance $[-0.02,0.03]$, uncertainty $0.01$, $A=1$ implies $\lambda\in[0.08,0.15]$; synthetic, not measured. Pre-register exposure, nuisance envelope, alpha, sample stopping, and treatment of discarded runs.

**H21.** Find a physical exposure and independent nuisance bound that excludes $\lambda=0$ reproducibly. Counterexample: an ordinary controlled phase flip channel predicts exactly the same $V_R/V_C$ as proposed damping. Identification of extra loss is not identification of an ontology. Dependencies: SRCM-13/19, then 28/29/30.

**Lean evidence.** `nuisance_identified_interval`, `extra_loss_positive`, `uncalibrated_nonidentifiable`. Integer common-denominator exact interval arithmetic and distinct decompositions; real log/likelihood and calibration not compiled. Synthetic checks: 3,267.

## SRCM-22 — Covariant record instruments and foliation independence

**Question 22.** Can records be assigned to spacetime regions without choosing a privileged global clock?

**Definition.** On a globally hyperbolic spacetime, index instruments $\mathcal I_{R,o}$ by bounded regions $R$ and outcome $o$. They are completely positive trace-nonincreasing maps in a finite type-I approximation, whose sum is trace preserving. In AQFT use normal operations on the relevant algebra/state space rather than assume a global trace. For a covariance action $g$, impose $\alpha_g\mathcal I_{R,o}=\mathcal I_{gR,go}\alpha_g$; for spacelike separated regions impose commutation of the *selective* operations, not merely of averaged maps.

**22A (equivariance).** If two maps are equivariant, their composition is equivariant by applying the intertwining identity twice. **22B (finite causal order).** Given a finite poset of measurement regions, evaluate a linear extension as a composition of labeled selective maps. Any two linear extensions differ by a sequence of adjacent incomparable swaps: move the first element of the desired order left across earlier elements (none can be its predecessors), remove this element, and induct. Under pairwise commutation of maps for these swaps, replacement in an arbitrary prefix/suffix preserves the full composed operation. Therefore joint outcome weights (trace in the finite model) do not depend on linear extension. Postselection agrees wherever total weight is nonzero; zero-weight events have no normalized conditional state.

**22C (no signaling prerequisite).** For local Kraus operators $K_i\otimes I$ with $\sum_i K_i^\dagger K_i=I$, the marginal expectation of $I\otimes B$ after nonselective operation is unchanged by cyclicity of trace. Selective outcomes can steer conditioned remote states; the result only constrains unconditioned statistics. A counterexample to using arbitrary operations is shared-bit reset vs NOT, which fail to commute.

**H22.** Construct actual record-sensitive localized instruments satisfying covariance, causal factorization, composition, normalization and existence of a continuum limit. This finite theorem is conditional; it neither constructs AQFT instruments nor proves that relativistic collapse is feasible in general. Fewster–Verch provides precedent for local measurements without postulating ontic collapse; Tumulka provides a distinct restricted relativistic collapse approach. Dependencies: SRCM-15, 22A to 22B to H22 to 23.

**Lean evidence.** `equivariant_composition`, `run_append`, `adjacent_commute`, `schedule_independent`. General abstract maps, list composition, swap path induction. The finite-poset connectivity argument is analytical; continuum AQFT and Lorentz covariance are not kernel-checked. Synthetic checks: 48.

## SRCM-23 — Lorentz-invariant stochastic commit-event reduction

**Question 23.** What minimal invariant event law can serve as a candidate trigger without introducing a preferred frame?

**Definition.** On Minkowski spacetime in units $c=1$, let $\mu(R)=\int_R d^4x$ for bounded measurable regions. A homogeneous Poisson random measure of scalar intensity $\kappa\ge0$ (inverse four-volume) assigns count $N(R)$ with $\Pr(N(R)=k)=e^{-\kappa\mu(R)}(\kappa\mu(R))^k/k!$, independent across disjoint regions. This is a *trigger process*, not a dynamical state-collapse law.

**23A (invariant finite-dimensional law).** A proper Lorentz map has determinant $+1$ (absolute determinant one also for improper maps). Translation and such linear changes preserve volume. For any finite list of regions, partition their union into the disjoint atoms of the membership pattern. The joint counts are sums of independent Poisson counts for these atoms; their laws depend only on atom volumes, which are invariant. This proves covariance in law, not invariance of each random realization. For disjoint $R,S$, the no-event probability multiplies: $e^{-\kappa(\mu(R)+\mu(S))}=e^{-\kappa\mu(R)}e^{-\kappa\mu(S)}$. Locally finite intensity is required; do not sample uniformly on all infinite Minkowski space.

**23B (marking).** A marked process would need outcome probabilities $p(o|R,\rho,\text{past})$ normalized for each event and covariance of that kernel. Merely choosing an outcome with a scalar probability does not imply causal consistency or Born-rule compliance. Even independent trigger times can give noncommuting update maps. Combine 22B with a consistent joint state/outcome law and prove its existence as a projective family before claiming a stochastic measurement theory. On curved spacetime use invariant metric volume, and demand naturality between admissible embeddings; this is not a claim of global Lorentz symmetry there.

**23C (counterexample).** A trigger intensity defined by coordinate time in an arbitrary inertial frame is generally not invariant. A scalar Poisson process without marks leaves all quantum predictions unchanged. Tumulka's flash model is a prior concrete relativistic proposal under restricted dynamics, not equivalent to this candidate.

**H23.** Establish covariant instrument-valued marked point processes on interacting fields, normalized consistent predictions, local no-signaling and energy budget. Construct the actual distribution; this paper supplies a finite-measure symmetry reduction only. Dependencies: 22, 24, 25.

**Lean evidence.** `finite_mass_permutation`, `split_probability_mass`, `two_cell_independent_zero`. Generic finite mass permutation, redistribution and product identity, not a Lean proof of Lorentz invariance or Poisson process existence. Synthetic checks: 1,134.

## SRCM-24 — Conditional Born-rule derivation by refinement

**Question 24.** Does choosing one record force the Born weights? Not by itself.

**Definitions.** A finite pure state has squared moduli $w_i=|a_i|^2\ge0$, $\sum_iw_i=1$. Postulate (P1) normalization and probability additivity for mutually exclusive records; (P2) equal probability for permutation-symmetric equally weighted orthogonal record alternatives; (P3) refinement invariance: splitting a branch into ancillary subbranches of equal squared weight leaves its coarse probability equal to their sum; (P4) availability of such refinements (controlled ancilla unitaries preserving norms); (P5) continuous probabilities in the normalized state; (P6) null branches have zero probability. These are substantive invariance assumptions, not consequences of a unique record.

**24A (rational theorem).** For $w_i=m_i/M$, nonnegative integers summing to $M>0$, use an ancilla to refine branch $i$ into $m_i$ orthogonal subbranches of weight $1/M$ (omit zeros; zero weight cannot contribute under a null branch axiom). The resulting $M$ alternatives are equiprobable by P2, each $1/M$ by P1. Coarse graining using P3 yields $p_i=m_i/M=w_i$. Multiplying all $m_i,M$ by a positive integer does not change ratio. Example amplitudes $3/5,4/5$ give $9/25$ and $16/25$. No claim of equal probability of unequal amplitude branches.

**24B (irrational extension).** Approximate probability weights by rational simplex points $w^{(j)}$ converging to $w$. Choose amplitudes $\sqrt{w_i^{(j)}}e^{i\theta_i}$ with fixed phases (arbitrary where zero); they converge in finite-dimensional norm. P5 gives $p_i(w)=\lim_j w_i^{(j)}=w_i$. This is a mathematically conditional derivation, not an independent derivation of P2/P3/P5. Gleason's theorem supplies a more general related representation theorem given additive noncontextual measures on Hilbert-space projections (dimension at least three); it is not proved here.

**24C (counterexample).** Rule $p_i=w_i^2/\sum_j w_j^2$ gives normalized single-outcome distributions but violates refinement invariance, e.g. splitting weight $1/2$ into two $1/4$ pieces changes the coarse weight from $1/2$ to $1/3$ for two originally equal branches. Thus single-outcome selection alone does not fix the rule.

**H24.** Derive P2–P5 from independently justified physical record instruments, extend to mixed states and general POVMs without circularity. Dependencies 23 marks, 24A then 24B.

**Lean evidence.** `coarse_grain`, `equiprobable_count`, `equal_weight_normalization`, `rational_amplitude_example`. Exact discrete counting/normalization (common weight numerator, total denominator n); real density and refinement physics remain analytic assumptions. Synthetic checks: 3,276.

## SRCM-25 — Conservation constraints and collapse heating

**Question 25.** Can irreversible commit dynamics conserve energy and other charges?

**Definition.** On finite dimensions take self-adjoint Hamiltonian $H$, self-adjoint Lindblad operator $L$, and proposed generator $\dot\rho=-i[H,\rho]/\hbar-(\gamma/2)[L,[L,\rho]]$, $\gamma\ge0$ with units set by $L$. This describes ensemble dynamics, not a unique trajectory law.

**25A (expectation identity).** Use trace cyclicity twice: $\operatorname{Tr}(H[L,[L,\rho]])=\operatorname{Tr}(\rho[L,[L,H]])$. Hamiltonian part contributes zero. Hence $d\langle H\rangle/dt=-(\gamma/2)\operatorname{Tr}(\rho[L,[L,H]])$. If $[L,H]=0$, mean energy is conserved. For $\gamma>0$ and all density states, exact zero derivative implies $[L,[L,H]]=0$ because rank-one expectations separate Hermitian operators. In an eigenbasis of $L$, the $(i,j)$ entry is $(\ell_i-\ell_j)^2H_{ij}$, so this implies $[L,H]=0$ in this restricted finite one-Hermitian-operator model. This converse need not be used for arbitrary dissipators or multiple additional generators.

**25B (heating counterexample).** Set $L=Z$, $H=\hbar\omega X/2$ with $\omega>0$. Then $ZHZ=-H$ and generator dissipator is $\gamma(Z\rho Z-\rho)$. Thus $d\langle H\rangle/dt=-2\gamma\langle H\rangle$; a ground state initially increases energy at rate $\gamma\hbar\omega$. Collapsing in a noncommuting basis need not conserve energy. Exact two-level transfer of mass $t$ from population 0 to 1 produces numerator change $(E_1-E_0)t$; same-level transfer conserves energy. This is the Lean abstraction, not a proof of the operator identity.

**25C (covariant balance).** If physical collapse changes matter stress-energy, a gravitational model must ensure $\nabla_\mu (T^{\mu\nu}_{matter}+T^{\mu\nu}_{commit})=0$ consistently with the contracted Bianchi identity. A formal residual cannot be declared a physical source. A candidate action, causal flux, positivity and actual local conservation are needed, not just cancellation of global numbers.

**H25.** Construct a local and covariant compensating stress tensor or prove the selective dynamics conserves the required charges with testable predictions. Distinguish ensemble mean from event-wise exact conservation. Dependencies 22/23, 25A/B then 25C.

**Lean evidence.** `energy_transfer`, `equal_energy_transfer`, `energy_budget`. Exact finite energy numerator and algebraic balance; Lindblad, stress tensors and Bianchi compatibility are not kernel-checked. Synthetic checks: 1,960.

## SRCM-26 — Observer-independent record consistency and gluing

**Question 26.** When can locally registered observations define a consistent global record?

**Definitions.** Let $I$ be a set of record keys and $V$ possible values. A partial record $r:I\to V\cup\{\bot\}$ is undefined at $\bot$. Two records agree on overlaps if wherever both have values they are equal. No metaphysical reality condition is hidden in the key set.

**26A (binary gluing).** For compatible $r,s$, define $g(i)=r(i)$ if defined, otherwise $s(i)$. For any defined value in $r$, $g$ extends it by definition. For any defined value in $s$, either $r$ is undefined or compatibility gives the same value. The construction extends both; if each key is covered, any two extensions agree pointwise and hence are equal. If a key is not covered, extensions may differ there. For any finite compatible family, induction glues records; for arbitrary family choose the unique value on the covered union. For contexts with functional constraints across keys (e.g. quantum correlations), pairwise agreement of partial functions does not establish a probability distribution over assignments obeying every context.

**26B (uncovered and inconsistent counterexamples).** With keys {a,b} and record a=0, value b may be 0 or 1; records do not identify the full history. If two contexts report opposite values at the same key, no total extension agrees with both. Compatibility itself is an empirical or model-dependent assumption. Do not identify incompatible quantum measurement contexts by the same key without operational justification.

**26C (comparison protocol).** For each region, publish context, timestamp order, basis, observer reference, and witness identity; when records are compared, track errors and avoid assuming perfect readout. In Wigner-friend scenarios later reversible operations can erase prior records; gluing requires persistent common keys and compatible assumptions.

**H26.** Establish consistent global histories for a physically defined compatible record family without assuming noncontextual simultaneous values for incompatible measurements; characterize the minimal conditions for no contradiction. Dependencies 22, 24, 26A to 27.

**Lean evidence.** `glue_left`, `glue_right`, `glue_unique_on_cover`. Actual abstract option-valued record functions and functional extensionality; no global quantum sheaf/noncontextuality theorem asserted. Synthetic checks: 7.

## SRCM-27 — Nested-observer reversal and contextuality

**Question 27.** Does writing an observer record necessarily forbid coherent evolution?

**Definition.** Three qubits S,F,W, initially $|+00\rangle$. Let $U$ be CNOT S->F, $V$ CNOT F->W. Both are reversible permutations. After $VU$ state is $(|000\rangle+|111\rangle)/\sqrt{2}$. Interpret F,W as quantum memory bits, not conscious humans.

**27A (nested reversal).** Undo $V$ then $U$; because involutions, $UVVU=I$. Measure X on S: coherent branch gives deterministic +. If state was irreversibly dephased between the two branches, the same inverse yields equal mixture of $|000\rangle,|100\rangle$ and + probability $1/2$. If residual coherence $c$ remains (phase aligned), the probability is $(1+c)/2$. If only $U$ is reversed, state $(|000\rangle+|101\rangle)/\sqrt2$ leaves W correlated; tracing W yields equal mixture on S, + probability $1/2$, even with globally unitary evolution. Leakage must be independently understood to distinguish irreversible collapse.

**27B (joint-value constraint).** For a deterministic joint assignment $a_0,a_1,b_0,b_1\in\{-1,1\}$, CHSH combination $S=a_0(b_0+b_1)+a_1(b_0-b_1)$ equals $\pm2$: one parenthesis is zero, the other is $\pm2$. Averaging over a single setting-independent probability distribution gives $|\mathbb E S|\le2$. This is a standard local hidden-variable bound, not a new local-friendliness inequality. Quantum correlations can attain $2\sqrt2$ with appropriate entangled state and bases, so arbitrary observer-independent counterfactual values plus these joint-distribution constraints cannot all hold. It does not rule out all single-world theories. Frauchiger–Renner and Bong et al. analyze different nested-observer assumptions; no stronger result is claimed.

**27C (experimental design).** Run coherent inverse with and without spectator, intentionally skip inverse of W as positive control, estimate leakage plus phase error, preregister a margin. Candidate irreversible model predict $c\le c_*<1$ for a defined exposure. SRCM-21 specifies when loss is distinguishable. Observer-independent observations must not be conflated with a local deterministic hidden assignment.

**H27.** Derive record-sensitive dynamics predicting a distinguishable, controlled nested inverse failure while respecting appropriate causal/no-signaling constraints. Dependencies 21/22/26.

**Lean evidence.** `local_chsh`, `nested_reverse`, `residual_witness_leak`, `coherent_mixture_gap`. All 16 binary CHSH assignments, all 8 finite circuit basis inputs and exact interference numerator; no complex Hilbert-space kernel proof or lab measurement. Synthetic checks: 25.

## SRCM-28 — Macroscopic interference threshold and parameter bounds

**Question 28.** At which exposure might an objectively irreversible commit prediction differ from standard unitary evolution?

**Candidate.** For fixed physical interferometer, assume independently calibrated control coherence $V_0>0$ and additional factor $e^{-\lambda A(m,\Delta x,T)}$ with nonnegative exposure. A purely illustrative family is $A=(m/m_0)^2(1-e^{-(\Delta x/r_0)^2})T/T_0$ with positive scales; dimensionless, nonnegative and increasing with mass, separation magnitude and dwell time. This is not the CSL many-body form factor, which depends on mass density and geometry.

**28A (threshold).** For a desired fractional residual $0<r<1$, $V/V_0\le r$ iff $\lambda A\ge-\log r$ by monotonicity of log. For $A>0$ and calibrated lower residual $V/V_0\ge r_{min}>0$, the model is feasible only if $\lambda\le-\log r_{min}/A$. For $A=0$, no additional damping for any parameter; do not divide by zero. With nuisance $N$ use 21A and uncertainty on $A$. Exact finite survival $s^n$ for $0\le s\le1$ is nonincreasing by multiplication; synthetic tests cover it.

**28B (design).** To distinguish predictions whose Bernoulli probabilities differ by $\delta>0$ after systematic margins, midpoint classification under independent trials has each error at most $e^{-n\delta^2/2}$ by one-sided Hoeffding. For a fixed one-arm two-simple-hypothesis test, $n\ge2\log(1/\alpha)/\delta^2$ suffices for each error $\le\alpha$; if fitted nuisance or multiple tests, adjust. Example $\delta=0.05$, $\alpha=0.01$ requires 3685 trials after rounding upward. This is planning rather than empirical power from measured data. Vary mass and time while monitoring thermal effects, vibrations, collisions, readout and geometry.

**28C (counterexample).** If exposure rises with ordinary environmental coupling, uncalibrated extra damping and ordinary damping are indistinguishable. Matter-wave interference beyond 25 kDa reported by Fein et al. demonstrates large-system superposition, not universal absence of a collapse mechanism or a specific bound under this unfit family.

**H28.** Establish apparatus-specific exposure tied to an independently motivated instrument and match against published or new data including systematic uncertainties. Dependencies 21/23/25/27.

**Lean evidence.** `integrated_exposure_monotone`, `threshold_resolved`, `wider_nuisance_weakens`. Nonnegative discrete exposure order, exact rational-grid margins; real exponential and sample bound analytic only. Synthetic checks: 1,617.

## SRCM-29 — Statistical model discrimination and observational equivalence

**Question 29.** Which models can one distinguish with record observables?

**Definitions.** A protocol yields data $x$ in finite outcomes $X$, with distributions $P,Q$ under two simple models. Equal prior decision rule $d(x)\in[0,1]$ is probability of choosing P. Define total variation $\mathrm{TV}(P,Q)=\tfrac12\sum_x|P(x)-Q(x)|$.

**29A (optimal test).** Success $s(d)=\tfrac12[\sum_x P(x)d(x)+\sum_x Q(x)(1-d(x))]=\tfrac12[1+\sum_x (P(x)-Q(x))d(x)]$. Each summand is maximized by $d=1$ when the difference is positive, zero when negative. Since signed differences sum to zero, the maximum is $\tfrac12(1+\mathrm{TV})$. This is the finite equal-prior likelihood-ratio test (known). For Bernoulli parameters $p,q$, TV is $|p-q|$; choosing the favorable outcome gives exact numerator difference $p-q$ (orientation $p\ge q$). If distributions coincide, every test succeeds with chance $1/2$. For repeated independent trials use product distributions; if one-trial laws coincide their products also coincide.

**29B (composite models).** Let $\mathcal P,\mathcal Q$ be the sets of distributions allowed by fixed nuisance envelopes. A shared distribution makes uniform discrimination impossible because the same observed law occurs under both. Even disjoint sets with zero infimum separation may preclude a uniform finite-sample error bound. Sufficient *observable* criterion: some fixed statistic's expectations have disjoint intervals with a positive gap and a concentration bound uniformly valid on the two classes. Estimate simultaneously and reject only where calibrated intervals exclude the class prediction (SRCM-21/28). Do not infer corresponding ontology from a successful likelihood test.

**29C (protocol registration).** Specify candidate collapse model and unitary noise controls before collecting data, include alternative noise-only models and holdout checks, report log likelihood or interval-based rejection and uncertainty. Do not present a synthetic power result as real data. Interpretations with identical observable laws cannot be discriminated by such data.

**H29.** Prove a nonzero uniform prediction gap for physically specified, independently calibrated competing classes and implement the matched experiment. Dependencies 21,27,28,29A to 30.

**Lean evidence.** `binary_test_advantage`, `randomized_effect_bound`, `observational_equivalence`, `robust_separation`. Exact signed-numerator binary/equal-prior arithmetic and interval separation, not general TV theorem in Lean. Synthetic checks: 5,841.

## SRCM-30 — Conditional exclusion theorem and ontology non-identification

**Question 30.** What precise evidence would exclude a specified many-branch model class, and why is that weaker than proving no multiverse?

**Definitions.** Fix a protocol and statistic $T$ taking real values, a family $M$ of fully specified models, and a predicate admissible $A(m)$ including nuisance bounds and calibration conditions. Let $\theta(m)=\mathbb E_m T$. Let measurement/analysis produce confidence region $C=[L,U]$ for the true statistic, with known coverage $1-\alpha$ conditional on the specified sampling and calibration model.

**30A (conditional exclusion).** Suppose all admissible $m$ in class $M_*$ have $\theta(m)\ge b$ and $U<b$. If the true model were in $M_*$ and the interval covered its expectation, we would have $b\le\theta(m)\le U<b$, contradiction. Thus conditional on coverage the class is excluded; under repeated sampling at most $\alpha$ false exclusions for the specified procedure provided calibration/coverage assumptions hold uniformly. This does not show any alternative is correct. The exact Lean theorem uses a common rational denominator, $\text{lo}>\text{hi}$, and quantified model-bound premise, not empirical coverage.

**30B (non-identifiability theorem).** For any observational map $f:H\to R$ and any $h\in H$, extend domain to $H\times\{0,1\}$ with $f'(h,b)=f(h)$. Two labels give identical observations. For any probability law on H, assigning independent fair labels preserves every probability of observable events by summing the two weights. This artificial extension is a logical counterexample to inferring cardinality of an unspecified hidden state space from observations; it is not a physically formulated Everett model. Record separation and existence give uniqueness only relative to a specified candidate set and assumptions. Ontological exclusion requires a physical/model-class bridge theorem, not a declaration that a single record is seen.

**30C (principled conclusion).** Reversible copies and stationary quantum uncertainty invalidate the original motion-only and first-read-implies-irreversibility premises. A specified irreversible dynamics can be bounded or rejected by controlled data, and distinguishable models can be compared. Empirically equivalent interpretations, or causally inaccessible cosmological universes, are not ruled out by this argument. A global multiverse exclusion is not demonstrated.

**H30.** Construct an actual measurement law and prove a uniform, physically justified prediction gap between it and a clearly defined class, obtain independent real data, and prove why that gap excludes what the class claims. Do not assume the conclusion as the unique-realized-history axiom. Dependencies 21–29; H22/H23/H24/H25/H29 are open prerequisites.

**Lean evidence.** `class_exclusion`, `label_copy_indistinguishable`. Quantified abstract model exclusion and explicit noninjective label extension; no ontology, quantum dynamics or cosmological theorem verified. Synthetic checks: 450.

## Reproducibility and limitations

From the packet root, run `lean lean/SRCMIII.lean` using Lean 4.19.0, `python experiments/run.py`, `python -m unittest discover -s tests -v`, and `sha256sum -c SHA256SUMS`. Audit all 33 `#print axioms` entries; only standard Lean axioms are used. No placeholders or custom axioms in verified statements. No physical measurements or independent human review. The numerical examples are synthetic. Axioms of model laws are explicit premises, not Lean axioms.

## References and context

1. A. Bassi, K. Lochan, S. Satin, T. P. Singh and H. Ulbricht, *Models of wave-function collapse, underlying theories, and experimental tests*, Rev. Mod. Phys. 85, 471 (2013). https://arxiv.org/abs/1204.4325
2. R. Tumulka, *A relativistic version of the Ghirardi-Rimini-Weber model*, J. Stat. Phys. 125, 821–840 (2006). https://doi.org/10.1007/s10955-006-9227-3
3. C. J. Fewster and R. Verch, *Quantum fields and local measurements*, Commun. Math. Phys. (2020). https://doi.org/10.1007/s00220-020-03800-6
4. A. M. Gleason, *Measures on the closed subspaces of a Hilbert space*, J. Math. Mech. 6, 885–893 (1957). https://mathweb.ucsd.edu/~nwallach/gleasonq.pdf
5. D. Frauchiger and R. Renner, *Quantum theory cannot consistently describe the use of itself*, Nat. Commun. 9, 3711 (2018). https://arxiv.org/abs/1604.07422
6. K.-W. Bong et al., *A strong no-go theorem on the Wigner's friend paradox*, Nat. Phys. 16, 1199–1205 (2020). https://doi.org/10.1038/s41567-020-0990-x
7. Y. Y. Fein et al., *Quantum superposition of molecules beyond 25 kDa*, Nat. Phys. 15, 1242–1245 (2019). https://doi.org/10.1038/s41567-019-0663-9
8. SRCM-I, https://doi.org/10.5281/zenodo.25704142 ; SRCM-II, https://sci-layer.vercel.app/articles/single-reality-commit-model-ii . These are the author's earlier preprints, not independent confirmations.
