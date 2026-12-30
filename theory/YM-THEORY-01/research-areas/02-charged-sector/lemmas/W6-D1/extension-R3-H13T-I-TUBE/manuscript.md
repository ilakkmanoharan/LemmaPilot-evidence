# H13T-I-TUBE — Cycle-space localization of center-fixed Wilson midpoint tubes

Ilakkuvaselvi Manoharan • independent researcher, Naperville, Illinois, USA • ORCID 0009-0008-8073-5416
30 December 2026 | v0.1 | W6-D1.R3.H13T-I-TUBE | finite-cutoff analytic extension
Substantially AI-assisted derivation and writing; independent scientific review and manuscript-specific human attestation not recorded.

## Abstract

The preceding Wilson neutral-bridge estimate (H13T-I, PR 124) uses a codimension-three product neighborhood of every spatial link and a global density comparison. We derive a gauge-invariant alternative based on spanning-tree residual holonomies and approximate center-twist conjugacy. The exact fixed-axis Haar event has thickness 2ʳ B^(2r)/(2r)!, with r the graph cycle rank, and makes both incident character contrasts at most tanh(βB). The true conditional midpoint law has an explicit endpoint-uniform lower bound from single residual-link oscillations. This is a geometric refinement, but its guaranteed physical damping exponent still vanishes. A two-holonomy obstruction identifies a limitation of deterministic localization.

## 1. Setup and R01.H01 (cycle geometry)

Assume the finite nondegenerate periodic cubic SU(2) spatial lattice and H13T-I stationary neutral bridge, coupling β>0. Let n be vertex count, E positively oriented link count, T a rooted spanning tree, r=E−n+1. Tree gauge makes tree edges identity. Remaining q_j are independent Haar variables under raw Haar (not under Wilson law); residual global conjugation is simultaneous. A center twist s with χ(s)=−1 becomes signs ε_j on its based fundamental cycles after absorbing tree signs into a center gauge.

For an imaginary unit quaternion axis W, define d_j(W)=‖q_j−ε_j W q_j W⁻¹‖op and U_B by existence of W with Σd_j(W)≤2B. This is gauge invariant, closed and measurable. With W=k fixed, q=a+bi+cj+dk gives d_+²=4(b²+c²), d_−²=4(a²+d²), and their sum is 4. For Haar q on S³ each relevant squared pair length is uniform on [0,1], from two independent equal-scale normal-square pairs. Hence d_j(k)/2 are iid with density 2x and, for 0<B≤1, the simplex integral equals 2ʳ B^(2r)/(2r)!. This provides a lower bound for Haar(U_B). The R01 companion gives exact coordinate and volume derivations.

If a cylinder leaves two independent untwisted coordinates uncontrolled, set those holonomies to i and j. For any axis u, their squared defects sum to 4(1+u₃²)≥4. Their sum of norms is ≥2, so U_B fails for B<1. This is a precise obstruction to that deterministic cylinder inclusion, not to statistical concentration or other good-step events.

## 2. R02.H01 (local conditional comparison)

The finite transfer kernel is K(x,y)=exp[β(V(x)+V(y))/2] ∫exp[βT(x,v,y)]dv. V sums normalized spatial traces; T sums normalized temporal traces. Let L₀ and Lχ be the unsigned and character-signed center averages. The neutral bridge conditioned on the even skeleton has midpoint density F(y)/∫F, with F=L₀(x,y)L₀(y,z), relative to normalized raw Haar. In tree gauge this uses the product residual Haar reference measure.

On U_B, comparing twist-paired terms K(x,R_g y) and K(x,R_(g+s)y), conjugated by W, preserves spatial weights. The exponent change from temporal terms is at most βΣd_j≤2βB, with zero tree-link contribution. Thus the paired ratio is bounded by exp(2βB) in either direction. The signed average contrast cχ=|Lχ|/L₀ is at most ρ_B=tanh(βB), by pairing opposite signs. Kernel symmetry gives the same on the outgoing edge.

Changing one residual coordinate in F affects at most four spatial plaquettes (trace difference ≤2), contributing at most 8β to the two factors combined, and one temporal trace per factor, contributing at most 4β. The pointwise ratio bound exp(12β) survives temporal integration and positive averaging. Telescoping over r residual coordinates bounds sup F/inf F by exp(12βr) on the tree gauge. Therefore, uniformly in the two even endpoints,

p_B = exp(−12βr) · 2ʳ B^(2r)/(2r)! ≤ Pr(U_B | x,z).

By midpoint conditional independence and the signed-semigroup majorant,

|Kχ,m|/K₀,m ≤ [1−p_B(1−ρ_B²)]^floor(m/2).

This does not assume a charged gap. It explicitly replaces the all-link cube and global density comparison with residual-cycle geometry and local oscillation. It is a refinement of the geometry/certificate, not a claim that either numerical bound is uniformly sharper in every parameter regime.

## 3. Physical bottleneck and next decisive question

Take B=min(1,1/(2β)) so ρ_B≤tanh(1/2). At cubic L, r=2L³+1. Since fixed-axis simplex probability is at most one, the certificate p_B(1−ρ_B²) is at most exp(−12βr), and hence m p_B(1−ρ_B²)→0 at m=O(L) and β bounded below. No positive physical damping exponent follows. This is not an upper bound on true occupation or proof of zero mass gap. Next: distributional control of optimized covariant-axis defect under conditional Wilson laws, or direct paired-kernel odds estimates avoiding global near-fixedness. Two-axis obstruction cautions against claiming a small deterministic cylinder suffices.

## 4. Verification, provenance and references

Companion R01: cycle-space Haar geometry and obstruction. Companion R02: true conditional-law oscillation and bridge contraction. Run python3 experiments/check.py for exact rational coordinate and simplex recurrences; not physical evidence. formal/CycleTube.lean contains three checked scalar coordinate identities/obstruction statements only (job 163114880605, permitted axioms only); full graph, Haar, transfer and continuum mathematics remain unformalized. See VERIFICATION_MATRIX.md and exact checker receipt if present. No claim of peer-reviewed acceptance or novelty sufficient for upstream submission.

Predecessors: YangMillsResearch PR 124 (H13T-I) and PR 118 (H13T-H); exact scoped H13T-I audit job 163106379051 covers earlier scalar inequalities only. Background: Osterwalder and Seiler, Gauge field theories on a lattice, Ann. Phys. 110 (1978), 440–471, DOI 10.1016/0003-4916(78)90039-8; standard maximal-tree gauge and normalized Haar invariance. This paper is a reviewable partial extension, not a continuum mass-gap proof.
