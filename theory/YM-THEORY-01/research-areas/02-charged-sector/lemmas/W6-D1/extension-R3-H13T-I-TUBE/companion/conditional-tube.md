# H13T-I-TUBE.R02.H01 — Interacting midpoint tube probability and contraction budget

Ilakkuvaselvi Manoharan • independent researcher, Naperville, Illinois, USA • ORCID 0009-0008-8073-5416
30 December 2026 | v0.1 | AI-assisted mathematical derivation and writing; independent human review not recorded.

## Abstract

The tree gauge permits a direct comparison of the true conditional midpoint law on residual cycle variables. We derive a finite endpoint-uniform discount with an improved geometric volume factor and a per-residual-link oscillation constant, then identify the remaining physical-scale obstruction.

## 1. Assumptions

Use the finite H13T-I stationary Wilson neutral lift, a nondegenerate periodic cubic spatial lattice (each spatial link belongs to at most four plaquettes), coupling β>0, spatial trace sum V(y), and temporal trace sum T(x,v,y). Write K(x,y)=exp[β(V(x)+V(y))/2] ∫exp[βT(x,v,y)]dv. Each normalized trace is in [−1,1]; Haar v is normalized temporal site-link measure. Let L₀ be the average of K over flat center twists, Lχ the signed average, and cχ=|Lχ|/L₀. We use independent endpoint gauge invariance, flat twist invariance of V, and kernel symmetry from H13T-I.

On the even skeleton of the neutral bridge the midpoint has density proportional to F(y)=L₀(x,y)L₀(y,z) relative to product Haar; stationary ground-state factors telescope exactly in the raw lift. These are actual finite interacting conditional laws, not independent physical links.

## 2. R02.H01: conditional probability and contrast

The gauge-invariant tube U_B of R01 has cycle defect sum at most 2B for some axis. Compare K(x,R_g y) and K(x,R_(g+s) y) in tree gauge, including conjugation by that axis. Their spatial weights are identical. Changing temporal trace arguments costs at most β Σ d_j ≤ 2βB in either direction because the tree links agree and |ReTr A|/2 ≤ ‖A‖op. The integral preserves the pointwise ratio bound. Pairing g with g+s, χ(s)=−1, gives

cχ(x,y) ≤ ρ_B = tanh(βB)  for y ∈ U_B and every x.

Symmetry gives the same on the other incident edge.

In tree gauge the joint law on residual q_j has density F relative to product Haar. Changing one residual link, holding others fixed, changes at most four spatial plaquette traces by at most two each; across the two K factors the total spatial exponent changes by at most 8β. Each temporal integral changes multiplicatively by at most exp(2β), because only one temporal plaquette depends on the changed mid-link. This holds before averaging over twists and is preserved by a positive sum. Thus F(q replacement)/F(q) ≤ exp(12β) in either direction. Telescoping r single-coordinate changes gives sup F / inf F ≤ exp(12βr) on the tree gauge (uniform in x,z).

Consequently the exact conditional midpoint law satisfies

Pr(U_B | x,z) ≥ p_B := exp(−12βr) · 2ʳ B^(2r)/(2r)!   (0<B≤1).

This uses fixed-axis Haar simplex volume from R01, with no independence assumption on F. The density comparison may be very far from sharp.

## 3. Finite bridge estimate and physical scope

For m steps, condition on the even skeleton and the terminal endpoint. Its floor(m/2) odd midpoints are independent conditional on these fields by H13T-I bridge factorization. On U_B each adjacent contrast product is at most ρ_B²; outside it is at most one. The H13T-H signed-majorant argument gives

|Kχ,m| / K₀,m ≤ [1 − p_B (1−ρ_B²)]^floor(m/2).

Take B=min(1,1/(2β)), so ρ_B≤tanh(1/2). On a cubic lattice r=2L³+1 (E=3L³, n=L³). The certificate still degenerates: since the fixed-axis simplex volume is at most one, p_B(1−ρ_B²)≤exp(−12βr). At m=O(L), β bounded below by a positive constant, this guaranteed discount tends to zero even without the factorial term. This is not an upper bound on the actual conditional good-midpoint probability or damping.

## 4. Decisive next objectives and reproducibility

The next bottleneck is an average or local Wilson estimate avoiding uniform density comparison and constraints on all residual cycles: (1) control the optimized axis defect under the actual conditional law via a covariant-axis field and effective holonomy constraints, and (2) replace the center-fixed tube by a direct endpoint-dependent paired-kernel ratio estimate, averaged over even histories, without presupposing charged spectral decay. R01 excludes only a particular deterministic cylinder shortcut.

Run python3 experiments/check.py from the integration packet root. The finite rational checks cover quaternion squared defects, the two-axis obstruction and simplex volume recurrence. They are synthetic algebraic checks, not simulations of Wilson Gibbs law. Formal/CycleTube.lean contains the pinned scoped proofs for scalar coordinate identities and obstruction; full conditional Haar comparison, bridge estimate and physical uniformity are unformalized. See VERIFICATION_MATRIX.md for checker status.

Dependencies: R01.H01, H13T-I PR 124 and H13T-H PR 118. Standard lattice background: K. Osterwalder and E. Seiler, Gauge field theories on a lattice, Ann. Phys. 110 (1978), 440–471, DOI 10.1016/0003-4916(78)90039-8. No independent novelty or upstream eligibility asserted.
