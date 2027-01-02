# Single-Reality Commit Model II: Operational Records, Reversibility, and the Limits of Ontological Inference

Research ID SRCM-11-20-2026-12-27. Revision 1.0.

Ilakkuvaselvi Manoharan — Independent Researcher; ORCID 0009-0008-8073-5416. 2026-12-27; version 1.0. CC BY 4.0 manuscript. AI-assisted research draft; not peer reviewed. The author's conceptual motivation and research questions were supplied by the author; ChatGPT assisted extensively with mathematical development, counterexamples, literature research, Lean coding, testing and drafting. No independent human review or laboratory measurements are represented.

## Abstract
This second-stage investigation replaces the motion-dependent probability premise with operational record formation and tests the strong claim that recorded outcomes establish a unique reality. Ten modules cover phase-damping triggers, stationary-state counterexamples, coherent reversal, information, causal constraints, redundant records, separating histories, observational equivalence, calibrated statistical discrimination, and conditional model-class exclusion. Exact Lean verification covers 28 restricted statements; 18,026 synthetic checks support arithmetic and finite-model reproducibility. We derive explicit limits on inference and identify independently testable obligations, rather than claim a proof of single reality or the nonexistence of a multiverse.

## Research objectives and dependency graph
11 -> 13 -> 19 -> 20 (extra damping and test); 12 -> 11 (stationary counterexample); 14 -> 16 -> 17 (record correctness, redundancy, separation); 15 -> 17/20 (causal prerequisites); 17 -> 18 -> 20 (ontology identification limits). H11–H20 are stated and scoped in the individual modules. The verified statements are finite or abstract mathematical supports; no hypothesis about a physical collapse law is assumed as a theorem. Omit claims of novelty for known elementary results.

## Background and motivating revision
A landed coin can be uncertain to an uninformed observer and a stationary quantum state can give random outcomes when measured in an incompatible basis. A detector interaction may destroy accessible interference, but conditional certainty, reduced density matrices and ontological uniqueness are logically distinct. Decoherence and quantum Darwinism describe correlations and accessible stable records; standard quantum mechanics also permits coherent reversal under ideal conditions. The decisive empirical problem is additional, independently calibrated, irreversible damping beyond ordinary unitary system-environment dynamics. No cosmological multiverse claim is entailed.

## SRCM-11 — Operational actualization trigger and calibrated phase damping
**Question.** Can a record-formation threshold be turned into an independent dynamical prediction rather than a restatement of definite outcomes?

**Definitions.** Let \(\rho\) be a positive trace-one qubit density operator, \(Z=\mathrm{diag}(1,-1)\), and define the dimensionless exposure \(A(t)=\int_0^t a(s)\,ds\), with measurable rate \(a\geq0\) in inverse seconds. A threshold indicator is \(T(t)=1\{A(t)\geq\theta\}\), \(\theta>0\). Exposure is a candidate physical quantity, not an established observable; possible inputs include independently calibrated record distinguishability and persistence. Define the channel
\[
 \Phi_c(\rho)=\tfrac{1+c}{2}\rho+\tfrac{1-c}{2}Z\rho Z,\quad 0\le c\le1.
\]
A candidate extra damping law is \(c=e^{-\lambda A}\) for dimensionless \(\lambda\ge0\). When exposure is duration instead, rate \(\lambda\) has units s\(^{-1}\).

**Reduction and proof (11A–C).** Monotone exposure implies threshold persistence, and at most one first-hit index exists in discrete time. Proof: transitivity of order gives persistence; if two first hits differ, the earlier contradicts minimality of the later. The continuous analogue is only asserted when an infimum is attained (e.g. continuous A and nonempty finite-time hit set). A convex combination of unitary conjugations is completely positive and trace preserving (CPTP), since Kraus operators are \(\sqrt{(1+c)/2}I\), \(\sqrt{(1-c)/2}Z\), whose adjoint squares sum to I. Diagonal entries stay fixed, off-diagonals multiply by c. Hence \(\Phi_d\Phi_c=\Phi_{dc}\); positive exposures add in the exponential law. This can be implemented without an ontological stochastic selection. Lean checks the exact integer numerator of \(p\rho+qZ\rho Z\), with denominator p+q, where p,q are nonnegative and p+q positive. This is an abstraction of real-entry density matrices, not a kernel proof of complete positivity or real exponential identities.

**Counterexample and hypothesis (11D).** A conventional uncontrolled environment can produce exactly the same reduced map. A purported trigger that predicts immediate total damping at the first copying operation is falsified by successful controlled inverse operations (module 13). Hypothesis H11: find independent record exposure whose *additional* phase damping is nonzero after matched control and cannot be absorbed by an environmental nuisance parameter. This requires instrument-level outcomes and a covariant law, not just a reduced channel. The irreversible-selection mechanism remains open.

**Formal evidence.** In SRCMAdvanced.lean:

- `threshold_persists`
- `threshold_first_unique`
- `phaseMix_trace`
- `phaseMix_population`
- `phaseMix_two_step`

 This module has 2,256 exact synthetic checks. See packet audit; no physical observation.


## SRCM-12 — Stationary quantum states and measurement uncertainty
**Question.** Is motion necessary for quantum probability? No, in standard quantum mechanics.

**Definitions.** Consider an abstract spin qubit (no position or velocity is used). Let \(H=\operatorname{diag}(E_0,E_1)\) with real energies and \(\rho=|0\rangle\langle0|\). Stationary means \(\rho(t)=\rho\) under the Hamiltonian evolution, not that all particles have zero kinetic energy. The other observable X has projectors \(P_\pm=(I\pm X)/2\).

**Theorem (12A–B).** Since H and rho commute, \(e^{-iHt/\hbar}\rho e^{iHt/\hbar}=\rho\) for all t: diagonal evolution changes the state vector only by a global phase. Born probabilities \(\operatorname{Tr}(P_+\rho)=\operatorname{Tr}(P_-\rho)=1/2\) are independent of t. The operator measurement is not jointly sharp with Z, even though the state is stationary. Thus stationary density evolution and nontrivial measurement probability coexist. Lean checks the diagonal commutator for every integer energy pair and the exact trace numerator of P+ for rho; the analytic extension to arbitrary real energies uses the same diagonal identity.

**Counterexample (12C).** A classical stopped coin can be unknown to someone who has not read its record, so probability as epistemic uncertainty does not require physical motion either. Conversely, a moving object can have a well-defined recorded position at a fixed time. Photon detection records an event, not a massive particle literally coming to rest. The distinction is between information conditioned on a record and the physical state. H12 (revised): probability changes with measurement context and accessible information, not motion as such. The original universal motion premise is rejected; the record-centered hypothesis survives as a different, testable proposition.

**Formal evidence.** In SRCMAdvanced.lean:

- `stationary_commutator_zero`
- `stationary_X_uncertain`

 This module has 121 exact synthetic checks. See packet audit; no physical observation.


## SRCM-13 — Reversible recording versus irreversible selection
**Question.** Can a perfect record be created while retaining quantum coherence?

**Model.** Prepare system S and apparatus A in \(|+\rangle|0\rangle\); ideal controlled-NOT U maps this state to \((|00\rangle+|11\rangle)/\sqrt2\). On computational basis states U maps \((x,y)\mapsto(x,y\oplus x)\). The apparatus is perfectly correlated with S in the Z basis. An observer who reads only Z obtains the same joint outcomes as in the classical mixture \(\rho_m=(|00\rangle\langle00|+|11\rangle\langle11|)/2\).

**Theorem (13A–B).** U is its own inverse: XOR by x twice restores y. As a permutation of basis coordinates U preserves norm and is unitary. Undo U and measure X on S. For the coherent joint state, the outcome + has probability one. For the mixture, undo U gives equal weights to |00> and |10>; either gives 1/2 under X. The probability difference is 1/2, despite identical initial Z readout statistics. In the exact-integer Lean representation, amplitude tuples have a common normalization \(1/\sqrt{N}\); the X+ numerator is \((a+c)^2+(b+d)^2\) over \(2N\). Verified involution, norm identity, and the two explicit numerator comparisons recover these ideal predictions.

**Reduction (13C).** A partially dephased state has coherences \(c/2\) and after undo yields P(+)=(1+c)/2. Thus a calibrated reversal experiment directly estimates residual coherence, but does not distinguish two models with the same c. It falsifies specified irreversible dynamics if c remains above the model bound. H13: identify a controllable condition that changes recovered coherence after ordinary noise is held fixed. A record read by a human is not necessary in the model. Real apparatus, phase noise and record leakage are open; no quantum lab data were acquired.

**Formal evidence.** In SRCMAdvanced.lean:

- `cnot_involution`
- `cnot_preserves_norm`
- `coherent_recovery`
- `collapsed_recovery`

 This module has 2,401 exact synthetic checks. See packet audit; no physical observation.


## SRCM-14 — Record information, error and conditional entropy
**Question.** Does information recording necessarily eliminate all uncertainty or lower global entropy?

**Definitions.** Let X,R be binary random variables predicting an outcome and record, with joint probabilities p_ij. Decode by Xhat=R. Then error q=p_01+p_10. Let H denote Shannon entropy in bits, \(h_2(q)=-q\log_2 q-(1-q)\log_2(1-q)\), with 0 log 0=0.

**Theorem (14A–B).** Total mass splits into correct and incorrect mass. A zero error implies both nonnegative off-diagonal cells vanish. With positive total mass, X=R almost surely. Let E be the error bit, X=R XOR E. By bijection conditional on R, \(H(X\mid R)=H(E\mid R)\le H(E)=h_2(q)\). The inequality follows from concavity of h2 (or nonnegativity of mutual information). Thus the information recovered satisfies \(I(X;R)\ge H(X)-h_2(q)\). This is the binary Fano bound; it is known, not a claim of novelty. Lean verifies the finite mass split and exact zero-error consequence, not logarithms or Jensen's inequality. A zero error is a record-level prediction; other observables may remain uncertain.

**Counterexample (14C).** A pure entangled two-qubit state has global von Neumann entropy zero but reduced subsystem entropy one bit. The branch-conditioned classical uncertainty of Z becomes zero without a global entropy decrease. An irreversible physical reset may export information to an environment, but mere copying need not. H14: quantify record-conditioned uncertainty, thermodynamic costs and independent residual coherence separately. Do not identify Shannon, von Neumann and thermodynamic entropies without a specified operational map.

**Formal evidence.** In SRCMAdvanced.lean:

- `correct_error_partition`
- `perfect_error_cells`
- `perfect_correct`

 This module has 625 exact synthetic checks. See packet audit; no physical observation.


## SRCM-15 — Causal record instruments and local marginal conservation
**Question.** What conditions make candidate actualization events compatible with relativistic causal order?

**Definitions.** In a finite bipartite model, A and B are factors, and a nonselective local instrument at B has Kraus operators K_j with \(\sum_jK_j^\dagger K_j=I_B\). A local A observable M is measured without receiving B's outcome.

**Theorem (15A).** The nonselective B operation preserves A's marginal:
\[
\sum_j\operatorname{Tr}[(M\otimes I)(I\otimes K_j)\rho(I\otimes K_j^\dagger)]
=\operatorname{Tr}[(M\otimes I)\rho].
\]
By cyclicity of trace, the left side becomes the trace with \(M\otimes\sum_jK_j^\dagger K_j\). This is no-signaling for nonselective local operations, not Bell locality. In the finite weighted analogue every joint mass is split into local outcomes; total remote mass remains unchanged. Lean checks that identity.

**Theorem (15B).** For commuting operations f,g on the same state type, replacing adjacent fg by gf inside an arbitrary preceding/following composition does not affect the final result. Direct substitution proves this; a finite chain of such swaps preserves it. Disjoint tensor-factor instruments commute, including unnormalized outcome maps, because \((A\otimes I)(I\otimes B)=A\otimes B\). Events sharing degrees of freedom need not commute: reset-to-zero and bit flip are a Boolean counterexample. Lean checks the contextual commutation and counterexample.

**H15 (open).** Construct region-indexed completely positive instruments on an appropriate local algebra, covariant under spacetime symmetries, with causal factorization, compatible selective probabilities, normalization, continuum control and a dynamically justified record-trigger law. The finite theorem does not prove Lorentz invariance, collapse covariance or spacelike hidden-variable locality. Fewster–Verch's local measurement framework is relevant prior art, not an SRCM solution.

**Formal evidence.** In SRCMAdvanced.lean:

- `local_marginal_conserved`
- `commute_in_context`
- `overlapping_operations_not_commuting`

 This module has 2,401 exact synthetic checks. See packet audit; no physical observation.


## SRCM-16 — Redundant records and macroscopic reliability
**Question.** When do multiple records stabilize a common observed outcome?

**Definitions.** Let n copies encode bit X; a majority decoder outputs one exactly when more than n/2 records are one. Suppose at most b copies differ from X, with 2b<n.

**Theorem (16A).** If X=1, at least n-b>n/2 ones remain. If X=0, at most b<n/2 ones occur. Hence majority recovers X regardless of correlations, provided the deterministic budget holds. Lean proves both inequalities for arbitrary natural n,b. The same model with a shared failure gives n zero records when X=1: the majority decoder fails for every positive n.

**Theorem (16B).** Under independent identically distributed bit errors of probability p<1/2 and odd n, majority failure is
\[
B_n(p)=\sum_{k=(n+1)/2}^{n}{n\choose k}p^k(1-p)^{n-k}.
\]
This follows from partition into independent error masks. Hoeffding bounds it by \(\exp[-2n(1/2-p)^2]\). Under fully correlated errors (all copies flip with the same Bernoulli bit) the failure is p irrespective of n. These are distinct joint laws with identical per-copy error probabilities. The exact regression verifies selected binomial tails and deterministic budgets; the continuous concentration inequality is cited, not Lean-formalized here.

**H16 (open).** Establish an experimentally calibrated dependency model for environmental fragments, bounding the probability of too many errors under realistic correlated noise. Record redundancy can establish robust shared information conditional on a history, not how many histories exist. Quantum Darwinism provides the relevant background; no collapse threshold follows from copy count alone.

**Formal evidence.** In SRCMAdvanced.lean:

- `majority_correct_true`
- `majority_correct_false`
- `correlated_error_persists`

 This module has 6,175 exact synthetic checks. See packet audit; no physical observation.


## SRCM-17 — Separating records and global history uniqueness
**Question.** Under what exact premises do definite records imply a unique compatible history?

**Definitions.** Let H be a space of candidate complete histories, and \(r_n:H\to R_n\) be all specified observations. A target record family t has compatible set \(C_t=\{h: r_n(h)=t_n\ \forall n\}\). Separation means any two distinct histories are distinguished by at least one r_n.

**Theorem (17A).** Under separation, any two h,g in C_t have identical records, so h=g by the contrapositive of separation. If C_t is nonempty it therefore has exactly one member. Lean verifies the pairwise uniqueness with common record codomain, for all indices and arbitrary types. The analytic statement for heterogeneous R_n follows by using the dependent product. This is an identification theorem, not an existence or ontological axiom.

**Counterexample (17B).** Set H={0,1}^2 and r_n(x,y)=x for every n. Both (1,0) and (1,1) match t_n=1 and differ. Perfect records can fail to separate hidden alternatives. Also, each finite initial record segment may be compatible while the infinite set is empty: take H=positive integers, r_n(h)=1 if h>n, target all ones. Every finite prefix has a history, but no integer exceeds every n. Compactness or a consistent projective extension is necessary to secure existence; the finite example does not supply it.

**H17 (open).** Identify physical histories and a sufficiently rich covariant record algebra, prove separation and existence of a global compatible history, and separately justify why every physically realized history must match the same target. The last premise is not a consequence of local conditional certainty and is central to any single-reality ontology.

**Formal evidence.** In SRCMAdvanced.lean:

- `separating_records_unique`
- `hidden_extension_nonunique`

 This module has 16 exact synthetic checks. See packet audit; no physical observation.


## SRCM-18 — Observable equivalence of branched and single-outcome models
**Question.** Which observations can distinguish branch multiplicity from a one-outcome stochastic description?

**Definitions.** Let a finite observable sample set O carry probability p(o). Introduce an unobservable label b in a finite set and any conditional probabilities q(b|o). Define joint distribution \(p'(o,b)=p(o)q(b|o)\). Compare p and p' after projection onto O.

**Theorem (18A).** For every event E contained in O, \(\sum_{o\in E,b}p'(o,b)=\sum_{o\in E}p(o)\), by normalization of q. Thus no test that reads only o can distinguish these observational laws, even if one includes latent labels. The Lean lemma splits a nonnegative integer event mass a+b into two latent labels while preserving event mass, and verifies the elementary consequence of equality of observable laws. Iterating the split gives arbitrary finite refinements. Normalization to probabilities divides by common total mass when positive.

**Counterexample and restriction (18B).** Branch-local certainty is not global uniqueness: two distinct hidden labels can share every accessible record. This simple probability construction does not reconstruct Everettian quantum dynamics; it only proves an observational non-identifiability principle. Everett's relative-state model uses a universal state and unitary dynamics, so a physically meaningful comparison requires full operational predictions, including coherent reversal when feasible. H18: specify an SRCM dynamics and a target alternative whose *observable* distribution differs. If their full accessible distributions agree, no decision rule based on those observations can discriminate them, regardless of ontological preference. No result here shows Many-Worlds true or false.

**Formal evidence.** In SRCMAdvanced.lean:

- `latent_split_mass`
- `identical_observable_test`

 This module has 200 exact synthetic checks. See packet audit; no physical observation.


## SRCM-19 — Calibrated visibility and statistical model discrimination
**Question.** How can residual phase damping be bounded independently of ordinary visibility?

**Design.** In each matched, randomized control and record-reversal arm, repeat N trials. Measure plus frequencies \(\hat p_0,\hat p_1\); define \(\hat c_i=2\hat p_i-1\). For independent trials within each arm, Hoeffding gives \(\Pr(|\hat p_i-p_i|>\epsilon_i)\le2e^{-2N_i\epsilon_i^2}\). Choose \(\epsilon_i=\sqrt{\log(4/\alpha)/(2N_i)}\). Union bound gives simultaneous coverage at least 1-alpha for both p_i. Thus radii for c_i are 2 epsilon_i; add separately justified systematic calibration bounds, not fitted from the result.

**Theorem (19A–B).** If \(c_i\in[L_i,U_i]\), then calibrated excess visibility loss \(\Delta=c_0-c_1\in[L_0-U_1,U_0-L_1]\), by interval subtraction. For positive \(L_0\), normalized loss \(d=1-c_1/c_0\) has an upper bound \(1-L_1/U_0\) if \(L_1\ge0\), and lower bound \(1-U_1/L_0\) if \(U_1\ge0\). Intersect with physical [0,1] only under the modeled damping assumption. The Lean theorem proves interval subtraction exactly on an integer common-denominator grid and incompatibility of disjoint intervals. It does not verify concentration, ratio bounds or experimental assumptions.

**Illustration (not observations).** For N0=N1=100000, alpha=.05, p uncertainty sqrt(log(80)/200000) about .00468, c uncertainty .00936. For c0=.90, c1=.89 and no systematics, Delta is about [-.00872,.02872]. It fails to establish a nonzero excess and cannot certify loss below 1%. More repetitions or cleaner calibration are needed. If \(c_1/c_0=e^{-\lambda\tau}\), the rate bound is \(-\log(1-d_{max})/\tau\) only if \(d_{max}<1\), positive calibrated c0 and tau>0. H19: collect pre-registered data and show model identifiability against environmental noise, checking drift and correlations. Synthetic exact cases establish arithmetic only.

**Formal evidence.** In SRCMAdvanced.lean:

- `incompatible_intervals`
- `calibration_difference_bound`

 This module has 2,500 exact synthetic checks. See packet audit; no physical observation.


## SRCM-20 — Conditional exclusion and limits of global ontology inference
**Question.** What is the strongest valid exclusion theorem obtainable from the preceding reductions?

**Definitions.** For a specified model class M with admissibility A and scalar observable prediction f(m), suppose all admissible m imply \(f(m)\ge L\); a calibrated experiment yields \(f(m)\le U\) at stated coverage. Assume U<L.

**Theorem (20A).** No admissible m can satisfy both bounds, since transitivity would give L<=U. Lean proves this for arbitrary model type and integer scaled bounds. With a random confidence interval, this is a conditional exclusion at controlled error probability, not logical certainty about the underlying world. The exact proof does not extend to models not satisfying the lower bound.

**Reduction (20B).** A global single-reality conclusion needs (i) a fully specified physical dynamics, (ii) evidence that its distinct predictions succeed while incompatible dynamics fail, (iii) a non-circular link from the dynamics to ontology, (iv) existence of complete consistent records, and (v) separation and shared-record premises from 17. Module 18 constructs alternative latent labels producing equal observable predictions. Even if a proposed irreversible collapse model is falsified, neither that nor a successful fit proves that all multiverse hypotheses are false. Cosmological multiverses (e.g. causally disconnected regions) are distinct from quantum branches.

**Hypothesis H20 (open).** Derive independently testable, physically motivated premises that exclude every member of an explicitly specified alternative class, with causal consistency and quantitative constraints. Do not insert global uniqueness as an axiom merely to infer it. The general multiverse exclusion claim does not follow; this is a rigorous conditional model-class exclusion and a countermodel to unconstrained ontological inference. Next research: SRCM-21, identifiability of additional dephasing under independently bounded noise with a covariant record instrument.

**Formal evidence.** In SRCMAdvanced.lean:

- `bounded_class_exclusion`
- `ontology_not_identified`

 This module has 1,331 exact synthetic checks. See packet audit; no physical observation.

## Reproducibility and verification scope
Pinned toolchain: Lean 4.19.0 (Std); execute `lean lean/SRCMAdvanced.lean` from the research packet. Each named declaration has a corresponding `#print axioms` in the checked source. Standard Lean axioms propext, Quot.sound and Classical.choice only; no added postulates, sorry or admit. Run `python experiments/check_models.py` and `python tests/test_models.py`. All finite tests are exact synthetic checks, not physical data. The complete project has 28 checked declarations and 18,026 exact test cases. Analytical continuous/operator-statistical results are written proofs or cited standard results; no claim of end-to-end continuum formalization.

## References
1. Ilakkuvaselvi Manoharan, *From Quantum Potentiality to Single Reality*, v1.0, Zenodo (2026), <https://doi.org/10.5281/zenodo.25704142> (parent program).
2. W. H. Zurek, *Decoherence, einselection, and the quantum origins of the classical*, Rev. Mod. Phys. 75, 715 (2003), <https://doi.org/10.1103/RevModPhys.75.715>.
3. B.-G. Englert, *Fringe Visibility and Which-Way Information: An Inequality*, Phys. Rev. Lett. 77, 2154 (1996), <https://doi.org/10.1103/PhysRevLett.77.2154>.
4. A. Bassi et al., *Models of wave-function collapse, underlying theories, and experimental tests*, Rev. Mod. Phys. 85, 471 (2013), <https://doi.org/10.1103/RevModPhys.85.471>.
5. H. Everett III, *Relative State Formulation of Quantum Mechanics*, Rev. Mod. Phys. 29, 454 (1957), <https://doi.org/10.1103/RevModPhys.29.454>.
6. C. J. Fewster and R. Verch, *Quantum fields and local measurements*, <https://arxiv.org/abs/1810.06512>.
7. W. H. Zurek, *Quantum Darwinism*, <https://arxiv.org/abs/0903.5082>.
8. W. Hoeffding, *Probability inequalities for sums of bounded random variables*, JASA 58, 13–30 (1963), <https://doi.org/10.1080/01621459.1963.10500830>.
