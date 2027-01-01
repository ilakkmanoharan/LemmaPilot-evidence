---
title: "Anisotropic action fluctuations and exceptional-history budgets for Wilson survival paths"
author: "Ilakkuvaselvi Manoharan; Independent Researcher, Naperville, Illinois, USA; ORCID 0009-0008-8073-5416; AI-assisted research"
date: "31 December 2026 | WAF-01 v0.1 | conditional finite-volume research"
---

**Research ID:** W6-D1.R3.H13T-I-NEUTRAL-ANCHOR.WSB-01.R04.H03.WAF-01. One integrated reduction/hypothesis/proof batch. Finite SU(2) Wilson one-link and conditional probability results; original surviving transfer joint law, uniform physical exponential moment, reference moments, neutral contraction and continuum mass gap remain OPEN. No independent scientific or manuscript-specific author review recorded.

# Abstract
The exact tilted-action variance formula of WSB-01 converts quadratic likelihood cost into free-energy curvature. We derive a directional SU(2) Hessian estimate with radial order r^-2 and transverse order r^-1 by Haar integration by parts. It is uniform along a high-field extrapolation segment and yields an explicit angular fluctuation envelope. We also prove the global optimum of the one-link quadratic likelihood over bounded fields is attained at opposed maximal-strength fields, with exact cost Z(3b)/Z(b) ≤ exp(2b). This improves crude exceptional-tail budgets. A tail-integral criterion incorporates exceptional histories, and a predictable-budget version of the squared-Doob path identity handles a growing number of steps. Reference defect moments imply a uniform expected cap overlap, but the passage to innovation Gram contraction needs an actual compatible regeneration/minorization or another proven accumulation theorem. We isolate these physical obligations, not claim a solution.

# 1. Objective and exact setting
R04.H03 requests a cutoff-uniform bound on E_ν B, where B is the conditional quadratic likelihood cost (or an envelope) on the actual selected-reference anchor-defect history law. If V is the integrated tilted-action variance, B=exp(V), not V. In WSB-01 the mixture law ν=α⊗γ is obtained from a specified endpoint-first finite transfer bridge with endpoint/mark-measurable survival; the original W6-E1 joint law must still be identified or justified as that coupling. A different observation, boundary gauge, survival event or reference law changes the target. For a multi-link block that is not a product conditional, one-link estimates must be composed through a justified common-prefix law or replaced by a genuine block estimate; an arbitrary Gibbs scan does not equal Wilson transfer.

In a common gauge frame, h,k∈R^4 are actual frozen SU(2) Wilson fields, h=βΣ staples, with ‖h‖,‖k‖≤b=βm (m=2(d−1)). Normalized Haar on SU(2) is uniform probability on S³. Set f_h(u)=exp(h·u)/Z(‖h‖), F(h)=log Z(‖h‖), d=h−k, a_t=k+t d, 0≤t≤2. The WSB-01 identity is
$$V=F(2h−k)+F(k)−2F(h)=∫₀² min(t,2−t) Var_{f_{a_t}}(d·U) dt,   B=exp(V)=∫ f_h²/f_k.$$
The integral weights have mass one. In particular the extrapolation t>1 must be controlled.

# 2. R01 — Actual anisotropic tilted curvature
**R01.H01 (analytic theorem).** Let r=‖a‖>0, e=a/r, T=e·U, X=1−T. The density of X∈[0,2] under f_a is proportional to exp(−rx) sqrt(x(2−x)). For integer m≥0, integrate the derivative of x^(m+3/2)(2−x)^(1/2) exp(−rx) over [0,2]. Boundary terms vanish, derivative integrable including its square-root singularity at 2. The derivative identity gives
$$r E[X^(m+1)] = (m+3/2) E[X^m] − (1/2) E[X^(m+1)/(2−X)].$$
The last term is nonnegative and finite. Taking m=0,1 gives E X≤3/(2r) and E X²≤15/(4r²). Axial rotational symmetry makes the covariance block diagonal, and for a unit v perpendicular to e,
$$Var(T)=Var(X)≤15/(4r²),   E[(v·U)²]=E[1−T²]/3≤1/r.$$
(The latter uses 1−T²=X(2−X)≤2X.) Thus for any d, with d_parallel=d·e and d_perp=d−d_parallel e,
$$Var_{f_a}(d·U)≤ (15/4)d_parallel²/r² + ‖d_perp‖²/r.   (1)$$
At r=0 the isotropic covariance is I/4; globally variance≤‖d‖². The bound is gauge compatible under a common orthogonal frame, not under independently chosen arbitrary rotations.

**R01.H02 (analytic theorem, all extrapolated t on a shell).** Let R=min_{t∈[0,2]} ‖a_t‖>0. In Euclidean four-space define W=‖h∧k‖²=‖h‖²‖k‖²−(h·k)². Since a_t∧d=k∧h, for each t, ‖d_perp(t)‖²=W/‖a_t‖². Integrating (1) against the triangular weight yields
$$V≤ (15/4)‖h−k‖²/R² + W/R³.   (2)$$
This is an explicit anisotropic action-fluctuation estimate, not an oscillation estimate. If R≥cb, c>0, and δ=‖h/‖h‖−k/‖k‖‖² (nonzero fields), then W≤b⁴ δ since 1−cos²θ≤2(1−cosθ). Thus
$$V≤15/c²+bδ/c³.   (3)$$
A sufficient segment condition is a common unit anchor e with e·k≥cb and e·(2h−k)≥cb, by affine interpolation on [0,2]. Equation (2) may be materially sharper than (3) when the radial difference is small. It covers genuinely varying radii, and tangential difference of order sqrt(b) with high r. No claim about the probability of the shell under survival is made.

# 3. R02 — Optimal all-field fallback and weighted exceptions
**R02.H01 (analytic theorem, sharp global optimum).** For b≥0, write r=‖h‖, s=‖k‖. The radial function φ(r)=log Z(r) is convex on R, even and nondecreasing on [0,∞): its second derivative is the tilted axial variance. For r,s≤b, use ‖2h−k‖≤2r+s and monotonicity:
$$V≤φ(2r+s)+φ(s)−2φ(r)≤φ(2r+b)+φ(b)−2φ(r).$$
The last expression is nondecreasing in r because its derivative is 2[φ′(2r+b)−φ′(r)]≥0. The maximum is r=b:
$$sup_{‖h‖,‖k‖≤b} ∫ f_h²/f_k = Z(3b)/Z(b) ≤ exp(2b).   (4)$$
Equality in the supremum is attained at h=−k, ‖h‖=‖k‖=b, admissible in the opposed Wilson configurations of RLB-01/GAR-01. For the upper bound use exp(3b T)≤exp(2b)exp(b T) pointwise. At b=0 cost=1. For large b the RLB radial bounds imply the matching lower bound c₀ exp(2b), c₀>0. This improves the crude all-field fallback of WSB-01 and proves the sharp exponential scale, not a uniform worst-history estimate. For a product of ℓ such actual single-link costs, the global envelope is exp(2Σ b_i); for conditional histories use each justified link comparison, not an unjustified factorization of a Gibbs block.

**R02.H02 (analytic weighted-tail theorem).** Let G be the histories on which the justified cost envelope B is at most exp(Y) with Y≥0 (e.g. the sum of (2) over ℓ compared one-link costs). On E=Gᶜ use the fallback exp(2Σ b_i) for those same link costs. If uniformly in cutoff
$$ν(G∩{Y>t})≤A exp(−(1+ε)t), t≥0;   ν(E) exp(2Σ b_i)≤J,$$
where ε>0, then integration of the exponential tail gives
$$∫ B dν≤1+A/ε+J.   (5)$$
Indeed E[exp(Y)1_G]=ν(G)+∫₀∞exp(t)ν(G∩{Y>t})dt. The same formula with Y a genuine block cost holds if a separately justified E envelope is used. More generally for differing random b_i require ∫_E exp(2Σ b_i)dν≤J. For (3), a deterministic bound for radial terms and exponential tails of the sum of b_i δ_i/c_i³ with exponent >1 suffice; the actual required coefficient matters.

A bound on E_ν V alone is not enough: give V=n on a ν-mass n^-2 event and V=0 otherwise. Then E V=1/n but E exp(V)≥exp(n)/n²→∞. Nor does an unconditional Wilson tail suffice for arbitrary survival: if S selects precisely the rare bad histories, conditioning multiplies their mass by 1/Pr(S). The actual survivor law must supply (5) or a stronger weighted criterion; this is a concrete remaining physical estimate, not its proof. For one ordinary reference/survivor projected defect comparison WSB-01 yields 1+χ²≤∫ B dν if the actual common observation kernels and mixture law are identified. This result allows exceptional histories but does not throw them away.

# 4. R03 — Accumulated squared-Doob survival cost
**R03.H01 (analytic path result).** On positive-survival prefixes let actual normalized surviving conditional density p_j=l_j h_{j+1}/h_j and reference g_j, with R_j=∫p_j²/g_j≥1 and Qhat_j=(p_j²/g_j)/R_j finite on the relevant prefixes. WSB-01 gives 1+χ²(path)=E_Qhat Π R_j. If the actual reference kernel is g_j and f_j is an unconditioned selected continuation density with p_j≤L_j f_j, L_j≥1, then R_j≤L_j²∫f_j²/g_j. In the genuine one-link Wilson comparison (1)–(4) control the last integral; L_j accounts for survival distortion, not an assumption of its absence. More general conditional link comparisons are permitted only with an actual disintegration. Set A_j≥log R_j, for example 2 log L_j+V_j, and let F_j be the prefix before the j-th transition (A_j prefix-measurable). For a finite length n, include initial randomness F₀. If E_Qhat exp(A₀)≤exp(η₀) and E_Qhat[exp(A_j)|F_{j−1}]≤exp(η_j) for deterministic η_j≥0, then
$$1+χ²(path)≤E_Qhat exp(Σ A_j)≤exp(Σ η_j).   (6)$$
This follows by the tower property from the last factor backward since all previous factors are F_{j−1}-measurable. A uniform bound on Ση_j suffices even with cutoff-dependent n. Per-step conditional versions of (5) including the distortion L_j and exceptional contribution yield such budgets only if their logs are summable; a constant >1 per step with unbounded n does not suffice. Infinite R_j or zero-survival branches: zero-survival prefixes receive no surviving mass, but lack of absolute continuity at positive prefixes is a distinct obstruction; do not silently assign finite costs. Endpoint-only survival with a postselection interior block can use (5) directly without (6). Do not equate ν and Qhat or infer (6) from a one-time unconditional ν-bound. For correlated costs, even bounded individual E R_j does not imply uniform E ΠR_j (the same rare exceptional atom can dominate every factor).

**R03.H02 (analytic conditional consequence).** Let μ be the original reference defect law and μ_S its selected law. If 1+χ²(μ_S‖μ)≤L and E_μ X²≤M₂ uniformly for X=b(D₁+D₂), then by Cauchy–Schwarz
$$E_{μ_S} X ≤ sqrt(L M₂).$$
Use A>sqrt(L M₂) and b≥max(1,A). Markov gives μ_S(X≤A)≥1−sqrt(L M₂)/A. The prior compatible common-cap lemma then yields expected local overlap at least c_A[1−sqrt(L M₂)/A], where c_A>0 is its cutoff-independent cap constant. This is a positive local overlap only if reference moment and original gauge/observation/coupling premises hold. A uniform expected overlap does not imply a global operator minorization.

# 5. R04 — Precise bridge to innovation Gram contraction
**R04.H01 (analytic conditional Gram theorem).** For a stationary actual block kernel K with invariant probability π, suppose a common probability ν₀ and constant 0<ε≤1 satisfy K(x,dy)≥εν₀(dy) for π-almost every x. For 0<ε<1, write K=εν₀+(1−ε)R where R is Markov. On π-centered f∈L²(π), the variance of Kf equals (1−ε)² Var_π(Rf) and Jensen plus πK=π gives
$$‖Kf‖²_{L²(π)}≤(1−ε)²∫ R f² dπ≤(1−ε)‖f‖²_{L²(π)}.$$
For ε=1 K is constant and centered action is zero. Thus κ=sqrt(1−ε)<1. For innovation observables f,g in the actual centered space, the Cauchy–Schwarz cross term satisfies |⟨f,Kg⟩|≤κ‖f‖‖g‖. Consequently
$$‖f‖²+‖g‖²−2 Re⟨f,Kg⟩≥(1−κ)(‖f‖²+‖g‖²).   (7)$$
In coefficient coordinates with Gram norm G this gives the corresponding normalized two-block Gram lower margin (on the quotient by null vectors), or a Schur margin 1−κ² for the cross operator. A stationary actual neutral-block kernel and the common-component condition, or an appropriate alternative L² estimate, are extra premises. The expected local cap overlap in R03.H02 does not establish them. This is an explicit route to W6-E1, not a claim about the project's original physical Gram operator.

# 6. Verification and remaining physical gate
Seven Lean scalar/finite-sum certificates address the integration-by-parts scalar recurrence, chord geometry, ratio budget, norm-deficit rate, weighted Bellman step, rare-atom cost and Gram margin. The analytic Haar integral, variance, probability and operator arguments are not Lean-formalized; a separate exact kernel receipt records actual status. Exact rational regressions exercise synthetic finite distributions and algebra; numerical SU(2) quadrature checks actual one-link formulas at finite parameters, not continuum or original joint-law samples. No novelty claim about classical exponential family calculus or Markov minorization is made.

**OPEN R04.H03 physical:** prove that the actual selected/reference joint histories obey uniform (5), including exceptional b-dependent events and all common transport/observation conditions; if working with growing in-scan paths establish (6) for their squared-Doob law with real distortion and summable budgets. Prove M₂ for the original reference scaled defect, and construct or prove the actual block-level common component/neutral L² accumulation. Without those, no unrestricted uniform likelihood, W6-E1 Gram contraction or mass gap is established.

# References
K. G. Wilson, Phys. Rev. D 10 (1974) 2445-2459, doi:10.1103/PhysRevD.10.2445. K. G. Wilson finite one-link conditional context; A. D. Kennedy and B. J. Pendleton, Phys. Lett. B 156 (1985) 393-399, doi:10.1016/0370-2693(85)91632-6. Predecessors SPP-01 #154, RLB-01 #159, GAR-01 #163, WSB-01 #167, YangMillsResearch: https://github.com/ilakkmanoharan/YangMillsResearch/pull/167 (exact head b16565fa0f3bd81152797b14d5787367a027dc40). Standard Haar symmetry, conditional expectation, convexity and Cauchy–Schwarz proofs used above.
