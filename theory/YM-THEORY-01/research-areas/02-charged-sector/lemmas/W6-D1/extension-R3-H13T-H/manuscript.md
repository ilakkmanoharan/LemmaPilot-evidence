# W6-D1.R3.H13T-H: Neutral-bridge damping of winding-sector posterior odds

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416

30 December 2026 UTC | v0.1 | Substantial ChatGPT-assisted derivation and writing. Finite analytic research; no independent review or manuscript-specific human attestation recorded. CC BY 4.0 manuscript.

## Abstract

For the actual finite-volume stationary Wilson endpoint transfer used in H13T-F, project the positive kernel into the characters of its finite center-twist group. Character coefficients at time m are powers of the corresponding one-step projected kernels. Their absolute ratios to the neutral kernel admit an exact positive neutral-bridge product majorant; in particular one-step pair odds imply exponential time-block damping rather than the previous time-independent row bound. We derive rank-sensitive bounds on the residual bitwise posterior conditioned on the entire neutral fiber. A bridge occupation bound identifies the precise additional estimate needed when uniform one-step odds are extremely poor. Neither the physical cubic weak-coupling scaling nor the continuum gap follows.

## 1. Setting and dependencies

Let S be the finite spatial SU(2) gauge quotient (finite lattice, compact configuration space, not a finite set). Assume the positive normalized stationary Wilson transfer kernel k_1(x,y), relative to its center-invariant stationary probability measure μ, constructed in H13T [1]; it is strictly positive at finite coupling, and k_m is its m-step density. G=(Z/2)^r acts by commuting flat center twists R_g, preserving μ and k_1(R_g x,R_g y)=k_1(x,y). This is the actual finite Wilson kernel setting, not an assumption of a continuum mass gap. Haar/ground-state positivity and the flat center symmetry are the established finite-cutoff inputs required here. The H13T-F section Y*=R_T Y exists away from Haar-null zero winding traces. B=(X,Y*) is the neutral base and T the sector. The uniform translated flow M has fair T given B, and conditional Q_g(T=t|B) is proportional to k_m(X,R_(g+t)Y*) [2].

Positive transfer matrices for lattice gauge theories are classical [3]. Character projections and convolution are standard representation theory; our contribution within this program is the conditional bridge majorant combined with the rank-sensitive exact prefix bound, not discovery of Fourier projection or a claim of literature-wide novelty. While this work was being audited, H13T-G #115 (eaf22a39367681095c67c8feb52eb0902d198348) introduced a distinct projected-defect covariance route and a solvable spatial-circle result. In contrast, the present neutral-bridge majorant applies to the finite interacting transfer kernel without circle diagonalization, and uses character-specific bridge damping. It is registered as H13T-H to preserve that preceding result without duplication.

## R1.H1. Exact sector semigroup

For character χ:G→{−1,+1}, define K_χ,m(x,y)=|G|⁻¹ Σ_g χ(g) k_m(x,R_g y). Let K_0,m be the trivial-character sector. K_0,1 is a positive Markov kernel. Write P_χ f(x)=|G|⁻¹ Σ_g χ(g) f(R_g x), a projection: group summation and χ(g+h)=χ(g)χ(h) give P_χ²=P_χ. The transfer operator commutes with P_χ by simultaneous center invariance. Consequently T^m P_χ=(T P_χ)^m. Integration against μ and a change of variable show T^m P_χ has kernel K_χ,m. Thus, for every m≥1,

K_χ,m = K_χ,1 * ... * K_χ,1 (m factors), where * denotes kernel integration against μ.

This identity can also be proved by applying the two group averages to a convolution and changing the intermediate variable R_g z; it is valid for the strictly positive continuous finite Wilson representative (otherwise almost everywhere). No positive-semidefinite assumption on the signed kernel is needed.

## R1.H2. Neutral-bridge majorant

Define c_χ(x,y)=|K_χ,1(x,y)|/K_0,1(x,y) ∈ [0,1]. The neutral bridge from x to y in m steps has density Π_i K_0,1(x_(i−1),x_i)/K_0,m(x,y) relative to μ^(m−1), with fixed endpoints. It is normalized by the semigroup. Applying the triangle inequality to the signed convolution gives

|K_χ,m(x,y)| / K_0,m(x,y) ≤ E^0_(x,y;m)[ Π_i c_χ(x_(i−1),x_i) ] ≤ (sup c_χ)^m.

The first bound is the actual bridge expectation of the nonnegative product; equality need not hold because signed paths can cancel. Since |K_χ,1| and K_0,1 are invariant under twists of either endpoint separately, the ratio and bridge product descend to neutral orbit coordinates. They do not require independently distributed intermediate links.

If one-step paired orbit ratios are bounded by K≥1 for a fixed h with χ(h)=−1, then pairing g with g+h yields |K_χ,1|/K_0,1 ≤ ρ=(K−1)/(K+1). Indeed for weights a,b>0 with both a≤Kb and b≤Ka, |a−b|(K+1)≤(K−1)(a+b); sum over pairs and divide. Thus each character can have its own ρ_χ. In H13T-D, the common good mass permits K=(1−ε)⁻¹, and hence ρ=ε/(2−ε) for that twist [4]; independently, from the Wilson temporal integrand, a seam of A edges gives K=e^(2βA), since flipping those signs changes the exponent by at most 2βA. The latter gives ρ≤tanh(βA), strictly less than one at a fixed finite cutoff.

For η∈(0,1), let N_χ count bridge steps with c_χ≤1−η. For integer ℓ∈[0,m], product≤(1−η)^ℓ when N_χ≥ℓ and product≤1 otherwise. Therefore the bridge majorant is at most P^0_(x,y;m)(N_χ<ℓ)+(1−η)^ℓ. This is a targeted occupation estimate for a real neutral bridge. It is not yet a bound on that probability in the physical regime.

## R2.H1. Prefix-conditioned odds without paying for unrevealed modes

Set b_χ(x,y;m)=|K_χ,m|/K_0,m; use either of the R1 bounds. Fourier inversion gives k_m(x,R_t y)=Σ_χ χ(t)K_χ,m; averaging over t gives K_0,m. The conditional orbit posterior π_g(t|B) is therefore |G|⁻¹Σ_χ χ(g+t)K_χ,m/K_0,m.

Index characters by bit masks and reveal bits in order 1,...,r. Fix prefix w of length j−1. Denote masses of the two next-bit extensions by a,b. Summing unrevealed suffixes cancels every character with support outside [j]. In units of 2^(−(j−1)) the denominator a+b is 1 plus the signed sum of nontrivial modes supported in [j−1]; the numerator a−b is the signed sum of modes supported in [j] with bit j present. Define A_j as the sum of b_χ over the first set and C_j over the second. Then

D_j=|a−b|/(a+b) ≤ C_j/(1−A_j), provided A_j<1.

If all nontrivial modes obey b_χ≤δ, then A_j≤(2^(j−1)−1)δ and C_j≤2^(j−1)δ. When A_j+C_j<1, the ratio bound is strictly less than one and yields the following explicit cost.

## R2.H2. Fair-mixture inverse budget

With D_j∈[0,1), the two conditional likelihood increments under the fair mixture are 1±D_j (possibly interchanged). The log width is log((1+D_j)/(1−D_j)), and conditional inverse first-moment excess is D_j²/(1−D_j²). Consequently if deterministic d_j<1 bounds D_j on all neutral bases and prefixes, the squared-width budget is Σ_j log²((1+d_j)/(1−d_j)); the log inverse p-moment is bounded by p(p+1)/8 times that budget as in H13T-F [2]. For r=1 there is exactly one nontrivial character and no denominator loss: D_1=b_χ, with exponential damping ρ^m and inverse excess ≤ρ^(2m)/(1−ρ^(2m)). This is stronger in finite time than the static row-ratio propagation of H13T-D. Sharpness among general positive equivariant kernels follows from the one-state binary convolution weights (K/(1+K),1/(1+K)), for which D_1=ρ^m exactly. It is not an example of Wilson dynamics.

## 4. Physical scale and open obligations

At fixed finite β and volume this proves all residual conditional odds tend to one as m grows. Uniform physical scaling is different: for a cube with transverse A~L² and β increasing, the seam bound ρ≈1−2e^(−2βA) is generally useless at m~L, even though ρ<1. H13T-E proves the failure of a particular good-mass strategy at flat weak-coupling endpoints [5]; it does not estimate the neutral bridge. The new precise objective is a cutoff-uniform lower bound on good-step occupation, or a direct character product estimate, for actual neutral bridges conditioned on arbitrary endpoints. It must not be obtained by assuming the mass gap. The sign cancellation may improve the upper bound; that also needs new work. Prescribed non-neutral reveal orders, full Haar/measure formalization, and continuum OS reconstruction remain open. No actual exact registered upstream target is established.

## 5. Reproduction and formal scope

Run python3 experiments/check.py in the packet. The exact rational synthetic group-equivariant kernels check 24 kernels, 4,032 character entries, 3,168 bridge/tail comparisons and 3,168 prefix cases, plus seven sharp binary powers. They are neither SU(2) Haar measurements nor proof of the physical statement. The Lean file formal/BridgeBudget.lean targets three scoped algebraic sublemmas (pair_contrast_scaled, product_majorant, prefix_contrast_scaled). All three exact algebraic declarations passed the public Lean 4.19.0 / pinned Mathlib audit, job https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52697439641/job/163088517132, with only propext, Classical.choice and Quot.sound; the full sector-semigroup/bridge integration and physical statement are not formalized. The proofs above are analytic given the stated finite setting. Component papers separately detail R1 and R2.

## References

[1] I. Manoharan, finite Wilson transfer lift, https://github.com/ilakkmanoharan/YangMillsResearch/pull/92 (owner research, not independent confirmation).

[2] I. Manoharan, neutral fiber and winding-bit likelihood budgets, H13T-F, https://github.com/ilakkmanoharan/YangMillsResearch/pull/111 (exact predecessor 371d99604cad8b19095ae34e9e7177b7170336c0).

[3] K. Osterwalder and E. Seiler, Gauge field theories on a lattice, Annals of Physics 110 (1978), 440–471. doi:10.1016/0003-4916(78)90039-8.

[4] I. Manoharan, winding-bond screening, H13T-D, https://github.com/ilakkmanoharan/YangMillsResearch/pull/105.

[5] I. Manoharan, common-good-mass obstruction, H13T-E, https://github.com/ilakkmanoharan/YangMillsResearch/pull/108. References [1], [2], [4], [5] are related owner dependencies, not independent citations.

[6] W. Hoeffding, Probability inequalities for sums of bounded random variables, JASA 58 (1963), 13–30. doi:10.1080/01621459.1963.10500830.

[7] I. Manoharan, posterior concentration, half-defect and circle screening, H13T-G, https://github.com/ilakkmanoharan/YangMillsResearch/pull/115 (owner research in review; exact predecessor).

Component review PRs: R1 https://github.com/ilakkmanoharan/YangMillsResearch/pull/116 and R2 https://github.com/ilakkmanoharan/YangMillsResearch/pull/117. Parent link and exact heads are recorded in BATCH_REGISTRATION.json.

Parent integration review: https://github.com/ilakkmanoharan/YangMillsResearch/pull/118 . Components remain review-only; integrate once after #115 and all current-head gates.
