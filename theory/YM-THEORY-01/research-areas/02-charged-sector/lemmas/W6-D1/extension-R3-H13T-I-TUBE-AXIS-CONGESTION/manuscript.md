# Title

Disjoint plaquette-pair geometry and polynomial conditional Wilson lower-tail cost

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416

30 December 2026, v0.1. ChatGPT assisted derivation, experiments and writing. Manuscript-specific human attestation and independent scientific review are not recorded.

# Conjecture

Quantum Yang–Mills existence and mass gap (open). This work is a finite-cutoff analytic reduction, status **conditional**, not full proof.

# Research area

YM-THEORY-01; 02-charged-sector; W6-D1; focal W6-D1.R3.H13T-I-TUBE-AXIS-CONGESTION; component W6-D1.R3.H13T-I-TUBE-AXIS-CONGESTION.

# Focal lemma

On a nondegenerate periodic cubic torus with side lengths at least three, there are k=floor(Lx/3) floor(Ly/2) Lz edge-disjoint two-plaquette boxes, each with two distinct untwisted chord coordinates of a common maximal tree and local pair congestion at most 8/w_min. The constrained covariant defect M is at least the sum of their normalized local pair eigenvalue lower bounds. For the finite neutral Wilson midpoint law, each chosen two-chord conditional density relative to product Haar is bounded by D=min(exp(24 beta), e^2 (3 pi^3/8)^2 max(1,6 beta)^6). For k disjoint boxes, P(M<=eta | endpoints) <= min(1,(e D C eta/k)^k), where C=8/w_min, eta>0. This controls only the lower tail of the specified covariant defect.

# Derivation

Let the torus vertices be $(x,y,z)$, with each side length at least three; take only nonwrapping boxes
$\{3i,3i+1,3i+2\}\times\{2j,2j+1\}\times\{z\}$,
where $0\le i<\lfloor L_x/3\rfloor$, $0\le j<\lfloor L_y/2\rfloor$, and $0\le z<L_z$.
Thus $k=\lfloor L_x/3\rfloor\lfloor L_y/2\rfloor L_z$. In each box use all four horizontal edges and the central vertical edge as a tree on six vertices. The two outer vertical edges are chords; each forms a four-edge plaquette cycle based at the lower central vertex, with respective tree path within that box. The cycles share exactly the central vertical edge. Boxes have disjoint vertices, hence disjoint edges and distinct chords. Their trees form a forest, which extends to a spanning tree by successively adding edges between components of the connected torus. The extension cannot contain either chord (each would close an existing cycle). The unique tree route between vertices of a box remains inside it. Both fundamental cycles are contractible plaquette boundaries; the flat center cocycle has sign product +1. A global maximal-tree gauge consequently makes these two residual coordinates untwisted and independent SU(2) Haar under the reference law (not the Wilson law). Local root frames may differ, but conjugation preserves the eigenvalues.

For a unit axis at the local root, orthogonal transport telescopes along each four-edge cycle. With $w_e\ge w_{\min}>0$, each cycle resistance $R_c=\sum_{e\in c}1/w_e$ is at most $4/w_{\min}$. Applying weighted Cauchy to the telescoped sum gives $\|(I-H_c)n\|^2\le R_c\sum_{e\in c}w_e d_e^2$. For the two cycles, each edge is used at most twice. Thus $n^T K_p n\le C E_p(n)$, where $K_p=\sum_{c=1}^2(I-H_c)^T(I-H_c)$, $C=8/w_{\min}$, and $E_p$ is the energy on the seven box edges. The Rayleigh lower bound implies $X_p=\lambda_{\min}(K_p)/C\le E_p(n)$ for every field. Box edge sets are disjoint and all unused terms nonnegative, hence $\sum_p X_p\le E(n)$ and taking the minimum over all unit fields proves $M\ge\sum_p X_p$. No choice of a common root or long global tree walk is needed. For side lengths $L$, $k/L^3\to1/6$.

This is a deterministic graph construction, not a spectral gap argument. Unit local axes, flat cocycle, nondegenerate plaquettes, all positive edge weights and the indicated tree gauge are necessary assumptions.

The predecessor H13T-I-TUBE writes the finite positive transfer kernel as the spatial half-potential times an integral of the temporal interaction and defines $F(y)=L_0(x,y)L_0(y,z)$, where $L_0$ averages center translates with positive coefficients. Fix all other residual coordinates, and replace a single chord $q$ by $q'$ in maximal-tree gauge. The normalized trace of a unit-quaternion product containing that chord once (or its inverse) changes by at most $d=\|q-q'\|_2$. This follows from isometric left/right multiplication, inverse on the unit sphere, and the scalar-part functional of norm one. At most four spatial plaquettes contain the chord; their total spatial coefficient in the two factors is $\beta$. At most one temporal trace in each factor has that chord and coefficient $\beta$. Therefore the logarithmic pointwise ratio of the underlying positive integrands lies between $-6\beta d$ and $6\beta d$; the bound survives integration and finite positive averaging, so $|\log F(q)-\log F(q')|\le6\beta d$. For a pair, telescoping gives a bound $6\beta(d_1+d_2)$ uniformly in endpoints and complement. In particular the older exp(24 beta) comparison follows since $d_i\le2$.

For geodesic radius $0<r\le1$ on the unit $S^3$, the normalized Haar ball mass is $(2/\pi)\int_0^r\sin^2 t\,dt\ge8r^3/(3\pi^3)$, using $\sin t\ge2t/\pi$ on $[0,1]$. Chordal distance is no greater than geodesic distance. The continuous positive pair conditional density numerator attains its maximum. With $r=1/\max(1,6\beta)$, the two balls around that maximizing pair have product Haar mass at least $(8/(3\pi^3))^2 r^6$ and numerator at least $e^{-2}$ times the maximum. Dividing by the actual conditional normalization bounds the density everywhere by $D_{\mathrm{poly}}=e^2(3\pi^3/8)^2\max(1,6\beta)^6$. Taking the minimum with the old exponential bound gives $D$. This local normalization argument does not assume Wilson independence, concentration or a desired physical gap.

For the two untwisted Haar chords the preceding analytic axis-pair estimate gives $\Pr_H(\lambda_{\min}(K_p)\le u)\le \min(1,u)$ for $u\ge0$. Thus for the nonnegative $X_p=\lambda_{\min}(K_p)/C$, conditioning on every other chord gives $\Pr(X_p\le s\mid\text{complement},x,z)\le \min(1,DCs)$. Integrating the identity $e^{-tX}=\int_X^\infty t e^{-ts}\,ds$ for $t>0$ yields conditional Laplace transform at most $\min(1,DC/t)$. Each other pair's $X_j$ is complement-measurable, allowing successive tower conditioning of the product of the exponentials (no Wilson independence). Hence
$$\mathbb E[e^{-t\sum_p X_p}\mid x,z]\le\min(1,DC/t)^k.$$
By the deterministic box energy lower bound and Markov's inequality,
$$\Pr(M\le\eta\mid x,z)\le e^{t\eta}\min(1,DC/t)^k.$$
For $\eta>0$ set $t=k/\eta$ and clip by one:
$$\Pr(M\le\eta\mid x,z)\le\min\{1,(eDC\eta/k)^k\}.$$
For $\eta=0$, take $t\to\infty$; for $\eta<0$ the event is empty. In unweighted cubic volume, for $B=1/(2\beta)$ the sum-of-norms conjugacy tube implies $M\le4B^2=\beta^{-2}$. Along any $\beta\ge1$ with $\beta=O(\log L)$, $eDC\beta^{-2}/k=O((\log L)^4/L^3)$, so the upper bound decays as $\exp[-\Omega(L^3\log L)]$. More generally it tends to zero if $\beta^4=o(L^3)$ and $\beta\ge1$. The bound rules out high occupation for this specific global tube at that scaling; it does not show failure of other contraction mechanisms, physical mass gap or continuum reconstruction. It depends on the finite transfer measure and exact untwisted pair premise, not a conjectural limiting law.

# Verification

Deterministic exact graph/weight regressions and arithmetic checks (run python3 experiments/check.py from packet root), not Wilson samples. No new Lean execution; environment lacks trusted local compiler and hosted execution disabled. A candidate scalar helper is included and unexecuted. No proof PR for unchecked hypotheses.

# Limitations

Finite conditional measure, fixed endpoint and cocycle assumptions only. No verified uniform weak-coupling neutral contraction, no continuum mass gap, no official registered proof target. Independent novelty and current-head review not established.

# References

References: exact predecessor [YangMillsResearch PR 136](https://github.com/ilakkmanoharan/YangMillsResearch/pull/136), immutable packet 1fdd1820698136048327e209e748d157e3cfdb15, and [PR 133](https://github.com/ilakkmanoharan/YangMillsResearch/pull/133), 58ba5c2b5060f627f0e88cd3c203dc37d6573bea. A. S. Bandeira, A. Singer, D. A. Spielman, *A Cheeger Inequality for the Graph Connection Laplacian*, SIAM J. Matrix Anal. Appl. 34 (2013), 1611–1630, DOI 10.1137/120875338 (background, not invoked as proof). K. Osterwalder, E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440–471, DOI 10.1016/0003-4916(78)90039-8 (background). Prior packet has four scoped scalar Lean declarations; [actual earlier audit](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52713638131/job/163141739294) does not establish these new graph/probability statements.
