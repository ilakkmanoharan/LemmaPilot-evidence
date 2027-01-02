# YM-53B.6f–j / YM-54–55 — action-budget refinement, physical coarse transfer and time-axis reconstruction
Ilakkuvaselvi Manoharan / LemmaPilot · Dec 24, 2026 (Chicago) · AI-assisted research draft

**Status.** A uniform fine-defect estimate is proved analytically for the actual finite-cutoff interacting Wilson transfer, using a *new, finer endpoint partition*. A two-sided kernel comparison reduces the physical gap to the microscopic spectral gap of an exact finite label kernel, without a tile-count penalty or a conditional rare-field hypothesis. The price is very fine, volume-dependent labels. Uniform mixing of these labels (including collective modes) is not proved, and the result does not establish variance retention for the earlier beta^(-1/2) charts. Additional exact center/neutral mode tests and a conditional Euclidean time-axis reconstruction theorem isolate remaining obligations. Not a proof of the Clay problem.

## 1. Actual interacting finite-cutoff uniform fine loss (YM-53B.6a, refined interface)

At a finite spatial lattice with J positively oriented links, let X=G^J, rho a finite-dimensional faithful unitary representation, normalized Haar lambda, V(g)=1-ReTr rho(g)/dim(rho), beta>0. Use the positive symmetric Wilson transfer from the preceding reports:
    T(x,y)=W(x)^(1/2) K(x,y) W(y)^(1/2),
    K(x,y)=integral_{gauge group} exp[-beta sum_i V(x_i (u.y)_i^(-1))] du.
W is the **actual** positive spatial plaquette Boltzmann factor. One may omit gauge averaging when working in the corresponding full temporal-gauge auxiliary transfer; here we use the gauge-projected transfer and its positive Markov extension to all slice variables. Its positive ground state h, normalized in L2(lambda), and eigenvalue lambda0 give pi=h² lambda and P(x,dy)=T(x,y)h(y)/(lambda0 h(x)) lambda(dy). By symmetry and the ground equation P is stationary, reversible, self-adjoint and positive; the auxiliary non-invariant sectors killed by the gauge projection do not affect the physical gap. This analysis is at finite cutoff, not a derivation of the continuum ground state.

**Action-budget labels.** For any fixed eta>0 choose positive-Haar product cells C_z with
    beta sum_i diam_{d_R}(C_{z_i}) <= eta,                         (1)
where d_R(u,v)=||rho(u)-rho(v)||_op. For example choose a finite Borel partition of each compact group factor of diameter <= eta/(beta J), discarding null cells; arbitrary labels of null sets are irrelevant. If beta J is small one may still require at least two positive-mass cells to define a nontrivial coarse centered space. These are refinements of the old charts if necessary. The diameter budget depends on J and beta, but eta is common. It is O(1/(beta J)) per link in the equal-budget construction, much finer than beta^(-1/2). No claim of efficient state count or a physical coarse graining.

For x,x' in the same product cell and arbitrary y,u, telescoping the normalized trace (|Tr A|/dim <= ||A||_op) yields
    |beta sum_i [V(x_i (u.y)_i^(-1))-V(x'_i (u.y)_i^(-1))]| <= eta.
Thus e^(-eta) <= K(x,y)/K(x',y) <= e^eta; integration over gauge transformations preserves these inequalities. Define
    N(x)=integral K(x,y) W(y)^(1/2) h(y) lambda(dy)
        = lambda0 h(x)/W(x)^(1/2).
The same ratio bounds hold for N. The spatial W(x) and ground-state tilt cancel in the conditional transition row:
    P(x,dy)= K(x,y) W(y)^(1/2) h(y)/N(x) lambda(dy).
Consequently with d=e^(-2 eta),
    P(x,dy) >= d P(x',dy)       whenever Z(x)=Z(x').               (2)
This is independent of arbitrary spatial plaquette strengths, J, beta and the Perron eigenvalue, provided (1) holds. No good-field cutoff or approximation of W or h is used. The same comparison holds for P^b, b>=1 by integration, and for the *whole forward history* of the stationary Markov slice process since its law after X_1 uses a common continuation. This is not an assertion about additional non-Markov fine temporal link variables in arbitrary boundary-conditioned cylinders.

Let E be conditional expectation onto Z(X_0) in stationary L2(pi), Q=I-E. For Y=X_b (or any forward history starting at step 1), (2) implies posterior domination
    law(X_0 | Z=z,Y) >= d law(X_0 | Z=z)                          (3)
almost surely: the likelihood for each x dominates d times its conditional-prior average. This follows from the joint-measure inequality, without density regularity for infinite histories. The variational formula Var(f)=inf_c integral |f-c|² then gives
    E Var(f(X_0)|Y,Z) >= d E Var(f(X_0)|Z)=d||Qf||².               (4)
It continues to hold when Y is a statistic of that history. For the stationary two-sided Markov exterior consisting of past and future, given X_0 the past and future have independent row laws; reversibility makes their first transitions P. Hence their product comparison gives d² instead of d. The domination holds for all L² observables, including those supported on rare sets. It permits histories revealing the own endpoint label; it does not claim variance retention for arbitrary additional conditions on X_0. For the earlier larger cells the total budget can grow like J sqrt(beta); (4) would then degenerate. Refining E reduces ||Qf||, so (4) does not imply the old original-scale estimate.

## 2. Two-sided energy comparison — physical coarse gap without assuming commutation (YM-53B.6b,d)

In density with respect to pi, p_b(x,y)=p_b(y,x). Apply (2) first in x and then by symmetry in y, average over each endpoint's label fiber, and obtain
    p_b(x,y) >= theta p_{c,b}(Z(x),Z(y)), theta=d²=e^(-4 eta).    (5)
Here p_{c,b} is the density of E P^b E relative to pi_Z: specifically the conditional average of p_b over the two independent pi-fibers. The kernel of E P^b E acts on the full auxiliary space by resampling within the output label. Thus P^b=theta E P^b E+(1-theta) R_b with R_b a stationary reversible Markov operator (no need for R_b to be positive semidefinite). Equivalently the Dirichlet forms, for all f, satisfy
    L_b(f)=<f,(I-P^b)f>
       >= theta <f,(I-E P^b E)f>
       = theta (||Q f||² + <Ef,(I-P_{c,b})Ef>).                   (6)
This proves uniform within-label *physical energy* loss A=theta and the fine/coarse combination in one step. Positivity of P and P_{c,b} and centering yield for nontrivial label space, writing B_b=1-||P_{c,b}||_0, g_b=1-||P^b||_0,
    theta B_b <= g_b <= B_b.                                     (7)
The upper bound is restriction of the full Dirichlet variational infimum. The lower bound comes from (6); B_b<=1. For a trivial label space use B_b=1. No commutation or lumpability assumed, and one must not identify P_{c,b}=(P_{c,1})^b. Equation (7) is an exact comparison for any b and applies also to the original coarser/finer theorem with A=theta.

**Microscopic-to-physical criterion.** If the exact one-step label gap satisfies B_1 >= c a on the required ordered tails, c>0 uniform, then
    ||P^ceil(tau/a)||_0 <= (1-theta c a)^ceil(tau/a)
                        <= exp(-theta c tau).                    (8)
The same holds at exact duration for the spectral power P^(tau/a) on the positive physical transfer. No use of an auxiliary Gibbs-update clock. Conversely if the physical gap has a uniform q<1 at fixed duration tau, g_1>=1-q^(a/tau) >= c' a for sufficiently small a and B_1>=g_1. Hence with this refined interface the microscopic label gap of order a is equivalent (up to constants) to the sought fixed-duration contraction. It is a useful finite label target, **not a resolution** of that target. Label space size can grow extremely quickly; uniform coarse mixing cannot be inferred from its finiteness.

A finite conductance gate for Q_c=P_{c,1}: let Phi=min_{0<pi_Z(S)<=1/2} sum_{z in S,z' notin S} pi_Z(z)Q_c(z,z')/pi_Z(S). The reversible finite-chain Cheeger estimate B_1>=Phi²/2 gives (8) if Phi>=k sqrt(a); this is sufficient, not necessary. For completeness, for any nonnegative g supported on a set of mass <=1/2, layer cake gives sum_{z,z'} pi(z)Q_c(z,z')|g(z)²-g(z')²| >= 2 Phi ||g||²; Cauchy-Schwarz makes the LHS <= sqrt(2 L(g) * 4||g||²). Thus L(g)>=Phi²||g||²/2. For any real f subtract a median and apply this to its positive/negative parts; their squared norms sum to at least Var(f) and the sum of their energies is <=L(f). Complex functions follow by splitting. Conversely each indicator tests B_1<=flow(S,S^c)/(pi(S)(1-pi(S))). A bottleneck with that ratio=o(a) would disprove this mesh-uniform gap. The actual conductance lower bound is OPEN.

## 3. Collective charged and neutral modes (YM-53B.6c)

For a finite center Z(G) choose center-equivariant partitions satisfying (1), as in ExactChartLabelRG, by partitioning a fundamental domain and translating it. A nontrivial center cut twist has a free action on the refined full-slice labels (choose cell diameter also below the minimum separation of distinct center translates). One can use several cut directions provided the resulting finite abelian twist group's action is free. The ground state, pi and P are invariant; E commutes with the twist. For b>=1 use the exact coarse kernel Q_c=P_{c,b}. Its stationary probability is uniform along each orbit. Let u denote an orbit with chosen representative and g a finite center orientation, so
    Q_c((u,g),(v,h))=q(u,v) r_uv(g^(-1)h), pi(u,g)=pi_bar(u)/|Z|.
For q(u,v)=0 the conditional r is arbitrary as that term vanishes. Detailed balance gives
    pi_bar(u) q(u,v) r_uv(k)=pi_bar(v) q(v,u) r_vu(k^(-1)).
For character chi, Q_c acts on f(u,g)=chi(g) F(u) by
    (Q_chi F)(u)=sum_v q(u,v) rhat_uv(chi) F(v),
    rhat_uv(chi)=sum_k r_uv(k) chi(k).
The operator with entries q(u,v)|rhat_uv| is nonnegative and reversible with pi_bar; Cauchy-Schwarz/weighted Schur (or row sum and reversibility) yields
    ||Q_chi|| <= sup_u sum_v q(u,v)|rhat_uv(chi)|.                  (9)
This exact *row-averaged* conditional orientation test needs no pointwise lower bound on every transition and includes collective winding holonomies in nontrivial characters. It does not characterize all topological modes. For chi trivial Q_chi=q, the actual quotient kernel. A strict bound r_chi<1 for all nontrivial chi and centered neutral bound 1-B_0<1 imply B_b>=min(B_0,min_chi(1-r_chi)); combine (6) at physical b. If no nontrivial characters the charged condition is vacuous. At fixed cutoff the previous one-step charged bound delta_cut=exp(-2 beta m_cut) gives for the full transfer
    ||P^b restricted to chi|| <= (1-delta_cut)^b <= exp(-b delta_cut).
This improves on a last-step-only bound, but m_cut grows like a^-2 at fixed physical cross section in 3 spatial dimensions; the explicit bound remains insufficient at logarithmic beta. Equation (9) is a different, potentially less pessimistic measurable target, not established uniformly.

**Neutral collective bottleneck test.** Partition the quotient label state into prescribed sectors S_j (e.g. a *defined* finite-lattice holonomy bin; no assumed continuum topological classification). The restriction kernel in S_j keeps its internal edges and adds exits to its holding probability. If each restriction has gap >=u_*>0, then the full quotient energy dominates u_* E Var(F|sector) by internal edges. Let the aggregate sector transition be the actual conditional edge average; if its centered gap is >=v_*>0, its energy on sector-constant functions is exactly the full energy. The coarse/fine defect argument of CollarRemoval therefore gives gap
    [1/u_*+(1+1/sqrt(u_*))²/v_*]^(-1).
Apply at *physical duration b* with both constants uniform, not at microscopic time if both deteriorate like a. The result separates equilibration within sectors from transitions between sectors; an almost conserved sector can invalidate the second. Mere center symmetry, uniform orientation in the marginal, or local collar screening cannot establish (9) or quotient contraction. An invariant sector indicator with vanishing normalized flow at fixed duration is a precise obstruction. Actual interacting topological and neutral estimates remain OPEN.

## 4. YM-54: boundary selection criterion without a thermal trace

For an open cylinder of the actual finite-cutoff transfer, normalize any left/right boundary states v_L,v_R with b_L=<Omega,v_L>>0 and b_R=<Omega,v_R>>0 (phases can be fixed). Suppose a uniform physical gap m has been established; let R_i=||Q_vac v_i||/b_i. After left/right buffer times t_i the normalized boundary vector is Omega+e_i with ||e_i||<=R_i exp(-m t_i)=eps_i. For a bounded ordered insertion operator M write open-cylinder expectation as
    <Omega+e_L, M (Omega+e_R)> / <Omega+e_L,S(d)(Omega+e_R)>
where d is the internal duration with M including internal transfers, S(d)=exp(-d H), and all eps_i refer to the same cutoff. Since e_i perpendicular to Omega, the denominator differs from 1 by <=eps_L eps_R. Hence when eps_L eps_R<1 the difference from vacuum <Omega,M Omega> is at most
    ||M|| (eps_L+eps_R+2 eps_L eps_R)/(1-eps_L eps_R).            (10)
No trace/nuclearity factor. Buffers may need cutoff-dependent growth because R_i and renormalized ||M|| can diverge. This does NOT identify the selected phase at fixed physical period or authorize changing the prescribed order of limits. It gives a quantitative alternative if selected-phase boundary vectors and sufficient buffers are actually proved compatible. Those obligations remain.

## 5. YM-55: conditional time-axis Hilbert/semigroup reconstruction

This is a reconstruction of Euclidean time translation from consistent transfer moments, not a substitute for full relativistic Osterwalder–Schrader/Wightman reconstruction.

Suppose along the required ordered limits centered gauge-invariant lattice approximants v_i (a countable generating family, with Omega retained separately) have all limits
    G_t(i,j)=lim <v_i, P^(t/a) v_j>,  t in nonnegative rationals,
including zero, and lim_{t downarrow 0 rational} G_t(i,i)=G_0(i,i).
Use exact spectral powers on [0,1], with zero eigenvalues mapped to 0 for t>0 and identity at t=0. This avoids hidden mesh-rounding equalities. At each finite cutoff these form a selfadjoint contraction semigroup on the physical sector. Assume a uniform fixed-duration gap q<1 in the ordered tails; (8), for example, would supply it. Equivalently on each centered sector all spectral powers obey ||P^(t/a)||<=exp(-m t) with common m>0 (use the spectral theorem or reduce m slightly if contraction is at rounded duration).

Form a complex vector space with symbols [i,s] for nonnegative rational s, Gram inner product
    <[i,s],[j,t]>=G_{s+t}(i,j).
Each finite Gram form is a limit of positive Gram forms of P^(s/a)v_i, hence positive semidefinite. Quotient its null space and complete. Rational translation U(r)[i,s]=[i,s+r] is well-defined, symmetric and satisfies ||U(r)||<=exp(-m r) by the corresponding lattice inequality for any finite linear combination and passage to its Gram limits; U(0)=I and U(r+t)=U(r)U(t). On [i,0],
    ||(U(r)-I)[i,0]||²=G_{2r}(i,i)-2 Re G_r(i,i)+G_0(i,i)->0.
The same follows on shifted generators by contraction and commutation; finite spans and density extend strong continuity to the entire space. Unique strongly continuous extension to nonnegative real times follows by rational Cauchy approximation (use ||U(v)f-U(u)f||<=||(U(v-u)-I)f|| on rationals). U(r/2)²=U(r) gives positivity; the spectral theorem for strongly continuous self-adjoint contraction semigroups gives U(t)=exp(-t H) with H>=m on this centered Hilbert space. Add the one-dimensional vacuum with energy 0. If some G_0(i,i)>0, the centered Hilbert space is nonzero, and the spectral measure of its nonzero vector has nonzero finite-energy mass: countable union of bounded bands exhausts [m,infty). More quantitatively, a uniform estimate ||v_i||²-<v_i,P^(t/a)v_i> <= C t^alpha (alpha>0) implies spectral tail mass for E>=M bounded by C M^(-alpha)/(1-e^(-1)), by evaluating t=1/M. Thus uniform small-time control rules out energy escape and supplies the continuity gate. A norm-only limit does not do so.

**Selected phase diagnostic.** If an unselected stationary Euclidean state is a mixture of phases and in each phase a reflection-compatible bounded selfadjoint observable A has nonnegative connected positive-time autocorrelation (e.g. from positive energy in its reconstructed state), then its unselected connected correlation equals the phase-average connected correlation plus Var_phase(<A>_phase). If the unselected correlation tends to zero at large time, this variance is zero. For a countable separating family of phase state expectations, common expectations almost surely then identify the state on that family. This is a conditional sufficient phase-identification test, not a proof that the Wilson unselected correlations cluster or that the available smears separate phases. Mixture identity alone remains insufficient.

The required **actual** selected-phase transfer Gram limits, small-time regularity, nonzero curvature/trace-field witness, full spatial Euclidean covariance and distributions, OS regularity and reconstruction to the upstream Wightman hierarchy (with stress tensor, Ward identities and non-Wick content) are not established. An abstract H with spectral gap does not prove existence of the required four-dimensional interacting gauge theory. No child proof or upstream merge claimed.

## 6. Verification and next gates
- YM-53B.6a refined partition: analytic uniform fine retention (4) and defect (6) on actual interacting finite-cutoff ground transfer, including forward and stationary two-sided slice histories. Original chart partition and physical-block factorization remain unresolved.
- YM-53B.6b,d: two-sided comparison (5)–(8) analytically proved. Establish B_1>=c a or B_b>=B>0 uniformly on the actual label law; no such estimate yet.
- YM-53B.6c: exact charge Fourier row test (9), finite charge time amplification, neutral sector decomposition. Uniform interacting bounds open.
- YM-54: conditional quantitative boundary identification (10); actual selected-phase compatibility open.
- YM-55: conditional time-axis construction from rational Gram limits, uniform gap and continuity. Actual moment and nontriviality hypotheses and full relativistic reconstruction open.
- Arithmetic-only Lean candidates and exact finite algebraic calibration tests accompany this report. They do not kernel-certify the probability, operator or field reconstruction proofs. No independent review or novelty claim for standard spectral/variance/Cheeger facts.
- YM-32/33 staged proof sources unchanged; official parents #333550 and #336178 await upstream registration, eligibility and current-main replay.

References: [Jaffe–Witten official problem statement](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf); [Clay problem overview](https://www.claymath.org/millennium/yang-mills-the-maths-gap/); Osterwalder and Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973) 83–112 and *II*, 42 (1975) 281–305. Standard finite reversible Cheeger inequality (proof included above) and spectral theorem are used; no external source is claimed to prove the remaining estimates.
