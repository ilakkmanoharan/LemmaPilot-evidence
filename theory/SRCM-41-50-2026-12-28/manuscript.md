# Single-Reality Commit Model V: Preregistration-Ready Interferometry, Blinded Analysis and Experimental Model Exclusion

Research ID SRCM-41-50-2026-12-28.

Ilakkuvaselvi Manoharan | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0.

**Status and attribution.** Proposed pre-acquisition research protocol; no new laboratory observations, enrolled laboratory, or external preregistration receipt. The author supplied the single-reality, record-centered concept and research objectives. ChatGPT extensively assisted theory, mathematical reductions, proofs, Lean implementation, protocol, statistical simulations, literature review and drafting. Author's independent review and peer review not asserted. Intended manuscript license CC BY 4.0 where eligible; third-party licenses unaffected. A public versioned protocol is not equivalent to an externally registered experiment.

## Abstract

We design an independently calibrated, pair-randomized, blinded experiment testing a specific additional record-sensitive loss relative to standard quantum channel predictions. All scheduled outcomes enter a signed score. For a 0.05 target effect and 0.005 calibration bound, a conservative Hoeffding design requires 56,515 independent pairs. Thirty exact finite and abstract supporting results compile in Lean 4.19.0. Seeded simulations of 100,000 hypothetical experiments validate implementation, not physics. We specify rate identification, model comparison, no-signaling consistency, independent replication and falsification gates. No laboratory acquisition, external registration or proof of physical ontological uniqueness is asserted.

## Objective dependencies

41 protocol -> 42 controls -> 43 independent calibration -> 44 blinded analysis -> 45 rate estimation -> 46 competing models; 47 covariant/no-signaling; 48 independent replication -> 49 model-set exclusion -> 50 synthesis. All physical H41-H50 remain open.

## SRCM-41: Preregistered Pair-Randomized Record-Commit Interferometry

Can a specific record-sensitive extra-loss law survive an independently calibrated comparison with ordinary quantum mechanics? We propose a pre-acquisition fixed design whose primary observable is a signed score, not postselected visibility. No new experiment exists.

### 41.1 Apparatus and sequence

Proposed platform: two-path single-photon interferometer with a controllable path-marker qubit, two output detectors, a predetermined clock and an independently calibrated source. A local material qubit coupled coherently to path is an alternative implementation only after a separate pilot and registered amendment. A trial begins on a predeclared herald (before assignment-dependent operations). Prepare a balanced path state; coherently correlate marker with path; dwell for a fixed local interval T (the calibration pilot sets T, optical phase and marker gate durations before registration); apply record or sham operations; reverse accessible marker gates; recombine and detect. Record arm stores a local marker bit using a physically specified memory channel and subsequently attempts recovery; sham runs a reversible marker sequence with matched control pulses, duration and thermal load. A persistent exported copy cannot be reversed locally and conventionally removes coherence. The standard channel calculation must include it; it must not be treated as a matched identity. A viable primary implementation requires a conventional record-arm score q_R>0 and detectable headroom; if all coherence is conventionally lost, redesign rather than claim a null test. During pilot, characterize the physical memory, record fidelity and survival before choosing device and T. No apparatus parameters are represented as measured.

One pair consists of two consecutive scheduled trials after successful hardware reset with random order (record/sham or sham/record), chosen by a fair independent bit. Each trial has output X=+1, -1, or 0 (no usable output including ambiguous double click). Store all raw events, detector codes and herald identifiers; phase-lock the X quadrature independently. Do not discard low counts, loss, failed readout or negative scores. Report herald rate and assignment-dependence separately. Require measured independent pair resets; if temporal dependence survives, this design's Hoeffding bound is invalid and a new cluster-level registration is needed.

### 41.2 Primary estimator and proof

For independent pairs D_i=X_{S,i}-X_{R,i} in [-2,2], define $Y= n^{-1}\sum_i D_i-D_0$, with D_0 the independently frozen conventional prediction for the tested mixture of conditions. Let $E[Y]=\theta+\nu$ with additional record-sensitive loss $\theta\ge0$ and calibrated $|\nu|\le B$. The calibration target is B=0.005 absolute score units and target effect 0.05; these are design targets, not fitted values. Use two-sided statistical error $\alpha_s=0.025$, calibration failure allocation $\alpha_c=0.025$, and $\beta=0.20$. Hoeffding for range length 4 gives $\Pr(|Y-EY|>r)\le 2\exp(-nr^2/8)$, so $r_s=\sqrt{8\log(2/\alpha_s)/n}$. Reject the calibrated no-extra-loss null only if calibration passed and $Y>B+r_s$. Union bound gives total false-positive probability at most 0.05 provided both guarantees hold. For power, worst-case mean under target is $\theta-B$. The lower-tail radius is $r_\beta=\sqrt{8\log(1/\beta)/n}$. Sufficient power condition $r_s+r_\beta<\theta-2B$ yields $n>8(\sqrt{\log(2/\alpha_s)}+\sqrt{\log(1/\beta)})^2/(\theta-2B)^2$. At chosen values minimum integer is 56,515 pairs (113,030 trials); conditional statistical power at least 80%, joint success at least 77.5% if the calibration event has probability 97.5% and the statistical guarantee applies conditional on independent frozen calibration. A failed calibration is inconclusive, not evidence against collapse.

### 41.3 Frozen choices and open obligations

Stop at exactly 56,515 scheduled pairs; aborted session remains reported; do not substitute trials after assignment. Safety stop/calibration failure prevents a confirmatory claim. All apparatus-specific values, calibration artifacts, randomization custodian and immutable protocol hash must be fixed before collecting confirmatory data. The versioned design can be archived now; a lab-specific OSF registration is a future action, not an accomplished registration. Counterexample: if correlated pair outcomes are duplicated n times from one Bernoulli draw, nominal n grows without information; the bound fails. Open H41: demonstrate reset independence and a record-sensitive score with separately calibrated B. No physical measurement has been made.

### Formalization and reproduction

Declarations: `paired_score_range`, `loss_included`, `score_numerator_bound`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.


## SRCM-42: Matched Record/Sham Channels and Randomization Balance

### 42.1 Quantum model

Use path-marker-environment pure state $|\Psi\rangle=(|0\rangle|E_0\rangle+|1\rangle|E_1\rangle)/\sqrt2$. The path off-diagonal is $\langle E_1|E_0\rangle/2$. For balanced beam splitter the signed X score is the real part of that overlap, including detector losses in the declared score channel. Inverting an accessible marker interaction does not invert a separately exported environmental record. If the record states are orthogonal and untouched, the overlap is zero even after accessible uncomputation. This supplies a conventional counterexample to any inference that unrecovered fringes prove ontological collapse.

### 42.2 Two-slot randomization reduction

Let s_j,r_j be potential scheduled scores for sham and record at slots j=1,2 (conditional on reset, no carryover). A fair assignment gives expected paired difference $[(s_1-r_2)+(s_2-r_1)]/2=[(s_1-r_1)+(s_2-r_2)]/2$. This algebra proves unbiasedness for the two-slot average under the stated potential-outcome model. A common additive slot nuisance a,b cancels in expectation; a fixed order leaves a-b. Randomization does not eliminate assignment-dependent hardware noise or carryover. If record-first changes the subsequent sham score by c, the potential outcomes depend on the preceding assignment; the unbiased target need not hold.

### 42.3 Controls

Pilot four arms: no marker; reversible marker; record dwell with recovery; sham matched in duration and controls. Auxiliary marker-state tomography and loss control are independent of primary inference. Lock the actual control pulse sequence, hardware reset, and record-building coupling; publish the conventional predicted score with uncertainty. Direct path information entails standard decoherence (Englert [1]); an independently calibrated recoverable record is the only proposed extra-loss target. Do not equate information with motion cessation. H42: characterize carryover, leakage and conventional channel prediction with enough precision to distinguish a residual. No existing SRCM trial hardware has been configured.

### Formalization and reproduction

Declarations: `assignment_balance`, `time_offset_balance`, `unmatched_offset`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.


## SRCM-43: Independent Environmental Calibration and Error Budget

### 43.1 Operational requirement

Let $\Phi_a$ be the standard physical channel on the accessible system, including environment-driven losses and optical readout, for arm a. Let $\widehat\Phi_a$ be the frozen conventional prediction, constructed from independent process calibration and measured environment parameters. For any score observable $M$ with operator norm at most one, $|\operatorname{tr} M(\rho_a-\hat\rho_a)|\le\|\rho_a-\hat\rho_a\|_1$ by trace-norm duality. If independently justified bounds on state/channel errors for the fixed input are b_S,b_R, the score-contrast error is at most their sum. Diamond norm bounds are sufficient but not necessary; finite tomography of an inaccessible environment is not assumed to establish such a bound automatically.

### 43.2 Calibration budget and protocol

Allocate B=0.005 across channel/leakage (0.002), phase/timing (0.0015), and loss/detector drift (0.0015). These component caps are design targets. Before primary runs, separate calibration experiment: marker process tomography with conventional preparation states, phase quadrature calibration, dark counts and detector efficiencies, loss and herald accounting, vibration/thermal/logged pulse drift, reset/carryover pilot. Use a joint confidence guarantee at least 97.5%; individual components can split 0.025/3 by Bonferroni with no assumed independence. Validate transfer of calibration to confirmatory time window; retain pre/post monitoring samples independent of condition labels. A validated bound can fail due to hidden modes or drift. If any component is not justified, abort inference and amend before new data. Do not estimate B by tuning to the primary contrast.

### 43.3 Proof and counterexample

If residuals $\nu_j$ obey $|\nu_j|\le b_j$, triangle inequality gives $|\sum\nu_j|\le\sum b_j$. A phase-flip ordinary channel can always mimic exponential damping using phase-flip probability $(1-e^{-k})/2$. If omitted conventional phase noise is unbounded, the same residual can be explained without new physics; a calibration certificate is not a universal statement about all conceivable environments. H43: furnish independent joint channel and noise certificates for a real apparatus.

### Formalization and reproduction

Declarations: `component_budget`, `calibrated_contrast`, `calibration_failure_not_hidden`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.


## SRCM-44: Blinded Analysis, Fixed Stopping and Complete Outcomes

### 44.1 Lock and custody

Publish protocol, analysis script, exact conventional model, parameter choices and hash before confirmatory data. An independent custodian generates a secret random 32-byte nonce and a random mapping of codes A/B to arms; publish SHA-256 commitment to domain-separated nonce and canonical code mapping. Store key offline until raw data, exclusions, calibration status, code hash and blinded descriptive report are locked. A two-label unsalted hash is trivially guessed; a sufficiently random secret nonce prevents that easy attack, not a formal cryptographic guarantee. Hardware operators may know operations; analyzer remains blinded. Randomization seed and mapping become public after lock; the simulation seed is not an experimental randomization seed.

Dataset schema: protocol version, block/pair ID, slot, blinded arm, herald ID, score code (+1/-1/0), loss/double-click classification, event time, phase, calibration block ID, temperature and control settings. Preserve raw immutable acquisition logs, dataset checksums and schema validation. Each scheduled herald contributes to the denominator, even zero scores. If data are genuinely missing and not classified as no-detection, bound their unobserved contribution by +/-1 per missing score; don't silently assign zero. Allocate a worst-case additional uncertainty or fail the prespecified gate. Validate one A and one B per pair without unblinding.

### 44.2 Decision algorithm

Lock N=56,515 pairs and primary X quadrature. No interim efficacy peeking, no alternate threshold chosen after unblinding. Compute Y using the fixed conventional contrast; require the independent calibration gate; compute interval [Y-B-r_s,Y+B+r_s]. If upper endpoint is negative, proposed nonnegative model is incompatible on coverage event; if lower is positive report calibrated excess loss; otherwise inconclusive. For secondary phase/mass/dwell tests preallocate an independent familywise error budget and separate confirmation; do not add their p-values to primary proof.

### 44.3 Guarantees and failure example

Total type-I budget is at most 0.025+0.025 by union bound. Label swap changes sign of raw arm contrast; correct unblinding must precede subtracting the conventional contrast. Deleting missed outcomes after seeing assignments changes the estimand. A run that stops on favorable statistical fluctuation is not covered by fixed-N Hoeffding. H44: independent custodian and complete acquisition pipeline, with real data integrity review.

### Formalization and reproduction

Declarations: `relabel_twice`, `alpha_budget`, `missing_outcome_bound`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.


## SRCM-45: Physical Rate Estimation and Confidence Bounds

### 45.1 Identified set

Suppose record-arm conventional signed score $q\in(0,1]$ is independently known after loss and recovery calibration, sham exposure is zero, and additional pure dephasing damps record score as $q\exp(-\lambda A)$ for a fixed positive exposure A. This candidate law assumes a fixed positive phase quadrature, no population/loss change, and no extra sham effect. Define A operationally as the dwell-time integral of squared independently calibrated classical marker-readout distinguishability divided by a predeclared reference duration, with no untested identification as physical record complexity. Exposure uncertainty or extra sham effect must be added to the model / interval; do not fit A from primary loss.

Then $\theta=q(1-e^{-\lambda A})$ with $\lambda\ge0$. This map is strictly increasing for finite lambda, differentiating to $qA e^{-\lambda A}>0$, with range [0,q). At observed Y, on the joint confidence event $L=Y-B-r_s\le\theta\le U=Y+B+r_s$. Intersect [L,U] with [0,q). If U<0 or L>=q, no finite compatible rate. Otherwise inversion gives lower $-\log(1-\max(0,L)/q)/A$ and upper $-\log(1-\max(0,U)/q)/A$ if U<q, infinity if U>=q. The formulas use log1p numerically. With uncertain q,A, take the union over their independently certified range or profile the nuisance; single plug-in inversion is not coverage-valid.

### 45.2 Proof and interpretation

Monotonicity and substitution prove the interval. If conventional score q is zero, all lambdas predict theta=0: identification fails. If A=0, same degeneracy. A finite confidence upper bound excludes only rates beyond that bound within this phenomenological model. In a no-signal result, rates arbitrarily close to zero remain compatible. The synthetic q in the computation is a design input, not a measured q. H45: physically validate fixed exposure and q with independent uncertainty, then infer lambda using actual blinded data.

### Formalization and reproduction

Declarations: `effect_interval`, `bounded_reference_excludes`, `monotone_interval_transport`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.


## SRCM-46: Record-Sensitive Discrimination from GRW and CSL

### 46.1 Conditional comparison

For nonrelativistic ideal rigid translations, define $g(d)=1-e^{-d^2/(4r_C^2)}$. Using fixed rate convention and pointlike identical constituents, simple GRW exponent is $\lambda_G N t g(d)$; mass-proportional CSL small-body exponent is $\lambda_C N^2t g(d)$. Extended density requires the appropriate form-factor integral and actual spacetime trajectories (Bassi et al. [2]). Photon path and material marker cannot be approximated as N identical displaced nucleons without a physical geometry model; no standard CSL bound is extracted here.

Let ideal matched settings hold mass, d, t and environment constant while A differs. A log-coherence model gives $z_j=u F_j+v A_j$ with F_j the frozen integrated mass/separation signature. If F_1=F_2=F, subtraction gives $z_2-z_1=v(A_2-A_1)$. For distinct A, v is identifiable in this restricted exact model. Conversely if A_j=cF_j then $z_j=(u+cv)F_j$ and many parameter pairs produce identical observations. More generally two columns are separated iff $F_1 A_2-F_2 A_1\ne0$; multiply the first equation by A_2 and subtract the second times A_1 to solve u, similarly v. For three independent GRW/CSL/SRCM terms require three linearly independent signature rows; in practice compare each nonnested model with a shared calibrated noise family and held-out conditions.

### 46.2 Experiment and counterexample

Primary photon protocol tests record-associated residual only; secondary material-marker settings vary dwell and marker mass distribution independently with calibrated conventional channels. Predeclare parameter ranges, full geometry, loss, predictions and uncertainty. GRW and CSL effects may themselves be record-correlated through marker mass distributions; merely matching optical pulses does not hold F fixed. Null model enlarged to arbitrary phase noise reproduces proposed damping exactly. Distinguishability requires independent restrictions, not a fitted extra parameter. H46: demonstrate feasible, rank-sufficient hardware settings and bounded model predictions; open full mass-density computation.

### Formalization and reproduction

Declarations: `same_mass_terms_cancel`, `exposure_separation`, `dephasing_equivalence`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.


## SRCM-47: Relativistic Consistency and No-Signaling Controls

### 47.1 Necessary finite-dimensional condition

For bipartite state $\rho_{AB}$ and local trace-preserving map on B with Kraus operators K_j satisfying $\sum_j K_j^\dagger K_j=I$, Alice's unconditional expectation for M_A is $\sum_j\operatorname{tr}[(M_A\otimes I)(I\otimes K_j)\rho(I\otimes K_j^\dagger)] =\operatorname{tr}[(M_A\otimes I)\rho]$, by cyclicity and completeness. This proves marginal invariance, not equality of conditioned ensembles. A stochastic modification that changes Alice's unconditioned marginal as a function of Bob's spacelike setting conflicts with operational no-signaling.

In a classical two-row joint probability table, any local column stochastic mixing preserves each row sum. With exact common denominator d and mixing weights p+q=d, $(pa+qb)+(qa+pb)=d(a+b)$. Lean certifies this special arithmetic identity, not the Hilbert-space or QFT theorem.

### 47.2 Protocol implications

The primary intervention is local, inside the causal region of the interferometer; no superluminal mechanism is assumed. A separate Bell-pair marginal control randomizes remote record/sham selection with independently timestamped spacelike separation, tests unconditional local scores (not coincidence-conditioned fringes), and pre-registers its own confidence bounds and timing uncertainty. Local record exposure expressed in proper time of a specified physical marker can be invariant, but a scalar rate alone does not produce a covariant stochastic field law. A covariant model must specify spacetime-local operations and their compatibility at spacelike separation (Tumulka [4] provides a related relativistic collapse construction, not a derivation of SRCM).

### 47.3 Failure example

Conditional sorting of Alice's measurements using Bob's outcomes can change conditional distributions while leaving her unconditional distribution identical. Such a difference cannot demonstrate signaling or collapse. H47: construct a covariant record law with trace-preserving ensemble dynamics, spacelike instrument consistency, proper-time and stress-energy treatment; lab no-signaling bound remains unmeasured.

### Formalization and reproduction

Declarations: `marginal_equal`, `local_trace_preservation`, `disjoint_actions_commute`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.


## SRCM-48: Independent Replication and Cross-Laboratory Compatibility

### 48.1 Replication requirements

A genuinely independent second laboratory must implement the frozen endpoint with its own calibration, operators, equipment and data custody; the first lab's simulation does not count. Before either confirmatory acquisition, register the protocol and required sample size, conventional prediction, calibration transfer and criteria that distinguish a faithful replication from a modified exposure. Publish negative/inconclusive results as well as positive ones. Neither lab is enlisted; no data acquisition has started.

### 48.2 Conditional bounds

For experiment i let confidence band I_i=[L_i,U_i] cover its effect with error at most alpha_i including calibration. If both target the same physical effect, intersection covers the effect with probability at least 1-alpha_1-alpha_2 by union bound. If U_1<L_2 or U_2<L_1, no common effect satisfies both intervals on the joint coverage event; compatible apparatus effects may still differ with q,A. To compare differing exposures use the rate intervals of SRCM-45 and independent uncertainty. A conjunction claim (both labs detect) has false-positive probability no greater than either individual bound, and at most their product only under genuinely independent errors and both nulls. A shared systematic bias destroys the latter product guarantee. To claim joint 95% rate coverage, allocate no more than 0.025 total error per lab and recompute sample sizes; the current primary 95% design is not joint 95%.

### 48.3 Counterexample and gate

Apparatus A and B may have the same true lambda but different score losses because their conventional q and exposure A differ. A failure to replicate raw amplitude is not automatically a rate contradiction. Report isolated results and a preregistered heterogeneous model; avoid pooling if the estimand differs. H48: two independent qualified laboratories, real calibrated acquisitions, auditable independence and reproducible results.

### Formalization and reproduction

Declarations: `interval_intersection`, `disjoint_intervals_no_common`, `conjunction_requires_both`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.


## SRCM-49: Falsification of Specified Model Families

### 49.1 Confidence-set test

Let model M predict a set P_M of adjusted mean scores with parameters restricted before testing. Given joint calibrated confidence interval C=[Y-B-r_s,Y+B+r_s], reject M when $C\cap P_M=\emptyset$. If the model and calibration assumptions hold, the true mean lies in P_M and in C on coverage event, so false rejection probability is bounded by the allocated error. Across multiple predeclared settings use simultaneous bands (e.g. Bonferroni); disjoint coordinate sets suffice for rejection, but pairwise overlap does not guarantee a common parameter vector. With identical nuisance bounds and sampling radii, two singleton predictions a<b have disjoint expanded bands only when $b-a>2(B+r_s)$. Even at infinite n, if b-a<=2B there is an overlap witness y=b-B when a=0.

### 49.2 Meaning of rejection

Rejecting conventional calibrated channel family is not rejecting all conventional quantum mechanics. Rejecting lambda above a lower theoretical threshold is not rejecting all single-world models. A model with unspecified rate or arbitrary noise is non-falsifiable by this observation alone. If two interpretations assign identical probabilities to every accessible experiment, each statistical test has the same law under both. Proof: push forward their common outcome distribution by the test function. A detector records one outcome in both ordinary single-outcome accounts and branch-relative accounts; that fact is not a proof of global ontological uniqueness.

### 49.3 Counterexample

Phase-flip noise at q=(1-e^{-lambda A})/2 produces exactly the off-diagonal suppression of the proposed pure-dephasing rate. Unless independent calibration excludes that conventional explanation, the two are operationally equivalent for the tested observable. H49: construct predeclared model families and independent calibrated predictions whose sets separate at feasible settings; no physical exclusion yet.

### Formalization and reproduction

Declarations: `separate_bands`, `overlapping_bands`, `distinguishability_requires_difference`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.


## SRCM-50: Integrated Experimental Synthesis and Theory Revision

### 50.1 Decision tree

Version 1.0 of the proposed model is not an ontological theorem. Its operational hypothesis is extra nonnegative record-associated X-score loss under the fixed conventional channel model, optionally following $q(1-e^{-\lambda A})$. Stage 1: independent apparatus calibration, recoverable record and reset. Stage 2: freeze lab-specific protocol, external registration before acquisition and independent blinded key. Stage 3: fixed-N primary acquisition with complete outcomes. Stage 4: lock and unblind. Stage 5: independent replication and held-out mass/exposure conditions. Stage 6: secondary covariant/energy-accounting checks. Only after these steps consider revision of a physical model.

For a valid calibration and interval, positive lower bound is evidence of residual relative to the named baseline, not proof of SRCM or exclusion of multiverse. Inconclusive interval motivates improved B or power; a negative upper bound contradicts the nonnegative extra-loss form on coverage event; incompatible held-out predictions require revision or rejection of specified parameterized law. If calibration fails, no confirmatory conclusion. Preserve every version, pilot, null result and correction. No requirement that revision must preserve the original conjecture.

### 50.2 Results and limitations

Thirty restricted exact finite or abstract Lean results support score accounting, randomization, calibration arithmetic, interval logic, rate ordering, marginal identity and model-set exclusion. Hoeffding, trace-norm duality, quantum instruments and logarithmic inversion are analytical arguments, not kernel-checked here. The seeded simulation gives 0/20,000 rejections in each null scenario, 19,999/20,000 in worst-nuisance 5% effect, 20,000/20,000 centered effect, 0/20,000 subfloor case. Monte Carlo frequencies illustrate this distribution only; they do not certify experimental assumptions or general power. The prior 95 Vienna scans are retrospective third-party data without record/sham assignment (SRCM-IV [6]); none are reused as confirmatory data. No new laboratory data, lab registration, collaboration or replication exists.

### 50.3 Open hypothesis and next decisive objective

H50: independent hardware calibration and actual acquisition under the frozen protocol; then demonstrate held-out differences after bounding alternative channels and develop relativistic dynamics if justified. First actionable milestone SRCM-51: recruit a qualified quantum-optics lab, specify controllable marker and record channel, establish q_R>0, perform pilot independent calibration and write signed lab-specific protocol before formal OSF registration. A large sample cannot overcome unidentified conventional decoherence. The nonexistence of the multiverse remains unproved.

### Formalization and reproduction

Declarations: `gate_requires_calibration`, `failure_of_gate`, `operational_equivalence`. Exact finite/common-denominator and abstract logic only. No Lean quantum operator theory, real-valued concentration theorem, or laboratory verification. See shared lean/SRCMV.lean and evidence/lean-axioms.txt; Lean 4.19.0. Run from packet root: `lean lean/SRCMV.lean`, `python experiments/protocol.py`, `python -m unittest discover -s tests -v`. The simulation is synthetic; protocol calibration is unexecuted.


## References

1. B. G. Englert, Fringe Visibility and Which-Way Information: An Inequality, Physical Review Letters 77, 2154 (1996), https://doi.org/10.1103/PhysRevLett.77.2154.
2. A. Bassi et al., Models of Wave-function Collapse, Underlying Theories, and Experimental Tests, Reviews of Modern Physics 85, 471 (2013), https://doi.org/10.1103/RevModPhys.85.471.
3. W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58, 13–30 (1963), https://doi.org/10.1080/01621459.1963.10500830.
4. R. Tumulka, A Relativistic GRW Flash Process With Interaction, https://arxiv.org/abs/2002.00482.
5. OSF, Registrations and Preregistrations, https://help.osf.io/article/330-welcome-to-registrations (accessed 2026-12-28).
6. I. Manoharan, SRCM-IV: Calibrated Experimental Designs, Real Interferometry and Conditional Model Exclusion, https://sci-layer.vercel.app/articles/single-reality-commit-model-iv (2026). Source https://github.com/ilakkmanoharan/ilak-conjectures/tree/c2200d35592dc3cbaf346af93a0f761d3212ace7/theory/SRCM-31-40-2026-12-27.
