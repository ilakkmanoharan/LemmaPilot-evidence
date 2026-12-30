# Two-holonomy conditional lower-tail bounds for Wilson midpoints

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416

30 December 2026 | v0.1 | W6-D1.R3.H13T-I-TUBE-AXIS
AI assistance: ChatGPT assisted the derivations, formal candidates, tests, and writing. Manuscript-specific human attestation and independent review not recorded.

## Abstract

We derive a pair Gram lower-tail bound under product Haar and extend it to the actual finite conditional midpoint by bounded local density oscillation. Disjoint pair tests do not assume Wilson independence.

## R02.H01: pair small-frustration tail under Haar

Take two distinct untwisted chord holonomies q=(a,b), p=(a',b'), with imaginary parts b and b' in R³. Under independent normalized SU(2) Haar, s=||b||² and t=||b'||² have Beta(3/2,1/2) law and independent uniform directions u,v on S² (radial law follows normalized four Gaussian coordinates). For s,t>0, the two-chord Gram is 4[(s+t)I - s uu^T - t vv^T]. The two possibly nonzero eigenvalues of s uu^T + t vv^T are l<=m, with l+m=s+t and lm=st(1-(u·v)²). This follows by the trace and determinant of the restriction to span(u,v); collinear directions follow by continuity. The minimum Gram eigenvalue is 4l, so it is at least 4st(1-(u·v)²)/(s+t).

For ε>=0, λ_min(K_pair)<=ε implies 1-(u·v)² <= ε(s+t)/(4st). Conditional on radii, u·v is uniform on [-1,1]. For x in [0,1], Pr(1-(u·v)²<=x)=1-sqrt(1-x)<=x; for x>=1 the bound min(1,x)=1 holds. Integration yields Pr_Haar(λ_min(K_pair)<=ε) <= min(1, ε): the expectation of 1/s is 2, by B(1/2,1/2)/B(3/2,1/2)=2, and similarly for t. The zero-radius set has Haar mass zero. This is an upper bound on rare small frustration, not a lower bound on tube probability. No analogous bound for twisted pairs is asserted here.

## R02.H02: transfer to the actual finite conditional Wilson midpoint

Use the same nondegenerate periodic cubic spatial lattice, neutral character-averaged even-endpoint bridge, and maximal-tree gauge as H13T-I-TUBE (PR 133). The predecessor's density F(y)=L₀(x,y)L₀(y,z) is positive relative to independent residual Haar; changing one residual chord changes its pointwise density by at most exp(12β), using at most four affected spatial plaquettes and one temporal trace per factor. Conditioning on all other residuals, replacing two chosen coordinates costs at most exp(24β). Normalizing the resulting pair density against Haar therefore gives conditional density <= exp(24β). It is not assumed to factorize. With C_pair the preceding deterministic congestion for the two chord walks (α=1), {M<=η} implies λ_min(K_pair)<=C_pair η, regardless of the other chords. The conditional probability of this pair event for fixed complement is at most min(1, exp(24β) C_pair η). For k disjoint untwisted pairs, the event of small M implies every pair event. Successively condition on the complement of one pair: all remaining pair events are complement-measurable. The tower property gives

Pr(M<=η | x,z) <= product_{p=1..k} min(1, exp(24β) C_p η).

All endpoints and volumes satisfying the stated finite local comparison are admissible. This is a rigorous conditional upper bound on the lower tail of the defect, not a proof of the sought positive midpoint occupation. The constants grow in physical weak coupling and depend on rooted walk congestion. A nontrivial physical lower-tail estimate requires geometric path-load control and sharper pair marginal comparisons (or signed/direct kernel odds). Even a proof that the approximate conjugacy tube is rare would not imply zero mass gap: other contraction mechanisms may dominate.


R01 prerequisites: weights positive, graph connected, C_pair counts each traversal; the finite tree-walk bound gives λ_min(K_pair) <= C_pair M. See the separate R01 companion in the integrated packet.




## Scope and reproduction

This is a companion to the integrated H13T-I-TUBE-AXIS paper. See predecessor YangMillsResearch PR 133 and exact packet 58ba5c2b5060f627f0e88cd3c203dc37d6573bea. Full geometric and measure statements are analytic only. Run python3 experiments/check.py at the integrated packet root for exact deterministic rational checks, not physical samples; see its verification matrix and successful scoped kernel receipt (job 163141739294; four scalar declarations only). The physical Wilson bound and continuum mass gap remain open; no independent official target or referee result.

References: A. S. Bandeira, A. Singer, D. A. Spielman, A Cheeger Inequality for the Graph Connection Laplacian, SIAM J. Matrix Anal. Appl. 34 (2013), 1611-1630, DOI 10.1137/120875338. K. Osterwalder, E. Seiler, Gauge field theories on a lattice, Ann. Phys. 110 (1978), 440-471, DOI 10.1016/0003-4916(78)90039-8. Publisher title, scope and bibliographic metadata checked 30 December 2026. No reliance on a Cheeger theorem for these direct bounds.
