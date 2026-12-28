---
title: "From Quantum Potentiality to Single Reality"
subtitle: "An information-theoretic actualization hypothesis, exact reductions, and tests of branching exclusion"
author: "Ilakkuvaselvi Manoharan"
date: "27 December 2026 • SRCM-2026-12-27 • v1.0"
geometry: margin=0.9in
fontsize: 11pt
documentclass: article
colorlinks: true
---

**Independent Researcher, Naperville, Illinois, USA.** ORCID: [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416).  
**Status:** Author-directed research preprint, not peer reviewed. Manuscript license: CC BY 4.0. AI assistance: ChatGPT helped develop mathematical models, write the manuscript, implement and run the formal certificates and tests. The initiating conceptual hypothesis is the author's. No independent human review or priority claim for standard results is asserted.

# Abstract

We investigate an original conceptual proposal: quantum alternatives describe temporary potentiality, while an interaction that establishes a physical record commits one actualized outcome rather than spawning multiple physically existing worlds. We distinguish three logically separate issues: prediction, local knowledge and global ontology. In finite weighted outcome spaces, a perfect positive-probability record determines a conditional point mass; the corresponding conditional Shannon entropy is zero. We establish that neither nontrivial probability support nor definite records entail multiple physical realizations, and conversely construct a countermodel in which every branch has a definite record while global uniqueness fails. An ideal reversible two-qubit measurement, its dephased counterpart and a visibility witness give an operational distinction between coherent evolution and actual nonunitary dephasing. A restricted independent-event commutation law constrains a future relativistic completion, and an idempotent transition system models logical commitment without asserting that nature is a computer. We report 19 Lean 4.19.0 kernel-checked declarations and exact finite checks. The substantive conclusion is conditional: quantum branching is ruled out only under independently justified global uniqueness. The hypothesis that physical interactions enforce such uniqueness is open. No cosmological multiverse is excluded.

# 1. Origin, scope and literature

The motivating observations are the double-slit experiment (a distribution of localized detections), the coin toss (two predictions, one landed result), and the intuition that information becomes definite when physically registered. We preserve the author's original language separately in ORIGINAL_THEORY.md. The original wording suggested that probability exists only during motion. The corrected research program distinguishes unresolved observables from physical motion: stationary quantum states can have nonzero measurement variance, and photons need not be brought to rest to be measured. A photon in vacuum has no rest frame. An unobserved landed coin can have an unknown outcome even if its classical state is fixed. A human witness is not required for detector-environment records.

The Born rule maps a prepared state and measurement to outcome probabilities [1]. Everett's relative-state interpretation treats quantum evolution as universal and gives branch-relative records [2]. Environment-induced decoherence suppresses accessible interference without by itself selecting one global outcome [3,4]. Dynamical collapse theories instead modify the evolution and can predict residual noise or heating [5]. No-signaling imposes restrictions on modifications of quantum dynamics [6]. Shannon's entropy [7] quantifies uncertainty, not an ontology count. The present paper is a structured investigation of these distinctions, not a claim to have discovered standard measurement identities or solved the measurement problem.

# 2. Numbered objectives and status

1. SRCM-01: finite conditional masses and entropy after perfect records — analytical theorem; numerator identities kernel checked.
2. SRCM-02: distinguish possible from realized — logical witness kernel checked.
3. SRCM-03: existence plus pairwise agreement implies unique realization — conditional theorem; physical agreement open.
4. SRCM-04: operational perfect-record criterion — decoder equality kernel checked; irreversible record event open.
5. SRCM-05: reversible record versus irreversible elimination — explicit counterexample; proposed physical mechanism open.
6. SRCM-06: Born calibration — binary normalization kernel checked; dynamical derivation open.
7. SRCM-07: relativistic consistency — independent coordinate commutation kernel checked; covariant completion open.
8. SRCM-08: experimental distinguishability — exact coherence witness kernel checked; new physical data absent.
9. SRCM-09: computational commitment — state-machine idempotence kernel checked; physical identification open.
10. SRCM-10: conditional branching exclusion and converse failure — kernel checked; unrestricted exclusion open.

# 3. Definitions and assumptions

Let $\Omega$ be a finite nonempty sample space, $w:\Omega\to\mathbb R_{\ge0}$ weights with $W=\sum_x w(x)>0$, and $p(x)=w(x)/W$. Let $X:\Omega\to A$ be an outcome and $R:\Omega\to B$ a record. Define a fibre $F_r=\{x:R(x)=r\}$, with mass $W_r=\sum_{x\in F_r}w(x)$. A perfect record admits a decoder $d:B\to A$ such that $d(R(x))=X(x)$ on the positive-weight support. We do not condition on a zero-mass fibre.

An ontology predicate $O(a)$ means that an outcome alternative is physically realized according to a proposed ontology. Its meaning is **not** defined by $p(a)>0$. Write $U(O)$ if there exists $a$ with $O(a)$ and all realized outcomes equal $a$. Let $B(O)$ mean two distinct outcomes are realized. Distinguish an observer-relative predicate $O_b(a)$ indexed by branch $b$ from an asserted global predicate $O(a)$. This simple representation covers distinct outcomes of a single measurement; exclusion at every event does not exclude unrelated or empirically identical worlds.

In the quantum model, $\rho$ is a positive trace-one operator on a finite-dimensional Hilbert space, $\{P_i\}$ mutually orthogonal projectors summing to identity, and $p_i=\mathrm{tr}(P_i\rho)$. Conditional state for $p_i>0$ is $P_i\rho P_i/p_i$ under ideal projective measurement. Nonselective channel $D(\rho)=\sum_i P_i\rho P_i$. These are standard operational rules, not assumptions that they physically delete worlds. We define a candidate actualization hypothesis separately: exactly one outcome occurs globally, and all other outcome alternatives are not independent physical realizations. A future physical theory must derive the hypothesis rather than postulate it as the desired conclusion.

# 4. SRCM-01: conditional certainty

**Lemma 1A (fibre restriction).** If $X(x)=d(r)$ on positive-weight $F_r$, then the joint mass of $R=r$ and $X=d(r)$ is $W_r$, and that with $X=a\ne d(r)$ is zero.

**Proof.** Every nonzero-weight summand in $F_r$ contributes to the first sum and none contributes to the second. All remaining summands are zero. Dividing by $W_r>0$ gives probabilities 1 and 0. The Lean implementation uses natural weights on an explicit sample list (multiplicity counts repeated entries); its sufficient premise is agreement on the full fibre, including zero-weight points. The analytical theorem is slightly more general. Rational probabilities follow by normalization.

**Corollary 1B (conditional entropy).** For a recorded fibre with positive mass, $H(X\mid R=r)=-\sum_a p(a\mid r)\log_2 p(a\mid r)=0$, adopting $0\log 0=0$. Averaging this over positive-mass records yields $H(X\mid R)=0$. Equivalently $I(X;R)=H(X)$ for perfect decoding. This real-log calculation is analytical; Lean verifies the weight identities, not a real-valued entropy library theorem.

**Counterexample 1C.** A classical fair coin hidden after landing has uncertainty $H=1$ bit for an uninformed observer, despite no continuing macroscopic motion being needed. A stationary qubit with Hamiltonian $H=0$ in state $|+\rangle$ gives Z outcomes each with probability 1/2 at all times. Thus motion is not necessary for probability.

# 5. SRCM-02 and SRCM-03: ontology versus support

**Theorem 2A (non-entailment).** The statement that at least two possible outcomes have positive probability does not logically imply $B(O)$.

**Proof.** Let $A=\{0,1\}$, both weights 1, and $O(a)$ hold exactly for $a=1$. Both probabilities equal 1/2 but only 1 is realized in this abstract model. This is a logical countermodel, not a hidden-variable reconstruction of arbitrary quantum experiments. In particular it does not evade contextuality or Bell constraints.

**Lemma 3A (unique existence criterion).** If $\exists a\ O(a)$ and for every $x,y$, $O(x)\land O(y)\Rightarrow x=y$, then $U(O)$.

**Proof.** Choose an existing realization $a$. Pairwise agreement makes every other realization equal to $a$. Conversely uniqueness implies pairwise agreement by transitivity. Lean checks both forward reasoning and the consequence of uniqueness. No quantum dynamics enters.

**Hypothesis 3B (physical uniqueness).** There exists an observer-independent ontology and a dynamics on it whose actual record-generating events satisfy existence and global pairwise agreement. The theory should define the state space, event law and probability calibration independently of that desired conclusion. The hypothesis remains open.

# 6. SRCM-04: operational records

**Lemma 4A.** Suppose $d\circ R=X$. If $R(s)=R(t)$ then $X(s)=X(t)$.

**Proof.** Apply $d$ to the equality. Hence distinct outcomes cannot have identical record values in an exactly decodable model.

Records can also be noisy. If the optimal decoder has error $\epsilon$, conditional certainty is no longer exact. For $m\ge2$ outcomes, Fano's inequality provides $H(X\mid R)\le h_2(\epsilon)+\epsilon\log_2(m-1)$ under a standard decoding setting. This known bound motivates a measurable reliability threshold; it does not assert physical collapse. A concrete research target is to derive an independently measurable criterion (e.g. redundancy, lifetime or thermodynamic cost) for deciding when a record must trigger any proposed irreversible dynamics. Perfect local decodability is not that criterion.

# 7. SRCM-05: reversible measurement and elimination

Let $S$ be a qubit and $A$ a record qubit initially $|0\rangle$. A controlled-NOT unitary sends $|x\rangle|r\rangle$ to $|x\rangle|x\oplus r\rangle$. It is its own inverse, and on a ready record it establishes $|x\rangle|x\rangle$.

**Lemma 5A.** For all Boolean $x,r$, applying the record map twice gives $(x,r)$, because $(r\oplus x)\oplus x=r$. Lean checks all four cases.

For coherent input $|+\rangle_S$, the entangled record state is
$$|\Phi\rangle=(|00\rangle+|11\rangle)/\sqrt2.$$
A nonselective irreversible projective collapse yields
$$\rho_D=(|00\rangle\langle00|+|11\rangle\langle11|)/2.$$
The two states give identical computational-basis readings and each subsystem has the same maximally mixed reduced state. They differ globally: undo the unitary. The first returns $|+\rangle|0\rangle$; the second returns an equal mixture of $|0\rangle|0\rangle$ and $|1\rangle|0\rangle$. Measuring $S$ in the X basis gives probability 1 versus 1/2 for the plus result.

**Counterexample 5B.** Information can be recorded and later uncomputed in a controlled microscopic reversible circuit. Therefore defining collapse solely as physical interaction or readable record overpredicts irreversible effects. A conjectured trigger must distinguish such interactions from irreversible actualization. Decoherence reduced states cannot establish global deletion on their own.

# 8. SRCM-06: Born consistency

For real integer amplitudes $a,b$ with $a^2+b^2>0$, normalize the input by $\sqrt{a^2+b^2}$. The Hadamard outcomes have
$$p_+=\frac{(a+b)^2}{2(a^2+b^2)},\qquad
p_-=\frac{(a-b)^2}{2(a^2+b^2)}.$$
**Lemma 6A.** Both probabilities are nonnegative and sum to 1, since $(a+b)^2+(a-b)^2=2(a^2+b^2)$. Lean proves the integer polynomial identity for arbitrary signed integer inputs; denominator positivity and real normalization are analytical corollaries. The experiment enumerates all nonzero integer pairs in $[-20,20]^2$ with exact rational arithmetic. This tests a restricted case, not an independent derivation of the Born rule.

A candidate actualization kernel for ideal projective measurements is $K(i\mid\rho)=\mathrm{tr}(P_i\rho)$ followed by the standard normalized conditional update, for positive probabilities. Taking this as a stochastic law recovers operational predictions by construction. Derivation from deeper physical dynamics, measurement generalization to instruments and continuous variables, energy conservation and Hilbert-space compositional consistency remain open.

# 9. SRCM-07: relativistic and causal constraints

Consider independent event operations on a product state $S=A\times B$: $F(a,b)=(f(a),b)$ and $G(a,b)=(a,g(b))$.

**Lemma 7A (restricted order independence).** $F(G(a,b))=G(F(a,b))=(f(a),g(b))$. Lean verifies this for arbitrary types and functions. It demonstrates the exact condition for two independent coordinate updates, not Lorentz covariance; physical systems can be entangled.

A quantum analog is local trace-preserving processing $\mathcal E_A$ on $A$. For an observable $M_B$ on $B$, the dual map obeys $\mathcal E_A^*(I_A)=I_A$. Therefore
$$\mathrm{tr}[(I\otimes M_B)(\mathcal E_A\otimes I)(\rho)]
=\mathrm{tr}[(I\otimes M_B)\rho].$$
This standard argument depends on linear trace-preserving operations. A speculative collapse must not allow controllable superluminal signals; a nonlinear selective update must be distinguished from its unconditional ensemble. A local causal-order model needs order-independent spacelike joint laws, a covariant event/intensity measure, compatibility with quantum field theory and conserved quantities. No global preferred time slice may be silently introduced. These are constraints and open obligations, not a proved relativistic collapse theory. For a spacetime-specific follow-on we propose a covariant stochastic instrument on regions with commutation at spacelike separation and compatible restrictions on nested regions.

# 10. SRCM-08: discriminating experiment

Represent the post-undo system state by
$$\rho_c=\tfrac12\begin{pmatrix}1&c\\c&1\end{pmatrix},\qquad 0\le c\le1.$$
For a plus projector $P_+=\tfrac12\begin{pmatrix}1&1\\1&1\end{pmatrix}$, $p_+(c)=\mathrm{tr}(P_+\rho_c)=(1+c)/2$. The Z measurement distribution is uniform independently of $c$. Lean checks the exact integer matrix numerators for $c=1$ versus $c=0$; they give equal diagonal statistics and distinct X numerators, 4 and 2, with common measurement denominator 4.

**Proposition 8A (contrast).** For two hypotheses predicting $c_1,c_0$ in the same apparatus, their binary total variation distance is $|c_1-c_0|/2$. With independent trials, an estimate $\hat p$ can distinguish prespecified probabilities separated by $\Delta>0$ using a midpoint threshold and error bounded by $\exp(-N\Delta^2/2)$ on either hypothesis (Hoeffding's inequality with threshold distance $\Delta/2$). This is a sufficient, conservative bound, not a guarantee under drift or correlated data.

Proposed protocol: (1) prepare $|+\rangle|0\rangle$; (2) apply CNOT; (3) vary a record interaction or delay; (4) undo CNOT; (5) measure X; (6) estimate apparatus-only visibility using sham/control channels; (7) pre-register the extra collapse strength, error bars and predicted contrast. A conditional model $c=e^{-\lambda\tau}$ with $\lambda\ge0$ parameterizes extra dephasing; it is not a derived law. Require independent calibration of ordinary environmental decoherence. For $N=1000$ and ideal contrast $\Delta=0.5$, the stated bound is $e^{-125}$; real device errors can dominate. The experiment here is numerical only. If two ontologies predict identical distributions for all available operations, no statistical decision based on those records can distinguish them. An observed additional dephasing would not by itself establish single-world ontology without alternative explanations and independent tests.

# 11. SRCM-09: commitment state machine

Define state $s\in\{\mathrm{pending}\}\cup\{\mathrm{committed}(a):a\in A\}$. Define $C_x(\mathrm{pending})=\mathrm{committed}(x)$ and $C_x(\mathrm{committed}(y))=\mathrm{committed}(y)$. Then $C_x^2=C_x$ by cases and commitment is stable under later attempts. Both laws are kernel checked.

This is a useful abstraction of the author's rendering/recording analogy: possible outcomes need not be independently instantiated by an abstract program. Its single-assignment property is imposed by the transition rule. Nature has not been shown to implement that rule, nor to be a simulation. A new physical measurement may legitimately have a different outcome, so stability attaches to a single event's record, not all future states.

# 12. SRCM-10: exact scope of branching exclusion

**Theorem 10A (conditional exclusion).** Given a global realized-outcome predicate $O$ and $U(O)$, $B(O)$ is false.

**Proof.** If $O(x),O(y)$ and $x\ne y$, use the unique realization $a$ to get $x=a=y$, contradicting distinctness.

**Theorem 10B (failure of converse inference from local records).** Even if every branch has a definite perfectly decodable record, global uniqueness need not hold.

**Proof.** Take branches $b\in\{0,1\}$, branch record and outcome both $b$, and global realization predicate true for both values. Each branch has a definite record. If global uniqueness held, true and false would be equal. Contradiction. Lean checks this concrete countermodel without postulating a multiverse.

Together, 10A and 10B identify the decisive missing premise: not the ability to measure a specific result, but the independent physical derivation of global uniqueness. No conclusion about cosmological or empirically identical multiverses follows.

# 13. Formal evidence and reproducibility

The companion file lean/SRCM.lean imports only Std; version 4.19.0 (6caaee842e94). It contains 19 named theorem declarations and prints the axiom dependencies of every theorem. All compile successfully; the only dependencies reported are the standard Lean axioms propext and Quot.sound, or none. No custom axioms or proof placeholders occur. The exact verifier output, toolchain hash, initial warning and test outputs are in evidence/. Theorems include:

- 01: mass_eq_of_agree, perfect_record_mass, excluded_record_mass, zero_mass;
- 02/03/10: support_not_ontology, single_excludes_distinct, single_of_existence_pairwise, local_definite_not_global;
- 04: same_record_same_outcome;
- 05: encode_twice, exact_record;
- 06: interference_identity;
- 07: independent_commute;
- 08: same_z, different_x, coherent_x, dephased_x;
- 09: commit_idempotent, commit_stable.

These are exact discrete supporting results, not a formal model of a complete quantum field theory, real entropy, or stochastic collapse. Independently reproducible commands (from packet root):

    lean lean/SRCM.lean
    python3 experiments/srcm_experiment.py
    python3 -m unittest discover -s tests -v
    sha256sum -c SHA256SUMS

Use the pinned toolchain in lean/lean-toolchain (or an equivalent Lean binary) and Python 3. The exact finite experiment checks 60 positive record fibres, 4 realization masks, 4 reversible records, 1680 amplitude pairs, 64 independent orderings, 21 visibility values and 6 commitment cases: 1839 cases. These are deterministic checks, not independent physical measurements.

# 14. Open research program

The next decisive objective, SRCM-11, is to specify and justify an operational actualization trigger with a quantitative law distinct from ordinary decoherence. Break it into SRCM-11A (define record redundancy and persistence with noisy instruments); 11B (derive instrument-compatible stochastic rates with Born calibration); 11C (prove ensemble no-signaling and local commutation); 11D (predict coherence loss beyond calibrated environmental noise); 11E (fit or bound parameters using publicly available experimental data without assuming ontology); 11F (identify which independently justified dynamics imply global uniqueness). Failure to derive a trigger, or evidence for preserved coherence in regimes where the model predicts loss, would require rejection or revision of that model.

# References

1. M. Born, “Zur Quantenmechanik der Stoßvorgänge,” Z. Phys. 37, 863–867 (1926). DOI: 10.1007/BF01397477. See also IBM Quantum Learning, *Quantum information*, https://quantum.cloud.ibm.com/learning/en/courses/basics-of-quantum-information/single-systems/quantum-information.
2. H. Everett III, "Relative State" Formulation of Quantum Mechanics, Rev. Mod. Phys. 29, 454 (1957). DOI: 10.1103/RevModPhys.29.454.
3. W. H. Zurek, Decoherence, einselection, and the quantum origins of the classical, Rev. Mod. Phys. 75, 715 (2003). DOI: 10.1103/RevModPhys.75.715.
4. Stanford Encyclopedia of Philosophy, *The Role of Decoherence in Quantum Mechanics*, https://plato.stanford.edu/entries/qm-decoherence/; *Many-Worlds Interpretation of Quantum Mechanics*, https://plato.stanford.edu/entries/qm-manyworlds/.
5. A. Bassi et al., Models of wave-function collapse, underlying theories, and experimental tests, Rev. Mod. Phys. 85, 471 (2013). DOI: 10.1103/RevModPhys.85.471.
6. C. Simon, V. Bužek, N. Gisin, No-signaling condition and quantum dynamics, Phys. Rev. Lett. 87, 170405 (2001). DOI: 10.1103/PhysRevLett.87.170405; arXiv:quant-ph/0102125.
7. C. E. Shannon, A Mathematical Theory of Communication, Bell Syst. Tech. J. 27, 379–423, 623–656 (1948).
8. W. Hoeffding, Probability inequalities for sums of bounded random variables, JASA 58, 13–30 (1963). DOI: 10.1080/01621459.1963.10500830.
9. M. A. Nielsen and I. L. Chuang, *Quantum Computation and Quantum Information*, Cambridge University Press (2010).
