# Connection energy, holonomy congestion and common-axis obstruction

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416

30 December 2026 | v0.1 | W6-D1.R3.H13T-I-TUBE-AXIS
AI assistance: ChatGPT assisted the derivations, formal candidates, tests, and writing. Manuscript-specific human attestation and independent review not recorded.

## Abstract

We establish a tree-holonomy comparison for the constrained unit-field energy, distinguishing the global Rayleigh relaxation.

## R01.H01: local-axis energy and Rayleigh relaxation

Let G=(V,E) be a finite connected oriented graph, N=|V|, positive edge weights w_e, SU(2) link q_e, and center sign s_e in {+1,-1}. Each stored edge e=(v,w) transports from w to v by T_e=s_e Ad(q_e) in O(3); reversing it uses T_e transpose. For imaginary unit axes n_v define d_e=||n_v-T_e n_w|| and E(n)=sum_e w_e d_e². Under vertex gauge rotations G_v in SO(3) the axes become G_v n_v and T_e becomes G_v T_e G_w transpose. Orthogonality preserves every d_e. Direct expansion shows the symmetric matrix L, having diagonal weighted degree times identity and off-diagonal blocks -w_e T_e and their transposes (sum for repeated edges), satisfies n^T L n=E(n). Thus L is positive semidefinite and the minimum M over product spheres is attained. M >= N λ_min(L). The global Rayleigh relaxation allows zero or unequal local lengths; a minimizing eigenvector need not be a unit field. Equality holds exactly when an eigenvector at λ_min(L) can be scaled to have local norm one everywhere.

Writing n_v as imaginary unit quaternions W_v gives d_e=||q_e-s_e W_v q_e W_w inverse|| (multiply by W_w, then q_e inverse; norms invariant). This is the defect relevant to the center-paired kernel comparison, not an imposed spectral-gap assumption. If a gauge transform via W_v replaces the twist, the spatial plaquette weights are preserved because the center twist is a cocycle and W is a vertex gauge. The temporal comparison bounds the contrast by tanh(βB) on {sum_e d_e <= 2B}, just as the predecessor, but now using site-dependent W_v. Weighted Cauchy gives sum_e d_e <= sqrt(E(n) sum_e 1/w_e). Consequently M <= 4B²/(sum 1/w_e) suffices for this tube, and the tube implies M <= 4 max_e(w_e) B². In particular N λ_min(L) <= 4 max_e(w_e) B² is necessary, not sufficient. The physical time/spacing estimate remains open.

## R01.H02: holonomy congestion and the exact zero obstruction

Choose a root and spanning tree. For each chord c use its based fundamental closed walk (out along tree, one chord, return along tree) with signed orthogonal holonomy H_c. Tree edges may appear twice. Let m_c(e) count occurrences, R_c=sum_e m_c(e)/w_e, α_c>0, K=sum_c α_c (I-H_c)^T(I-H_c), and C=max_e sum_c α_c R_c m_c(e). For at least one chord, C>0. Along a rooted walk one can telescope by comparing consecutively transported local axes in the root frame. Each transported difference has norm d_e, including reverse steps by orthogonality. Weighted Cauchy yields ||(I-H_c)n_root||² <= R_c sum_e m_c(e) w_e d_e². Summation gives n_root^T K n_root <= C E(n); hence M >= λ_min(K)/C. Counting repeat traversals is essential, not just simple-cycle length.

For the upper bound choose the root unit vector u, then assign all other axes by exact tree transport. Tree defects vanish, chord defects have norm ||(I-H_c)u||. Thus M <= λ_min(K_w), with K_w defined using α_c=w_c. If there is no chord, M=0 by tree transport. Otherwise M=0 iff all H_c fix some unit vector, iff K has a nonzero null vector. Independently the ordinary graph L has a null vector iff the same condition: zero energy forces equal local norms propagated by all edges; connectedness and nonzero norm permit rescaling. This equivalence at zero does not identify positive constrained minima with positive eigenvalues. For untwisted holonomies i and j, adjoint half-turns have K=diag(4,4,8) for α=1, so λ_min(K)=4, giving M>=4/C. On the tree-parallel slice, this obstruction is exactly 4.





## Scope and reproduction

This is a companion to the integrated H13T-I-TUBE-AXIS paper. See predecessor YangMillsResearch PR 133 and exact packet 58ba5c2b5060f627f0e88cd3c203dc37d6573bea. Full geometric and measure statements are analytic only. Run python3 experiments/check.py at the integrated packet root for exact deterministic rational checks, not physical samples; see its verification matrix and successful scoped kernel receipt (job 163141739294; four scalar declarations only). The physical Wilson bound and continuum mass gap remain open; no independent official target or referee result.

References: A. S. Bandeira, A. Singer, D. A. Spielman, A Cheeger Inequality for the Graph Connection Laplacian, SIAM J. Matrix Anal. Appl. 34 (2013), 1611-1630, DOI 10.1137/120875338. K. Osterwalder, E. Seiler, Gauge field theories on a lattice, Ann. Phys. 110 (1978), 440-471, DOI 10.1016/0003-4916(78)90039-8. Publisher title, scope and bibliographic metadata checked 30 December 2026. No reliance on a Cheeger theorem for these direct bounds.
