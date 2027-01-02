---
title: "CSBAD-04D | Dynamical Quantum Information Recovery"
author: "Ilakkuvaselvi Manoharan, Independent Researcher (ORCID 0009-0008-8073-5416)"
date: "2026-12-28 | Version 0.1 | Research-stage preprint draft"
geometry: margin=0.9in
fontsize: 11pt
---

# Abstract

We connect evolving causal-graph accessibility to a finite-dimensional erasure channel and derive exact optimal entanglement fidelity and worst-case trace-distance recovery for the specified channel. Its complementary channel retains the missing input conditional on erasure. A second globally lossy description gives the same exterior statistics. The distinction between inaccessible information and irreversible loss is therefore relative to available registers and independently justified dynamics. This is not a semiclassical black-hole channel derivation.

# 1. Dynamical accessibility and questions

Q1: How can evolving geometry control the receiver's accessible quantum outputs? Q2: What recovery error is unavoidable? Q3: Can the accessible statistics certify global destruction?

Fix finite routes r in a causal graph, independently sampled with weights $w_r\geq0$, $\sum_r w_r=1$. A route is accessible at a specified observation if an input-independent predicate $A_t(r)$ says its endpoint reaches the detector region under the schedule and deadline. Its value is obtained from graph reachability, e.g. in CSBAD-03D by the exact budget test with a time-dependent sum of transfer radii. Define $p_t=\sum_{r:A_t(r)=0}w_r$. This is an assumed routing/loss model. The geometry supplies the accessibility predicate, not the quantum dynamics or weights. For a nested increasing family of accessible route sets and fixed weights, p is nonincreasing; for shrinking sets it is nondecreasing. No monotonicity is implied for arbitrary changing slices or future detector boundaries. Distinguish finite-time escape from the event horizon defined relative to future infinity.

# 2. An exact quantum channel

On $d$-dimensional logical Hilbert space, $d\geq2$, enlarge receiver B and environment E by orthogonal erasure flags $|e\rangle$. At each observation p=$p_t$, define an isometry

$$V_p|\psi\rangle=\sqrt{1-p}|\psi\rangle_B|e\rangle_E+
\sqrt p|e\rangle_B|\psi\rangle_E.$$

The cross terms vanish in inner products because flags are orthogonal to the logical space; $V_p^\dagger V_p=I$. Tracing E gives the flagged erasure channel

$$\mathcal N_p(\rho)=(1-p)\rho\oplus p|e\rangle\langle e|,$$

and tracing B gives its complementary channel

$$\mathcal N_p^c(\rho)=p\rho\oplus (1-p)|e\rangle\langle e|.$$

The linear extension places a factor Tr(rho) on each constant flag block. These are CPTP from the isometry. With full BE access, decoding by the adjoint on its image (and an arbitrary fixed state on its orthogonal complement) exactly reconstructs the input. The inaccessible branch is not destroyed in this model.

# 3. Optimal single-use recovery bound

Let $\mathcal R$ be any CPTP decoder from the flagged space to the original d-dimensional space, with no access to E. Conditional on erasure it outputs a fixed state $\sigma$; otherwise it applies some channel $\Lambda$ to the logical block. Thus decoded channel is $(1-p)\Lambda+p\operatorname{Tr}(\cdot)\sigma$.

For a maximally entangled input $|\Phi_d\rangle=d^{-1/2}\sum_i|i,i\rangle$, define entanglement fidelity as the squared overlap with that state. On the erasure branch the joint reference/decoded state is $I/d\otimes\sigma$, with overlap $1/d^2$ because $\langle\Phi|I\otimes\sigma|\Phi\rangle=\operatorname{Tr}\sigma/d$. The success branch overlap is at most one. Hence

$$\max_{\mathcal R} F_e(\mathcal R\circ\mathcal N_p) = 1-p+p/d^2.$$

Equality follows by choosing identity on the logical block; any fixed filler on the flag attains this fidelity. The optimal average is not a statement about arbitrary codes or multi-use channel capacity.

Stronger, define the unassisted worst-case single-state error

$$\epsilon_*=\inf_{\mathcal R}\sup_\rho \tfrac12\|\mathcal R\mathcal N_p(\rho)-\rho\|_1.$$

For basis states $|i\rangle$, the decoded probability of the correct basis outcome is at most $(1-p)+p\langle i|\sigma|i\rangle$. Their average is at most $(1-p)+p/d$, so at least one basis state has error under that projective test at least $p(1-1/d)$. Quantum trace distance is at least any measurement-probability difference. Conversely use identity on success and $I/d$ for the erasure branch; for each rho, the distance is $pD(\rho,I/d)\leq p(1-1/d)$, since the bound holds for pure states by eigenvalues and extends by convexity. Therefore the exact minimax result is

$$\epsilon_*=p(1-1/d).$$

This is a state trace-distance criterion, not the diamond-norm or entanglement-assisted minimax error. For orthogonal pure inputs, exterior trace distance after the erasure channel equals $1-p$. This immediately gives the weaker lower bound $p/2$ by data processing and the triangle inequality on a recovered orthogonal pair. Both bounds are consequences of the given channel, not universal bounds on quantum gravity. For d=2 and p=0.4, optimal entanglement fidelity is 0.70 and optimal worst-case state error 0.20.

# 4. Dynamical composition and inaccessible versus irreversible loss

For $p_1<1$ and $p_2\geq p_1$, a second erasure that acts only on the surviving logical block with probability $q=(p_2-p_1)/(1-p_1)$ gives net probability $p_1+(1-p_1)q=p_2$. Composition is completely positive and trace preserving; p=1 is absorbing in this exterior-only model. When p decreases, no exterior-only postprocessing can restore the lost distinguishability for orthogonal input states; extra access or fresh correlated information is required. This does not violate global unitarity in the isometric model, where the environment can carry the missing state. For a given changing graph schedule, a family of snapshots $V_{p_t}$ need not itself be a consistent physical time evolution; the composition result is conditional on the stated erasure dynamics.

Now compare two full declared-output processes. Model A is $\rho\mapsto V_p\rho V_p^\dagger$. Model B applies to A the additional complete replacer on E, $\mathcal D_E(\xi)=\operatorname{Tr}(\xi)\tau_E$ for fixed state $\tau_E$. Both give exactly the same B channel, since tracing E after any trace-preserving operation on E leaves B unchanged. More strongly, in B the joint declared output is $\mathcal N_p(\rho)\otimes\tau_E$, so the lower bound in section 3 applies even to joint decoding. For p>0, no perfect reconstruction of an arbitrary input is possible in this declared-output model; for A it is. B's erased branch may be recoverable from a larger inaccessible dilation, since every finite-dimensional CPTP channel admits a Stinespring dilation. Thus this comparison proves observational nonidentifiability and model-relative irreversibility, not absolute destruction of quantum information.

# 5. Proposed validation

Encode known quantum test inputs, include basis and superposition states or entangled reference pairs. Independently characterize a physical routing schedule and predeclare accessible/erased branch weights; use a channel tomography or entanglement-fidelity estimate with disturbance controls and finite-sample uncertainty. Compare decoder performance using only B with using B and an instrumented E register, checking whether the environment enables recovery. A genuinely evolving spacetime experiment would additionally need a justified quantum field-to-channel reduction, operationally defined observers, radiation and environmental access, and geometric validation. The toy erasure model is not a claim that horizons have exactly these channels.

# 6. Evidence and open hypotheses

3,481 synthetic assertions check explicit isometry/complement matrices at d=2..6 and p=0..1 in 0.05 steps, random seeded density matrices, orthogonal-pair trace distance, reference fidelity, and finite graph-derived access counts. Nine Lean statements verify integer-scaled probability/count identities and abstract recovery-inequality arithmetic, not matrix positivity or general quantum-channel theory. The analytic quantum proofs are not kernel-verified.

H04D.1: Construct the actual quantum field/channel map for a curved, evolving geometry, not independent ideal routing. H04D.2: Prove recoverability bounds for physically justified non-erasure channels, possibly via complementary-channel information disturbance and energy constraints. H04D.3: Establish independent operational evidence that distinguishes global storage from candidate nonunitary dynamics across all accessible channels and realistic error. All remain open.

# References

- C. H. Bennett, D. P. DiVincenzo and J. A. Smolin, Capacities of Quantum Erasure Channels, Phys. Rev. Lett. 78, 3217 (1997), https://doi.org/10.1103/PhysRevLett.78.3217.
- D. Kretschmann, D. Schlingemann and R. F. Werner, The Information-Disturbance Tradeoff and the Continuity of Stinespring's Representation, https://arxiv.org/abs/quant-ph/0605009.
- J. Watrous, The Theory of Quantum Information, Cambridge University Press (2018).
- I. Manoharan, CSBAD-04C (2026), https://sci-layer.vercel.app/articles/csbad-04c-dynamic-escape-horizons-information-recovery.

# Verification, provenance and license

Ilakkuvaselvi Manoharan originated and directed the research questions; ChatGPT developed mathematical models, derivations, code, Lean supporting formalizations, experiments and manuscript. No independent human derivation or review of the particular new draft is attested; no physical observations or claim of black-hole information deletion. Standard quantum channel results are not represented as original discoveries. Proposed manuscript license CC BY 4.0; no DOI or peer-review claim. Re-run tests/verify.sh with Lean 4.19.0 and Python/NumPy.
