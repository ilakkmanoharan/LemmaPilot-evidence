---
title: "CSBAD-04C: Dynamic Escape Boundaries, Null-Shell Horizons and Information Recovery"
author: "Ilakkuvaselvi Manoharan, Independent Researcher"
date: "2026-12-27 | Version 1.0 | CSBAD-04C | ORCID 0009-0008-8073-5416"
---

# Abstract

A time-dependent directed escape graph has an exact backward threshold determined by future capacity, including a same-prefix counterexample to local horizon identification. In a thin-shell ingoing Vaidya model a genuine event horizon extends into the flat region, and positive-radius backward evolution obeys a Gronwall stability estimate. In a quantum two-register example global reversible storage and erasure give identical exterior states but differ in global distinguishability. Eighteen restricted Lean statements and 17,332 synthetic checks pass. The global continuum and quantum arguments are analytic, not kernel-verified or evidence of black-hole deletion.

# 1. Questions and discrete model

Q04C.1: Can an escape boundary be determined by dynamics rather than chosen as a static cut? Q04C.2: How sensitive is a relativistic horizon generator to future mass evolution? Q04C.3: When can an observation distinguish inaccessible information from information destruction?

Define a finite future schedule of nonnegative capacities $v_1,\ldots,v_n$. At state r, the next step may choose any integer s between r and r+v_i. Escape at the terminal time means attaining r >= R, where R is the designated escape surface. Define $C=\sum_i v_i$. Path induction gives endpoint q <= r+C, and choosing every maximal step attains r+C. Thus escape is equivalent to R <= r+C, or r >= max(0,R-C). This is the time-indexed backward viability threshold, not an imposed static boundary. A trapped state cannot enter an escaping state after a permitted step, by concatenation or subtracting the first capacity. Appending nonnegative capacity weakly enlarges escape; schedules (1,1,0) and (1,1,1) have identical two-step prefixes but differ in escape from r=0 to R=3. Thus finite-prefix observations need not determine terminal accessibility. The graph terminal escape surface remains prescribed; it is not asymptotic null infinity.

# 2. Physical benchmark: thin-shell collapse

In geometrized units G=c=1, take the ingoing Vaidya metric

$$ds^2=-(1-2m(v)/r)dv^2+2dv\,dr+r^2 d\Omega^2.$$

The radial outgoing null generator in the positive radius region solves

$$\frac{dr}{dv}=\frac{1}{2}(1-2m(v)/r).$$

Consider an ideal spherical null shell at v=0, flat interior for v<0 and Schwarzschild exterior with mass M>0 for v>=0. The stationary event horizon in the final vacuum is r=2M. The pre-shell outgoing ray meeting this boundary solves dr/dv=1/2, yielding

$$r_E(v)=2M+v/2,\qquad -4M\leq v\leq0.$$

At v=-4M it originates at the center and at v=0 matches r=2M. Earlier flat events for which an outgoing ray reaches the shell at radius >2M can escape to future null infinity; rays reaching it at radius <2M cannot. At equality the generator separates the two. This uses the global future Schwarzschild condition plus the standard causal structure of its exterior, not only the local field equations. The geometry near an early flat event is the same in a universe in which no shell later arrives, yet their escape futures differ. Thus local curvature cannot identify every event horizon. The ideal shell is distributional; no smooth Einstein initial-value construction is claimed. The exact doubled integer matching, slope and origin are Lean checked; spacetime inference itself is analytical.

# 3. Stability in a specified radial domain

For smooth nonnegative mass histories m and m_tilde bounded by Mstar, let two solutions of the outgoing radial equation remain at radii at least rstar>0 on a finite interval of duration T with provided terminal values r_T and r_tilde_T. The radial right-hand side F satisfies

$$|F(m,r)-F(\tilde m,\tilde r)|\leq L|r-\tilde r|+|m-\tilde m|/r_*,\qquad L=M_*/r_*^2.$$

This follows by subtracting m/r terms, adding and subtracting m/r_tilde, and using both radii lower bounds. Backward integrating the ODE difference and applying the integral Gronwall inequality gives

$$|r(v)-\tilde r(v)|\leq e^{LT}\left(|r_T-\tilde r_T|+\frac{1}{r_*}\int|m-\tilde m|dv\right).$$

The integral covers the backward interval; using full T gives a uniform bound. This is conditional on existence and staying away from the center, not a convergence theorem for global event horizons under arbitrary perturbations. If F along the solution has time derivative bounded K and the numerical sequence remains in the domain, each backward Euler step has local defect at most Kh^2/2, via integrating the derivative bound. The global error is bounded by $(Kh^2/2)\sum_{j=0}^{N-1}(1+Lh)^j$, which is O(h) on fixed T. This exact recursive estimate uses an imposed smoothness/domain condition. Synthetic smooth ramp m(v)=v^2(3-2v), v in [0,1], final r(1)=2, gave a high-resolution RK4 reference r(0)=1.7531892173. Backward Euler errors were 0.0151369 at 16 steps and 0.000472433 at 512, approximately first-order. The RK4 reference is numerical, not exact. It is not an observational simulation of an astrophysical object.

# 4. Information access versus destruction

Let input bit b be encoded into orthogonal two-qubit basis states $|0b\rangle$ by a reversible embedding from an input register with a fixed ancilla. The observer controls only A (first qubit). Partial trace over B gives the same exterior density operator $|0\rangle\langle0|$ for either b. Prior equal probabilities imply no exterior decision can exceed one-half success. A global measurement of B recovers b perfectly. Compare a channel that resets B to 0 (with an environmental record possible); both inputs now share the same output AB, but exterior A remains indistinguishable from the reversible case. Thus exterior observation alone cannot distinguish these two hypotheses. Reset of a reduced description is not a demonstration of nonunitarity of its full environment; we use the word destruction only for loss of recoverability in the specified accessible output.

For equal priors the Holevo-Helstrom success probability for states rho0,rho1 is one-half times (1+D), where $D=\|\rho_0-\rho_1\|_1/2$. For the two full reversible output basis states D=1; for their identical reduced outputs D=0. For classical binary detector event probabilities p and q, total variation equals |p-q|, and the best decision probability is

$$P_{\mathrm{succ}}=\frac{1+|p-q|}{2}.$$

Proof: assigning the event to the first hypothesis and its complement to the second gives (p+1-q)/2; the opposite assignment gives (q+1-p)/2, and constant rules yield 1/2. With integer counts on a common denominator D, the maximal numerator is D+|P-Q|; this count version is Lean checked. Example symmetric readout error e in [0,1/2] gives full-register success 1-e while exterior identical distributions give 1/2. Arbitrary quantum channels/trace norm are analytic context and not formally checked.

# 5. Research obligations and evidence

H04C.1 (open): derive an intrinsic graph boundary converging to a dynamical event horizon relative to actual asymptotic null infinity, including near-center singularities. H04C.2 (open): model a specific unitary semiclassical black-hole channel and operational recovery test that includes radiation and environmental records. H04C.3 (open): derive measurable distinguishability between a proposed new boundary mechanism and known GR/quantum channels with calibrated errors and realistic observations. Observational equivalence on a restricted channel precludes claims of destruction; nothing here supports a universal garbage collector.

The Lean file `lean/CSBAD04C.lean` contains eighteen kernel-checked named results: path bounds, maximal endpoint, escape characterization, dynamic threshold/closure, future capacity, counterexample, thin-shell matching algebra, finite basis encoding/collision/inaccessibility, and detector count identities. Graph expansion checked 6,050 schedule/state/threshold cases, shell algebra 860, binary detectors 10,415, numerical reference consistency one and Euler six, total 17,332. The Gronwall and continuum identity proofs and full quantum arguments are analytical only.

# 6. References

1. I. Booth and J. Martin, On the proximity of black hole horizons: lessons from Vaidya, Physical Review D 82, 124046 (2010), https://arxiv.org/abs/1007.1642.
2. I. Ben-Dov, Outer Trapped Surfaces in Vaidya Spacetimes, Physical Review D 75, 064007 (2007), https://arxiv.org/abs/gr-qc/0611057.
3. J. Watrous, The Theory of Quantum Information, Cambridge University Press (2018), chapter 3, https://jhwatrous.github.io/books-and-courses.html.


# Provenance, license and reproducibility

Research program: CSBAD (Computational Spacetime and Biological Agent Dynamics). Ilakkuvaselvi Manoharan originated the conceptual questions and directed the research. ChatGPT GPT-6.2 performed substantial mathematical/model development, literature search, Lean implementation, synthetic testing and drafting of this sequel. No independent human derivations, laboratory results, expert review or originality of the standard background identities is asserted. Sole named author: Ilakkuvaselvi Manoharan, independent researcher, ORCID 0009-0008-8073-5416. Manuscript CC BY 4.0; no DOI assigned to this sequel at release. The preceding CSBAD-B is a distinct preprint at https://sci-layer.vercel.app/articles/csbad-b-causal-lattice-information-cuts-conservative-transport. Run `LEAN=/path/to/lean bash tests/verify.sh` from the packet root with Lean 4.19.0, Python 3 and standard libraries. See `evidence/FINAL_CHECKS.log`, `LEAN_AUDIT.md`, `REDUCTIONS.md`, and `SHA256SUMS`. The final audit and synthetic tests are not peer review or physical evidence. This is a research-stage benchmark, not a proof of simulation ontology.
