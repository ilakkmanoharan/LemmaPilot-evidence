# Single-Reality Commit Model IV: Calibrated Experimental Designs, Real Interferometry and Conditional Model Exclusion

Research ID SRCM-31-40-2026-12-27, v1.0.

Ilakkuvaselvi Manoharan | Independent researcher | ORCID 0009-0008-8073-5416 | 2026-12-27 | v1.0.

**Preprint status and attribution.** The author supplied the original record-centered single-reality concept and research objectives. ChatGPT assisted extensively with mathematical and statistical development, Lean implementation, literature search, independent computational analysis of published third-party measurements, synthetic design calculations, and manuscript drafting. No independent author review, laboratory experiment performed by the author, peer review, physical proof of one universe, or full formal verification of quantum field dynamics is asserted. Proposed manuscript license CC BY 4.0 where eligible; third-party materials retain their own licenses and attribution. The author must review before personal publication attestations.

## Abstract

This paper develops the next ten stages of the author's single-reality commit hypothesis, prioritizing an independently calibrated record experiment. We derive nuisance-robust identification, comparative rate signatures, a restricted energy-preserving stochastic instrument, conservative power, and conditional exclusion. A reproducible independent reanalysis of 95 actual published Vienna sodium-cluster scans (3,895 points) finds a maximum fitted visibility of 9.7535%, but the dataset has no randomized record/sham arms. Thirty-four finite or abstract supporting statements are kernel-checked in Lean 4.19.0; 4,375 synthetic arithmetic checks and three regression tests pass. No new laboratory experiment or physical ontological exclusion is claimed.

## Research program and dependencies

31 calibration -> 32 model signature -> 35 power -> 36 legacy data / new experiment -> 38 model selection -> 39 conditional bounds -> 40 integration; 33 covariant instruments -> 34 energy -> 37 observer consistency -> 40. Prior SRCM-21–30 remains independently archived. All ten H hypotheses below are open. Model-dependent analytic and experimental assumptions are separate from formal mathematics.

## SRCM-31 — Independently Calibrated Record-Commit Interferometry

We specify an operational, pre-registered record-sensitive visibility contrast and derive identification intervals under independently bounded nuisance and statistical errors. Calibration is the decisive unresolved physical task.

### 31.1 Research question and protocol

Can a record-commit process suppress interference beyond the suppression predicted by unitary system–environment coupling? The motion-only intuition is not a physical premise: stationary quantum states can carry uncertainty, and photons do not have a rest frame. A detector interaction creates a record but does not by itself differentiate interpretations. Restrict the proposal to an extra, testable effect.

Use a two-path interferometer with a controllable ancilla. Prepare the same state, interact the path with the ancilla in both randomized arms, and reverse all accessible couplings before measuring a fixed phase quadrature. In arm C, use a reversible premeasurement without a durable exported record; in arm R, implement an independently characterized record channel during a prescribed window. Match or measure pulse energy, duration, path separation, mass, vibration, temperature, vacuum, timing, detector gain, ancilla control error and loss. A durable record and an erased record generally have different environmental correlations: matching the engineering settings does not make their quantum channels equal. Compute the standard quantum/environment prediction separately and measure residual effects. Include randomized sham-record pulses, blank calibration blocks, phase scans, blinded labels and independent hardware replication. Treat unobserved loss as missing data; report detection and exclusion criteria, do not postselect on a favorable outcome.

### 31.2 Definitions and reductions

Let $Y$ be a calibrated visibility contrast in absolute visibility units (control minus record, after subtracting the conventional prediction). Allow either sign. Model $Y=\theta+N+E$ with extra loss $\theta\ge0$, nuisance $|N|\le B$, and a simultaneous confidence-event error $|E|\le R$. Bounds $B,R$ are nonnegative; $B$ must be justified independently, not fitted from the same residual. Model-specific coupling $\theta$ may be $V_C(1-e^{-\lambda A})$ if $A$ is fixed dimensionless recorded-distinguishability exposure and a common calibrated initial visibility $V_C>0$ is appropriate. This is a conjectured law, not a definition of measurement.

**31A (identification).** $Y-B-R\le\theta\le Y+B+R$. Proof: subtract $N+E$ and use the upper/lower endpoints. Intersect with $[0,\infty)$; if empty, model and confidence event are incompatible, rather than a negative collapse estimate. **31B (positive lower endpoint).** If $Y>B+R$, every compatible $\theta$ is positive. **31C (common drift cancellation).** $(a+c)-(b+c)=a-b$; only a genuinely common additive offset cancels, not differential drift.

### 31.3 Counterexample, decision and reproducibility

For any $0\le q\le1$, the ordinary phase-flip channel $\rho\mapsto(1-q)\rho+qZ\rho Z$ multiplies the off-diagonal by $1-2q$. The proposed damping $e^{-\lambda A}$ is reproduced by $q=(1-e^{-\lambda A})/2$. Without an independent channel restriction, residual damping does not specify physical collapse. A matched reversible ancilla variant cannot be declared environment-free just because data are erased. Pre-register $A$, nuisance calibration, minimum detectable loss, sampling stopping, intervals, abundance of lost events and alternative channels. The protocol is prepared; no SRCM apparatus or new experiment has been executed. SRCM-35 computes conservative fixed-phase sample sizes and SRCM-36 audits legacy interferometer data. A successful result requires repeatable, channel-calibrated extra loss and prediction differences at held-out settings.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `calibrated_lower_bound`, `calibrated_upper_bound`, `calibrated_positive`, `common_offset_cancels`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: SRCM-21, 27–30; then 35, 38–40.

**Open hypothesis SRCM-31.** H31: construct and independently validate a physical record exposure and a sufficiently small B, with genuinely matched conventional channel predictions. The current data do not test H31.


## SRCM-32 — Quantitative GRW, CSL and Record-Sensitive Loss Signatures

We compare the idealized rigid-displacement rates of GRW and mass-proportional CSL against an explicitly proposed record-specific differential attenuation, identifying degeneracy and separating experimental designs.

### 32.1 Assumptions and model definitions

The GRW and CSL models modify quantum dynamics in different ways. In an idealized rigid translation of $N$ independently localized identical nucleon-mass constituents, each with separation $d$, rate convention $\lambda_G$ and localization length $r_C$, define $g(d)=1-\exp[-d^2/(4r_C^2)]$. The GRW suppression exponent is $t\lambda_G N g(d)$ in that limit, by summing independent generator contributions. For mass-proportional CSL and a pointlike mass $M=N m_0$ much smaller than $r_C$, use the mass-normalized exponent $t\lambda_C N^2 g(d)$ with the stated convention for $\lambda_C$. Extended mass density requires an integral form factor; these are not full molecular interferometer predictions. Time-varying separation requires integrating the instantaneous rate. For SRCM consider the phenomenological additional term $\lambda_R A$ when record exposure differs, with $A$ dimensionless. This neither derives the Born rule nor constructs an actual stress-energy source.

### 32.2 Reductions

**32A (limits).** $0\le g(d)<1$; at $d=0$, $g=0$. For $d/r_C\ll1$, $g(d)=d^2/(4r_C^2)+O(d^4/r_C^4)$ by the power series for the exponential. For $d/r_C\to\infty$, $g\to1$. For $N\ge1$, $N^2\ge N$ with strict inequality when $N>1$ since $N(N-1)>0$. This compares scaling only at common $\lambda$, not favored parameter values.

**32B (one-setting nonidentifiability).** With $t g>0$ and measured exponent $D\ge0$, choose $\lambda_G=D/(tNg)$ or $\lambda_C=D/(tN^2g)$. Both reproduce $D$. If $A>0$, $\lambda_R=D/A$ also reproduces it. Thus one visibility point cannot identify any such mechanism.

**32C (two masses).** In otherwise identical point-particle settings $n<m$, the ratios $L_m/L_n=m/n$ versus $(m/n)^2$ differ for a nonzero shared calibrated rate. Cross multiplication gives $nm<m^2$; a scale-factor-free test requires both noise bounds and nonzero reference response. A complementary same-mass record/sham contrast at physically matched controls tests differential exposure; ordinary GRW/CSL rates should not vary just because a label is called a record, but additional couplings may change both models' predictions.

### 32.3 Example and limitations

At $d=r_C$, $g=0.2211992$; for $N=100$, GRW exponent per $\lambda_G t$ is 22.1199, and pointlike CSL per $\lambda_C t$ is 2211.992. These are computed design values, not constraints or rates inferred from observations. The synthetic grid in sensitivity.py explores 12 combinations of mass and displacement; it includes an illustrative 170,000-nucleon cluster scaling and explicitly omits its form factor, path trajectory, velocity and laser interactions. The real Vienna experiment is not such a calibrated two-mass comparison. Physical priors and covariance of nuisance must be handled before model ranking.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `square_dominates_linear`, `square_scaling_strict`, `scaling_separates_two_masses`, `proportional_observations`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31; Bassi review; 38–39.

**Open hypothesis SRCM-32.** H32: find settings whose full calibrated predicted rate signatures for GRW, CSL and SRCM are separated over their parameter ranges, including finite-size effects and environmental channels.


## SRCM-33 — Covariant Instrument Transport and Causal Factorization

We present an abstract covariant transport construction, selective causal factorization and conditional finite tensor-product instruments. Existence of field-local record-sensitive stochastic instruments remains open.

### 33.1 Framework

Let $S$ be a state space, $g:S\to S'$ an invertible transformation with inverse $g^{-1}$, and $I_{R,o}$ a selective operation for a localized outcome. At finite dimension, an instrument is a family of completely positive trace-nonincreasing maps whose sum is trace preserving; outcome weight is $\operatorname{tr}(I_{R,o}\rho)$. A covariance law requires $gI_{R,o}g^{-1}=I_{gR,go}$. If $g$ represents Lorentz transformations, the states, bounded regions, outcome labels and transformation law must actually be defined. We do not identify arbitrary bijections with Lorentz transformations.

### 33.2 Mathematical reductions

**33A (transport).** Define $I'=g I g^{-1}$. Then $I'g=gI$ by cancellation of $g^{-1}g$. If $I,J$ commute, then $I'J'=gIJg^{-1}=gJIg^{-1}=J'I'$. An action with an appropriate representation preserves this property for all spacelike-region pairs.

**33B (independent finite operations).** For a product state-space pair $(a,b)$, $F(a,b)=(f(a),b)$ and $G(a,b)=(a,h(b))$ commute exactly. In the quantum tensor-product model, local Kraus operators $K_{R,o}\otimes I$ and $I\otimes L_{S,p}$ similarly commute, including their adjoints. Hence their selective CP maps commute and joint probability is order independent. If local operation is averaged over all outcomes, its trace-preserving condition ensures the other marginal is invariant by cyclicity of trace. This does not constrain postselected conditioned states and does not introduce Bell-local hidden variables.

**33C (conditional foliation consistency).** A finite causal poset has linear extensions linked by adjacent swaps of incomparable elements: induct on the length, moving the first desired element left across nodes that cannot be predecessors. If selective maps commute on each spacelike pair, their composition is invariant under these swaps. This is the analytic finite schedule argument from SRCM-22; continuous field-theoretic limits are not asserted.

### 33.3 Distinguish construction from conjecture

Transport works for chosen maps; physical locality, complete positivity after field regularization, covariance of the stochastic outcome law, ultraviolet control, no-signaling and a continuum limit do not follow from conjugation. Counterexample: global bit reset followed by flip changes the result if order reversed. Tumulka provides a restricted relativistic collapse construction; Fewster–Verch provide an algebraic local-measurement framework. Neither establishes this record-sensitive hypothesis. Require an actual localized instrument with record-trigger dependence defined as a local scalar or covariant functional, and check selective factorization before calibrating it.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `transported_equivariance`, `independent_local_operations`, `invertible_transport_preserves_commutation`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: SRCM-22/23; 34, 37.

**Open hypothesis SRCM-33.** H33: construct a Lorentz-covariant record-sensitive local instrument law on a specified QFT, with no preferred foliation, covariant outcome law and energy budget; demonstrate a nontrivial empirical prediction.


## SRCM-34 — Energy-Preserving Stochastic Records in Degenerate Sectors

A restricted stochastic projective instrument realizes a unique outcome in a degenerate energy sector while preserving total energy expectation. We formalize discrete energy balance and identify the limits of subsystem collapse conservation.

### 34.1 Restricted construction

Let a finite closed system plus apparatus have Hamiltonian $H$ with spectral projectors. Select a family of mutually orthogonal record projectors $P_i$, $\sum_i P_i=I$, with $[H,P_i]=0$. On a Poisson event with rate $\gamma\ge0$, choose $i$ with Born probability $p_i=\mathrm{tr}(P_i\rho)$ and update $\rho_i=P_i\rho P_i/p_i$ for $p_i>0$. Treat unique outcome selection as an explicit ontological postulate; operationally this is the ordinary projective instrument, not evidence of a new physical jump. At zero weight the conditional state need not be defined. The nonselective channel is $\Phi(\rho)=\sum_iP_i\rho P_i$.

### 34.2 Theorems and proofs

**34A (mean energy).** $\mathrm{tr}(H\Phi\rho)=\mathrm{tr}(\rho\sum_iP_iHP_i)=\mathrm{tr}(H\rho)$ because $P_iHP_i=HP_i$. Unitary generated by $H$ also preserves energy, so any finite composition or probabilistic mixture of such steps preserves the unconditioned expected energy. In a single energy eigenspace (including degeneracy), each nonzero selective state remains in that eigenspace; thus each branch has the same exact eigenvalue. A state superposing distinct energies may have different conditional expected energies; this is not event-wise conservation for arbitrary states.

**34B (two-state transfer).** For energy levels $e,f$ and populations $p,q$ with admissible transfer $t$, define $E=e p+f q$. The difference $e(p-t)+f(q+t)-E=(f-e)t$. Equal energies preserve expectation for any admissible transfer. For $e\ne f$, a nonzero population transfer changes expected energy in this closed two-state model. These algebraic facts apply to exact common-denominator populations in Lean.

**34C (open-system budget).** If measured system change $\Delta E_S$ plus apparatus/field change $\Delta E_A$ plus other residual $R$ is zero, $\Delta E_A=-\Delta E_S-R$. This is bookkeeping conditional on conservation, not a field equation. In a degenerate two-level record space, $H=E_0 I$ is a concrete finite case allowing selective readout of orthogonal states without changing the energy eigenvalue. At nondegenerate $H$, diagonal projection still preserves mean energy as above, but conditional expectation can change.

### 34.3 Limitations and discriminator

Spatial localization generally fails to commute with kinetic energy. Ordinary non-dissipative localization collapse models generate heating; compare independent noise/heating bounds before fitting SRCM. The finite construction is a genuine restricted mathematical example, but it includes no dynamical record trigger or genuinely modified covariant quantum law. A joint system-apparatus model must account for measurement work, record stability, environmental heat and possible field stress-energy. An energy-preserving unconditioned channel alone is compatible with ordinary quantum mechanics.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `energy_balance_shift`, `equal_shell_preservation`, `transfer_requires_budget`, `degenerate_record_equal_energy`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 33, SRCM-25; 31, 39.

**Open hypothesis SRCM-34.** H34: build local stochastic record dynamics that preserve an explicit total stress-energy budget (and appropriate expectation/event distinction), recover Born weights and predict an observable beyond standard instruments.


## SRCM-35 — Conservative Statistical Power and Detectable Visibility Loss

We derive distribution-free fixed-phase sample-size sufficient conditions under independent Bernoulli outcomes, and exhibit a hard calibration floor.

### 35.1 Sampling assumptions

Assume independent bounded outcomes $X\in\{0,1\}$ within each arm, equal $n$ per arm, stable known phase and the positive visibility branch $V=2p-1$. A calibrated signed contrast $D=V_C-V_R$ (minus a fixed known model correction if required) has estimator $\hat D$. If phase is not fixed, use both quadratures and an independently justified simultaneous confidence region; this formula does not apply directly to fitted positive amplitudes, postselected counts, correlated runs or uncertain model correction. Assume null nuisance band $|N|\le B$.

### 35.2 Theorems

**35A (confidence radius).** Hoeffding gives $\Pr(|\hat p-p|>e)\le2e^{-2ne^2}$. Union bound over two arms gives probability at most $4e^{-2ne^2}$. Thus $e=\sqrt{\log(4/\alpha)/(2n)}$ and $|\hat D-D|\le4e=r_\alpha=\sqrt{8\log(4/\alpha)/n}$ jointly with probability at least $1-\alpha$. A one-sided rule $\hat D>B+r_\alpha$ has null false-positive probability at most $\alpha$ under these assumptions. The factor four converts two probability errors to two visibility errors.

**35B (sufficient power).** If the true calibrated contrast is at least $\delta>B$, then on the $1-\beta$ event $\hat D\ge\delta-r_\beta$. Power at least $1-\beta$ follows if $r_\alpha+r_\beta<\delta-B$. A sufficient integer sample count strictly exceeding $8(\sqrt{\log(4/\alpha)}+\sqrt{\log(4/\beta)})^2/(\delta-B)^2$ per arm ensures the inequality. The implementation uses floor plus one to ensure strict inequality. $\delta$ is true contrast, not necessarily a physical effect: a worst-case physical effect $\theta$ with adverse nuisance $-B$ requires $\delta=\theta-B$, so the gap is $\theta-2B$.

**35C (nuisance floor).** If $0\le\theta\le2B$, the alternative band $[\theta-B,\theta+B]$ overlaps the null $[-B,B]$: both can yield $D=\theta-B$. Even infinite samples cannot separate these composite models using this observable alone. Calibration and design, not simply collecting more data, are essential.

### 35.3 Synthetic sample design and counterexamples

At $\alpha=0.05$, $\beta=0.20$, $\delta=0.05$, $B=0.005$, the sufficient design requires 57,775 independent outcomes per arm. At $\delta=0.02$ and $B=0.005$, 519,969 per arm. At $\delta\le B$, this sufficient rule cannot provide finite power. These are conservative sample sizes for the stated contrast estimator, not optimal statistical bounds or actual scheduled experiments. Correlated drifts invalidate iid Hoeffding; paired/block bootstrap, cluster randomization or calibrated martingale methods would be alternatives. Pre-register alpha allocation across settings and independent confirmatory replication.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `contrast_error_bound`, `visibility_error_bound`, `sufficient_detection`, `nuisance_floor`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31, 36; 38–39.

**Open hypothesis SRCM-35.** H35: establish experimentally justified independence or concentration for real acquisition blocks, valid phase estimation and a calibrated systematic-error bound small enough for a feasible design.


## SRCM-36 — Independent Analysis of Vienna Sodium-Cluster Interferometry

We independently fit all 95 published 2025 Vienna sodium-cluster interference scans using fixed-period harmonic regression. This reproduces measured periodic contrast under a restricted regression model, not the full authors' physical analysis or an SRCM test.

### 36.1 Provenance and data

Download the exact 88,626-byte Na-Cluster-Interference.zip from the public Zenodo dataset DOI 10.5281/zenodo.17502163 by Pedalino et al. (CC BY 4.0), associated with Nature DOI 10.1038/s41586-025-09917-9. MD5 7917961b27676f4e9df3af6d3b01c374 matches the repository; SHA-256 recorded in the exact-byte provenance file (prefix b92355d06e06f16b, suffix 79e6a894003b9a). Parse the spreadsheet and the 95 tab-delimited scans from 22 April 2025. Each has 41 positions and nonnegative counts; all 95 have G1 power at least 1 mW. The grating period 133 nm follows the authors' analysis code. No new measurement is attributed to this author. The source archive is downloaded by a checksum-verifying script; source code is not copied.

### 36.2 Harmonic model and reductions

Fit by unweighted least squares $y_j=a+b\cos(2\pi x_j/d)+c\sin(2\pi x_j/d)+\epsilon_j$, $d=133$ nm fixed, with rank-three design. From trigonometric addition,
$V=\sqrt{b^2+c^2}/a$ for $a>0$; phase $\phi=\operatorname{atan2}(-c,b)$. **36A:** four ideal quadrature means $a+b,a+c,a-b,a-c$ give contrasts $2b,2c$ and sum $4a$. **36B:** OLS normal equations minimize residual sum of squares; for rank-three $X$, $\hat\beta=(X^TX)^{-1}X^Ty$. Delta-method standard error uses gradient $(-A/a^2,b/(aA),c/(aA))$, $A=\sqrt{b^2+c^2}>0$. Covariance is $s^2(X^TX)^{-1}$ with $s^2=RSS/(n-3)$. A model-conditional F statistic against intercept-only is $[(RSS_0-RSS)/2]/[RSS/(n-3)]$. Under independent homoskedastic Gaussian noise and fixed design, it has $F_{2,n-3}$ null law. We do not assert those noise assumptions are established for count data.

### 36.3 Empirical reanalysis outcomes

95 scans, 3,895 position/count pairs and 10,772,714 summed counts. The median fitted visibility is 2.3765%. Scan 55 at G2 power 15.252 mW has the largest fitted visibility, 9.7535%, with model-conditional delta-method SE 0.6983 percentage points; this is a maximum selected after inspecting all scans and not a simultaneous confidence interval. 52 nominal F p-values are below 0.05 and 41 below 0.05/95 (Bonferroni threshold), conditional on the Gaussian regression assumptions. Do not treat those scan counts as independent evidence of collapse. Near zero amplitude, positive amplitude bias and phase nonidentifiability require different inference. Fits are empirical computations using published third-party data; no missing record/control arms are invented.

### 36.4 What the data do and do not establish

Signal periodicity is consistent with the original interferometry experiment; full quantum-versus-classical comparison needs the apparatus's Talbot–Lau theory, velocity and mass distributions, detection normalization and noise. There are no independently randomized SRCM record/sham arms; the data do not identify $A$ or $B$ or fit an SRCM rate. Do not transform the observed maximum into a bound against GRW, CSL, or multiverse theories without a calibrated prediction. The executable source, exact raw archive hashes, 95-row derived CSV, summary JSON, figure and regression tests are included. Reproduce with Python 3.12 and pinned packages, then run the checksum-verifying analysis script. See Figure 1.

![Independent fit to the published 2025 data: all 95 fitted visibilities and selected scan 55. The selected maximum is descriptive; the measurements are not record/sham arms. Data: Pedalino et al., CC BY 4.0.](evidence/interferometry-fit.png){width=95%}

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `four_phase_cosine_contrast`, `four_phase_mean`, `two_partial_count_sums`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31, 35; 38, 39.

**Open hypothesis SRCM-36.** H36: acquire independently controlled record/sham data and per-run channel calibration; reproduce apparatus theory and fit loss parameters with uncertainty. The existing dataset is a real-data baseline, not this decisive test.


## SRCM-37 — Observer-Independent Consistency of Committed Records

We prove an operational overlap consistency criterion for committed classical labels and exhibit why it does not determine a globally single quantum history.

### 37.1 Definitions

Let $I$ index shared record events, $V$ be label values, $r,s:I\to V\cup\{\bot\}$ partial observations. A globally consistent assignment $g:I\to V$ extends both records wherever they are defined. A record of the same event can be checked by physically comparing copies within a common future region. Distinguish actual compatible records from counterfactual outcomes of incompatible measurement choices.

### 37.2 Reductions and proofs

**37A (overlap).** If $r(i)=x$ and $s(i)=y$ and $g$ extends both, then $x=g(i)=y$. If both are undefined at an index, uniqueness is not implied. Conversely pairwise compatible finite partial functions glue to a partial union; fill uncovered indices arbitrarily if $V$ is nonempty. This is classical consistency conditional on a global extension, not a proof that all counterfactual quantum outcomes have one assignment.

**37B (repeat read).** In a classical copying operation $v\mapsto(v,v)$, marginal record labels are equal. Finite-dimensional quantum nondemolition copying of orthogonal labels gives $|i\rangle|0\rangle\mapsto|i\rangle|i\rangle$. On a superposition this operation gives an entangled state; both unitary and collapse accounts predict agreement on compatible readouts. Selection of one branch is additional ontology.

**37C (loss of invertibility).** Erasure $f:\{0,1\}\to\{0,1\}$ with $f(0)=f(1)=0$ eliminates accessible distinction and is not injective. It does not establish that the total universe ceased to retain information; an extended reversible operation with an environment can record the earlier value.

### 37.3 Nested observers and falsification

If two agents compare durable classical records without interfering with their measurement bases, agreement is a testable operational invariant. Under a coherent unmeasurement, records may no longer be accessible; requiring both intact records and full recovered interference is not a free assumption. Wigner-friend no-go results constrain packages of assumptions involving observer-independent facts, locality and measurement freedom, not every single-outcome theory or all multiverse models. A candidate SRCM law needs a rule for which records count as physically committed and a description of what happens when quantum erasure is attempted. Demonstrating agreement in repeated reads is not distinguishing evidence.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `repeated_read`, `overlap_consistency`, `erase_many_to_one`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 33, SRCM-26/27; 40.

**Open hypothesis SRCM-37.** H37: provide a record ontology with stable actual-event assignments and specified dynamics under nested coherent reversal that respects operational constraints and yields a new prediction.


## SRCM-38 — Model Discrimination with Independent Calibration

We formulate model discrimination as separation of calibrated predictive bands and prove the impossibility of distinguishing exact observationally equivalent laws.

### 38.1 Models and design

For each setting $j$, consider measured calibrated log-loss or visibility contrast $Y_j$. Let $M_0$ be conventional quantum dynamics with measured environmental nuisance; $M_G,M_C$ be GRW/CSL including realistic apparatus response; $M_R$ the conjectural record-specific dynamics. Let predicted means $\mu_j(m,\eta)$ depend on model parameters and nuisance $\eta$. Use independent calibration data to construct a simultaneous nuisance set $\mathcal N$, not a freely adjustable fit on the test set. The same raw observables and fixed inclusion rules must be used for all models.

### 38.2 Mathematical theorems

**38A (disjoint bands).** If model A predicts $Y\in[a-r_A,a+r_A]$ and model B predicts $Y\in[b-r_B,b+r_B]$ on a joint calibration/measurement event, and $a+r_A<b-r_B$, no $Y$ belongs to both bands. Proof: a common value would satisfy $b-r_B\le Y\le a+r_A$, contradiction. Generalize to vector confidence regions: disjoint intersection excludes simultaneous fit. If bands overlap, non-rejection is not proof of either model.

**38B (observational equivalence).** If two models induce identical probability laws on the full accessible data space, then every measurable decision rule has identical output law under the two models, by equality of preimage probabilities. In particular, deterministic adjudicators of identical law representations agree (Lean abstraction). Neither more trials nor stronger fitting can distinguish exact observational equivalence. A channel-level equivalent GRW/CSL or dephasing description is a genuine competing explanation.

**38C (common offset).** If $Y_1=c+a$ and $Y_2=c+b$ then $Y_1-Y_2=a-b$. A same-mass record/sham contrast may cancel common contributions, but only under the calibrated common-offset assumption. Two mass or path-length settings and sham interventions increase design rank; parameter degeneracies otherwise persist.

### 38.3 Model-selection plan

For actual data with count likelihoods, fit physically validated mean counts and noise with pre-registered nuisance and prior ranges. Use likelihood-ratio calibration or parametric bootstrap for boundaries/multiple nuisance, held-out predictive scores and sensitivity to nuisance priors. No likelihood-ratio or Bayes factor for SRCM is computed from legacy scans: the model response is not calibrated and $\eta$ remains unidentified. The outcome of SRCM-36 is a fixed-period OLS contrast check only. A positive model separation requires a replicated calibrated difference not explained by arbitrary environmental channels; a null result restricts the specific additional-coupling family but not all interpretations.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `disjoint_prediction_bands`, `identical_laws_same_test`, `fit_affine_residual_cancel`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31/32/35/36; 39/40.

**Open hypothesis SRCM-38.** H38: show predictive regions disjoint under a physically justified covariant measurement/record model and independently measured nuisance; estimate likelihoods on confirmatory data.


## SRCM-39 — Conditional Exclusion Bounds for Physical Collapse Families

We derive conditional exclusion inequalities for positive attenuation families, with a transparent confidence and nuisance budget. No new numerical physical collapse bound is inferred from the uncalibrated legacy data.

### 39.1 Definitions and conditions

Suppose measured differential log-loss $Y=-\log(V_R/V_C)$, both visibilities positive, satisfies $Y=N+E+\lambda A$ with $|N|\le B$, $|E|\le R$ on a stated simultaneous confidence event, $\lambda\ge0$, $A>0$. Values and uncertainties in log-loss must be computed from valid visibility confidence regions, not from the fixed-phase visibility units of SRCM-35 without transformation. If numerator/denominator bands include zero, a finite log bound may fail. Define $U=Y+B+R$.

### 39.2 Bounds

**39A (upper bound).** $\lambda A\le U$, so $\lambda\le U/A$. Nonnegative $\lambda$ implies $U\ge0$ for a compatible observation. Any parameter class with $\lambda\ge\lambda_{\min}>U/A$ is excluded on the assumed event. If $U<0$, the entire nonnegative idealized model has no compatible value. For several settings take the minimum of bounds only with joint simultaneous coverage.

**39B (uncertain exposure).** If $A\ge A_{\min}>0$, then $\lambda\le U/A_{\min}$ for compatible $U\ge0$. No uniform upper bound follows if exposure can approach zero. Exact finite-grid division: for integers $a>0$, $a\ell\le u<a(\ell+1)$ implies $\lfloor u/a\rfloor=\ell$. This certifies a floor calculation, not real-valued rate inference.

**39C (contrast variants).** For the absolute visibility effect model $\theta=V_C(1-e^{-\lambda A})$ with calibrated $V_C>0$, if $0\le U<V_C$, solve $e^{-\lambda A}\ge1-U/V_C$ to obtain $\lambda\le-\log(1-U/V_C)/A$. At $U\ge V_C$ this upper bound is vacuous. This nonlinear transform is analytic only. GRW/CSL exponent bounds require full model response, $A$ equal to their own integrated rates, not an arbitrary record exposure.

### 39.3 Illustrative design

If a future log-loss measurement gives $Y=0.02$, $B=0.01$, $R=0.01$, and $A=2$, then $\lambda\le0.02$ on the assumed simultaneous confidence event. This is a hypothetical number, not derived from Vienna data or a laboratory claim. Because the legacy scans do not measure $V_R/V_C$ for randomized record/sham arms and have no independently bounded record-channel nuisance, the present manuscript reports no empirical numerical SRCM, GRW or CSL exclusion bound. Use independent uncertainty propagation, pre-registered intervals and positive exposure.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`: `bounded_effect_excludes_minimum`, `scaled_upper_bound`, `grid_nonnegative_bound`. These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31/32/35/38; 40.

**Open hypothesis SRCM-39.** H39: acquire calibrated visibility ratio intervals and strictly positive exposure lower bounds across settings and apply the above inequalities to a specified physical rate family.


## SRCM-40 — Integrated Falsifiable Single-Reality Research Framework

We integrate an explicitly falsifiable phenomenological record-sensitive parameterization with conditional exclusion logic. Existing operational equivalence prevents universal ontological exclusion.

### 40.1 Candidate postulates and scope

P1: a physically specified instrument assigns probabilities to alternative records. P2: an actual outcome is selected with the instrument's Born weight; unique reality is a hypothesis, not deduced from a record's existence. P3: an additional off-diagonal damping factor $e^{-\lambda A}$ is proposed for a precisely defined record exposure $A\ge0$ with $\lambda\ge0$. P4: covariant transformations and commuting selective operations for spacelike regions are required (SRCM-33); P5: a declared total energy budget is required (SRCM-34). P2–P5 are not all derived from one dynamical law. At $\lambda=0$, no extra record-sensitive damping occurs. Ordinary quantum measurement produces definite observed outcomes operationally without empirically deciding whether unobserved branches exist.

### 40.2 Conditional exclusion theorem

Define $\mathcal M$ to be a declared family of physical models and $C(m)$ the set of probability laws or confidence-compatible predictions for accessible experiments. If an observed confidence region $\mathcal O$ is disjoint from each $C(m)$ for $m\in\mathcal M_{alt}$, then every specified $m$ in that family is excluded under the validity/coverage assumptions. Proof: membership of the actual data law in both sets contradicts disjointness; confidence-set reasoning provides a probabilistic exclusion conditional on the construction and assumptions. To infer membership in a single-reality family $\mathcal M_S$ one must additionally assume the universe is described by some model in $\mathcal M_S\cup\mathcal M_{alt}$ and that the two scoped alternatives exhaust the candidates. Those assumptions are not established by the experiment.

**40B (countermodel).** If an alternative has an identical empirical law to a single-record model on all accessible experiments, then any statistical test has the same rejection probabilities; a universal no-alternative theorem fails. Excluding objective-collapse rate settings cannot exclude every interpretation, multiverse or cosmological scenario. Likewise the proposed SRCM correction at zero rate is operationally compatible with conventional dynamics and cannot discriminate ontology.

### 40.3 Falsification and decision protocol

A successful positive result requires a preregistered independently calibrated excess visibility loss, replication and a quantitative held-out contrast where the physical models' allowed response regions are disjoint (31/32/35/38). A null result constrains declared rate ranges under positive exposure and bounded uncertainty (39). A positive result may favor new dynamics but is not alone evidence for the ontological postulate. A viable model must also realize the covariant instrument, energy budget and observer consistency requirements (33/34/37). The legacy data (36) establish an empirical baseline and show why calibrated record-specific arms are indispensable. Next decisive work: construct and calibrate independent randomized arms with known channel response, record actual data, and test preregistered distinguishing predictions. No empirical or formal proof of multiverse impossibility is supplied.

### Formal status and reproducibility

Lean declarations in the shared `lean/SRCMIV.lean`:

- `excludes_family`
- `no_inference_from_compatible_alternative`
- `decision_partition`

These support only exact finite/integer or abstract logical statements, not real-analysis, statistical-distribution, relativistic-QFT or experimental claims. Lean 4.19.0 clean kernel/axiom audit for all 34 declarations; standard Lean axioms only. Run from packet root: `lean lean/SRCMIV.lean`; compare `evidence/lean-axioms.txt`. For synthetic and real-data computations see `experiments/sensitivity.py`, `experiments/analyze_interference.py`, `tests/test_analysis.py`, and the recorded output. Real data require the attributed source archive with verified hash; the other computations are synthetic. Dependencies: 31–39, SRCM-I–III.

**Open hypothesis SRCM-40.** H40: construct a complete falsifiable dynamical record-selection law satisfying P1–P5 and demonstrating model-family separation on actual calibrated data. An unconditional multiverse exclusion remains unjustified.


## References

- Bassi, A., Lochan, K., Satin, S., Singh, T. P., & Ulbricht, H. (2013). Models of wave-function collapse, underlying theories, and experimental tests. Rev. Mod. Phys. 85, 471. https://doi.org/10.1103/RevModPhys.85.471

- Tumulka, R. (2006). A relativistic version of the Ghirardi-Rimini-Weber model. J. Stat. Phys. 125, 821–840. https://doi.org/10.1007/s10955-006-9227-3

- Fein, Y. Y. et al. (2019). Quantum superposition of molecules beyond 25 kDa. Nat. Phys. 15, 1242–1245. https://doi.org/10.1038/s41567-019-0663-9

- Pedalino, S., Ramírez Galindo, B. E., Ferstl, R., Hornberger, K., Arndt, M., & Gerlich, S. (2025). Probing quantum mechanics with nanoparticle matter-wave interferometry — Dataset and code. Zenodo. https://doi.org/10.5281/zenodo.17502163. Related Nature 649, 866–870 (2026), https://doi.org/10.1038/s41586-025-09917-9. Source data CC BY 4.0.

- Hoeffding, W. (1963). Probability inequalities for sums of bounded random variables. J. Am. Stat. Assoc. 58, 13–30. https://doi.org/10.1080/01621459.1963.10500830

- Fewster, C. J., & Verch, R. (2020). Quantum fields and local measurements. Commun. Math. Phys. 378, 851–889. https://doi.org/10.1007/s00220-020-03800-6

- Bong, K.-W. et al. (2020). A strong no-go theorem on the Wigner's friend paradox. Nat. Phys. 16, 1199–1205. https://doi.org/10.1038/s41567-020-0990-x

- Manoharan, I. (2026). Single-Reality Commit Model III: Calibrated Tests, Covariant Record Dynamics and Conditional Model Exclusion. SRCM-21–30, SciLayer preprint. https://sci-layer.vercel.app/articles/single-reality-commit-model-iii
