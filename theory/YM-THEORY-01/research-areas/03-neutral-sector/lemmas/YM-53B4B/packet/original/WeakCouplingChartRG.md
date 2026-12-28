# YM-53B.4 — weak-coupling chart control, square-summable leakage, and the coarse-sector gate
Ilakkuvaselvi Manoharan / LemmaPilot · December 24, 2026 · AI-assisted research draft.
**Status:** exact interacting Wilson estimates on *conditioned product charts*, an improved conditional interscale certificate, and a coarse-label reduction. Not the uniform unconditioned four-dimensional continuum estimate; not a proof of Yang–Mills existence or mass gap. All analytic arguments are author-side, not independent peer review.

## 1. YM-53B.4a — interacting spatial plaquette perturbation, with an exact small-fluctuation bound

Use the open temporal-gauge auxiliary cylinder and Wilson normalization in PhysicalScaleBlocks.md and MultiscaleWilsonBounds.md. Let the unitary representation rho have dimension h. For unitary matrices write dist_R(u,v)=||rho(u)-rho(v)||_op. A spatial plaquette contributes the log factor
    F_p(x)=beta t_p (Re Tr rho(U_p(x))/h - 1),
where t_p=1 in the interior and 1/2 at a free temporal end; a temporal link factor has t_p=1 and two coordinates. Take periodic spatial sides >=3, so the variables in a spatial plaquette are distinct. The same bounds hold with any subset of coordinates fixed and with arbitrary local one-coordinate tilts. They do not cover arbitrary nonlocal endpoint tilts.

**Mixed-difference lemma (actual Wilson action).** If i and j are distinct coordinates in one factor and all other coordinates are held at arbitrary values, then
    |F_p(x_i,x_j)-F_p(x'_i,x_j)-F_p(x_i,x'_j)+F_p(x'_i,x'_j)|
       <= beta t_p dist_R(x_i,x'_i) dist_R(x_j,x'_j).
Proof: expand the four ordered products. The difference has two slots replaced by the corresponding matrix differences, with every intervening and remaining factor unitary. An inverse slot has the same difference norm since U^{-1}-V^{-1}=U^{-1}(V-U)V^{-1}. Submultiplicativity and |Tr A|/h <= ||A||_op prove the bound. This uses the full non-Abelian product, without Taylor expansion or neglect of commutators; distant factors not containing both i,j cancel exactly.

This also bounds the irreducible interaction on a chart, rather than the whole plaquette action. Choose arbitrary centers c_i and restrict dist_R(x_i,c_i)<=r_i. Subtract the constant and the sum of the one-coordinate increments:
    R_p(x)=F_p(x)-F_p(c)-sum_i [F_p(c_{-i},x_i)-F_p(c)].
Then
    |R_p(x)| <= beta t_p sum_{i<j} r_i r_j.
Indeed telescope F_p along the ordered changes from c to x. In the ith increment subtract the increment with all previous coordinates still at c, telescope over those previous coordinates, and apply the mixed-difference inequality to every (j,i). This removes one-body terms exactly, including potentially large backgrounds or fixed exterior links. The estimate is per factor, not for the entire extensive action; no global small density ratio is claimed.

### 1.1 Uniform weak-coupling influence *inside each prescribed chart*

For each remaining coordinate choose a Borel cell B_i of positive Haar measure with diameter d_i in dist_R, and condition the cylinder law on x_i in B_i for all i (with any further exact exterior coordinates fixed). Reference measure is the product of restricted normalized Haars. The density remains strictly positive and bounded on this product. A fixed finite Borel partition into such cells can always be made by a finite compact cover and measurable disjointification, discarding null cells. No probability lower bound for a particular chart is assumed or needed for the following conditional statement.

Let m_ij be the sum of t_p over shared factors, as in MultiscaleWilsonBounds. If only x_j changes within B_j, the log likelihood ratio of the two conditional i-laws has oscillation at most beta m_ij d_i d_j: the oscillation at two values of x_i is exactly the sum of mixed differences; normalization is constant in x_i. The elementary cross-ratio/TV lemma of PhysicalScaleBlocks gives
    c_ij <= tanh(beta m_ij d_i d_j / 4) <= beta m_ij d_i d_j / 4.
The symmetric nonnegative domination D_ij=beta m_ij d_i d_j/4, D_ii=0 has both row and column sums <= (14/4) beta d_max^2. Each spatial link meets <=4 spatial plaquettes with three other links plus two temporal neighbors; conditioning only reduces this count. The maximal-coupling comparison and oscillation-to-L2 argument of MultiscaleWilsonBounds apply unchanged to the restricted product reference (maximal coupling uses the minimum density with respect to restricted Haar; coordinate telescoping remains valid). All constants are independent of the centers, outside configurations, total number of links, cylinder length and beta provided the scaled diameters are bounded.

In particular take every cell diam <= 2 kappa/sqrt(beta), beta>0, with kappa^2<1/28, and put alpha=14 kappa^2<1/2. For the *actual interacting, chart-conditioned* Wilson law and disjoint sets A,B at original factor-graph distance >=d>=1, after integrating every hidden coordinate,
    ||E[ . | X_B]||_{L2_0(X_A)->L2_0(X_B)} <= eta_d = alpha^d/(1-alpha).
Thus at b=ceil(tau/a), conditional endpoint norm <= eta_b <= eta_1<1, regardless of logarithmic beta(a), spatial volume or number of spatial tiles. For screening, condition on the outside time-zero data U as well as the chart labels. The retained time-zero tile variables and extra exterior histories are disjoint at distance >=1; the centered conditional correlation is <=eta_1. Binary color splits satisfy the same bound inside the chart. For example kappa=1/8 gives alpha=7/32, eta_1=7/25, and eta_b=(32/25)(7/32)^b. This is a rigorous chart-*conditional* weak-coupling estimate for the interacting action, not a bound on the original unconditioned theory.

**Exact integration in this restricted law:** for any retained coordinates of separation ell, the symmetric effective influence envelope is the restriction of sum_{n>=ell} D^n off the diagonal. Both row and column sums <= alpha^ell/(1-alpha), including arbitrary fixed retained/exterior coordinates. No nearest-neighbor effective action is presumed. This controls exact marginals of one product chart, not the probabilities or transitions of the chart labels.

### 1.2 Why this is not the missing weak-coupling renormalization theorem

Each chart restriction constrains *all* fine links and times; the actual unconditioned cylinder is the mixture over all label assignments. Restricting a fixed chart is not an assertion that weak-coupling Yang–Mills is likely to remain inside it, nor a gauge fixing. Product cells of link coordinates are generally not gauge invariant; these auxiliary bounds hold uniformly in their centers, hence may be applied to gauge-invariant observables, but conditioning itself does not implement a gauge-invariant RG. Small plaquette curvature does not imply a single global small-link chart. The missing argument must control fluctuations of the chart labels, relative exceptional-chart variances, the effective coarse action, and boundary dependence without conditioning away the physical modes. For large or unconditioned cells the bound reverts to O(beta) and does not yield Dobrushin contraction. A uniform relative-weight comparison across all charts is not proved.

## 2. YM-53B.4b — an improved, square-summable operator leakage budget

Here C is any centered conditional expectation, potentially between distinct input and output Hilbert spaces (e.g. history screening), on an actual joint law. Form nested orthogonal input/output detail decompositions as in MultiscaleWilsonBounds §6; C_j is compression to scales 0,...,j on both sides, *not* a replacement measure. Suppose coarse block C_0 norm <=q0, and at every step the new diagonal detail block D_j has norm <=d_*<q0<1. Suppose both coarse-to-new and new-to-coarse off-diagonal block operator norms are <=e_j. The e_j control leakage to the entire previous-scale subspace, not just one pair of scales.

**Quadratic leakage theorem.** Set g=q0-d_*>0 and S_j=sum_{i=1}^j e_i^2. Then
    ||C_j|| <= q_j=q0+S_j/g.
If S_J < g(1-q0) uniformly, this gives a strict uniform contraction even if sum e_j is not bounded. Proof: on a unit input split into old and new components of norms u,v, the pair of output norms is bounded componentwise by
        M_j (u,v)^T,      M_j=[[q_{j-1},e_j],[e_j,d_*]].
The operator norm of this nonnegative symmetric matrix equals its largest eigenvalue (absolute values in the quadratic form bound its negative Rayleigh values). For q_j above, q_j-q_{j-1}=e_j^2/g and q_j-d_*>=g, so q_j I-M_j has nonnegative diagonal and determinant >=0; it is PSD, giving ||M_j||<=q_j. Induction proves the result, also when e_j=0. There is no assumption of symmetry of C itself. One can sharpen g at each step using q_j-d_*; the fixed gap is useful for uniform bookkeeping. If d_*>=q0, this particular quadratic rule cannot be used without increasing the baseline to exceed d_*. Mere square summability without strict slack is insufficient.

An explicit testable schedule: let e_j<=K/(j+1), j>=1. Then sum_{j>=1} 1/(j+1)^2 <= sum_{j>=1} 1/[j(j+1)] = 1; the linear sum diverges. Thus K^2<g(1-q0) suffices. For q0=3/4,d_*=1/4,K=1/4 the theorem gives ||C_J||<=7/8, independent of J. This is an example of *hypothetical certified inputs*, not measured Wilson constants.

**Actual leakage between separated chart-supported detail spaces.** In the chart law of §1.1, if input and output details are supported on disjoint coordinate sets whose distance >=ell, conditional centering and the two-sided influence estimate bound the norm of their compressed channel by eta_ell. Orthogonal projections do not increase norm. This is an actual interacting conditional bound. To turn it into a full scale budget one needs a proved localization decomposition: for each new detail, bound its interaction with the ENTIRE old detail subspace. For example if old levels k<j have norms <=a_jk for their blocks to/from level j, orthogonality and Cauchy-Schwarz give e_j^2<=sum_{k<j} a_jk^2 for both directions (choose a_jk bounding both). If all such blocks have support separation ell_jk then a_jk=eta_{ell_jk} is valid inside the chart. Fixed separation of adjacent scales alone gives a nondecaying e_j and an unbounded cumulative budget; physical hierarchical details generally overlap. A gauge-covariant, uniformly localized hierarchy and appropriate decaying interscale constants have not been constructed. Neither this rule nor the earlier geometric Schur rule proves the required unconditioned leakage.

## 3. YM-53B.4c — exact coarse-sector and exterior-history reduction

Let Z be the finite chart-label configuration of the whole cylinder; more generally use any auxiliary sigma algebra admitting the following conditional covariances. Let X,Y be the endpoint variables (or local variable X and extra exterior history Y, with the fixed exterior U conditioning all the following expressions). For centered real square-integrable f(X),h(Y), put m_f=E[f|Z], m_h=E[h|Z], V_f=E Var(f|Z), M_f=Var(m_f) (and similarly h). The law of total covariance gives exactly
    Cov(f,h) = E Cov(f,h|Z) + Cov(m_f,m_h),
    Var(f)=V_f+M_f.
If almost every chart has centered norm <=q_fine, then conditional Cauchy-Schwarz followed by integrated Cauchy-Schwarz bounds the first contribution in absolute value by q_fine sqrt(V_f V_h). If the centered subspaces of chart posterior means of the endpoint observables have correlation <=q_coarse, i.e.
    |Cov(m_f,m_h)| <= q_coarse sqrt(M_f M_h)
for all allowed f,h, then applying Cauchy-Schwarz to (sqrt(V_f),sqrt(M_f)) and the analogous h vector yields
    ||C||_centered <= max(q_fine,q_coarse).
This removes the chart conditioning **if** the chart-label correlation estimate is proved on the exact label law. It requires no bound on the number of charts or their individual masses. Conditional on U the same conclusion holds fiberwise if the constants are uniform, and integration supplies the exterior-history screening variance bound. Similarly for complementary-color projection angles.

Rare charts can be incorporated without a uniform global likelihood ratio. If the conditional centered norm is <=q_fine on good charts and <=1 everywhere, and for each f,h
    E[1_bad Var(f|Z)] <= eps Var(f),   E[1_bad Var(h|Z)] <= eps Var(h),
the decomposition gives ||C||<=max(q_fine,q_coarse)+(1-q_fine) eps. Proof: use the good bound on all charts and add the excess (1-q_fine) times the bad conditional covariance bound, <= (1-q_fine) sqrt(eps Var(f) eps Var(h)). This is a relative residual variance condition, not an estimate of P(bad). In §1.1 all product charts satisfy the fine bound, so eps=0; their posterior-mean angle remains the obstacle.

### 3.1 What must be controlled at the coarsest physical scale

For a finite label partition, the exact effective weight of z is
    W_eff(z) = integral_{product cells z} exp(sum_p F_p(x)) product_i Haar(dx_i).
This is a positive partition weight for every positive-measure product cell, with fixed exterior coordinates held when needed. Do not replace this weight by a guessed Wilson action on coarse links. The coarse posterior means can depend on *all* labels, not just the endpoint labels; identifying them with a channel on coarse endpoints requires an additional conditional screening proof. The sought uniform angle q_coarse is not a consequence of the fine-cell comparison. A concrete obstruction to that inference: Z is a fair sign, and X,Y are independent given Z with P(X=Z)=P(Y=Z)=1-epsilon, 0<epsilon<1/2. Each chart conditional centered channel has norm zero, but the full endpoint centered norm is (1-2 epsilon)^2 ->1. The joint law including Z is strictly positive. Thus local estimates and nominally perfect internal mixing do not preclude slow coarse modes or label transfer.

There are even exact flat configurations of the actual SU(2) Wilson action which distinguish gauge-invariant large-loop observables. On a periodic spatial side L take every positive direction-1 link diag(exp(i t/L),exp(-i t/L)), all other spatial links and temporal links identity, constant in time. Every ordered plaquette holonomy is identity, including those that wrap the torus; the Wilson action is zero. Yet the normalized trace of a loop around direction 1 equals cos(t), invariant under periodic gauge transformations. Varying t changes this observable without changing the classical plaquette action. This is a flat-holonomy obstruction to using *only* pointwise plaquette smallness as a coarse-mode estimate. These configurations are not asserted to be distinct topological superselection sectors, nor is their classical action degeneracy evidence that the quantum transfer gap vanishes. A measure-level estimate must include collective holonomy and any relevant topological sectors, their entropy, transition weights, and exterior dependence.

### 3.2 Acceptance gate for the full contraction

On each sufficiently long free-end cylinder, it is enough to control the fine and coarse posterior-mean angle (or their actual scale blocks) for slab endpoints, exterior-history screening, and complementary-color splits with constants common in the ordered mesh/volume limits. For the slab directly, if max(q_fine,q_coarse)+(1-q_fine)eps <=q<1 uniformly, pass to the stationary transfer using the fixed-cutoff positive-density comparison of PhysicalScaleBlocks; if b=ceil(tau/a), then for a<=tau spectral rounding gives a bound sqrt(q) at duration tau. This direct slab result can alternatively supply the physical-block condition alongside screening and color variance factorization. The continuum selected-phase moment identification, thermal-tail and reconstruction obligations in README §§3–4 remain independent. The required q_coarse, unconditioned scale leakage, label integration and selected continuum law are not yet proved.

## 4. Research ledger and verification scope

- YM-53B.4a.1: exact ordered-product mixed difference, anchored separable log action and uniform chart-conditioned influence/physical-slab loss for any beta>0. ANALYTIC (conditional on the chart restriction); actual within-chart Wilson weights retained.
- YM-53B.4a.2: weak-coupling renormalization of the unconditioned label/effective action, gauge-stable charts or gauge-invariant variables, relative exceptional fields. OPEN.
- YM-53B.4b.1: strict-slack quadratic leakage budget, exact two-sided norm estimates for chart-conditioned spatially separated supports. ANALYTIC.
- YM-53B.4b.2: construct a physical RG hierarchy and derive square-summable coarse-to-entire-fine leakage (or an alternative uniformly summable budget) for the actual unconditioned Wilson laws. OPEN.
- YM-53B.4c.1: two-level conditional-mean angle and relative exceptional-chart criterion, explicit flat-holonomy and strictly positive mixture obstruction. ANALYTIC.
- YM-53B.4c.2: strict uniform coarse physical/topological sector contraction and posterior-mean exterior-history screening in the actual unconditioned theory. OPEN.
- YM-54/55: selected-phase identification/reconstruction, finite nonzero excitation and continuum axioms. OPEN.
- YM-32/33: no change to staged exact H2 files or official eligibility; check parent registration and exact current-main checker before any submission.

The exact finite-arithmetic tests in test_weak_coupling.py check unit-quaternion SU(2) plaquette mixed differences (including inverse slots), centering/anchored remainders, geometric/spatial leakage envelopes, the quadratic matrix slack certificate, positive-mixture countermodels, and flat periodic holonomies. These are algebraic/finite regression tests, not sampling of a four-dimensional continuum gauge measure. WeakCouplingScalar.lean checks only division-free scalar consequences; no claim that Lean formalizes this theorem, Wilson measure, or mass gap.

Literature context: A. Jaffe and E. Witten, [Quantum Yang–Mills Theory](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf), official problem statement. T. Balaban, [Large field renormalization. Pt. 1. The basic step of the R operation](https://www.osti.gov/etdeweb/biblio/6142166), on ultraviolet large-field renormalization. Neither is cited as proving the coarse posterior-mean angle or the estimates missing here; no novelty or independent review claim is made.
