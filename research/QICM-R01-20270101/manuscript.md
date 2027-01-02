# Two-path coherence and a likelihood-to-affinity interface for Yang–Mills field disturbances

QICM-01 / QICM-R01 — technical research note, version 0.1, 2027-01-01.
Research direction: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416); AI-assisted derivation and formalization. Human review pending. This is a scoped foundations/bridge note, not a claim of novelty, Wilson-model proof, gravity-induced collapse, or a solution of the Clay problem.

## Abstract

We derive the reduced density-matrix off-diagonal entry and pure-state trace-distance identity for a finite two-path environment. We isolate a phase obstruction to identifying classical likelihood bounds with quantum coherence. For phase-aligned coherent encodings of finite distributions we give a conditional sharp second-moment lower bound on overlap. Scope of formal checks is reported separately by declaration. The actual Wilson-compatible quantum realization and uniform phase/likelihood estimates remain open.

## Theory and conjecture

QICM studies how disturbances transfer information in interacting fields. QICM-C01 (open, model-specific): for a specified gauge-invariant physical endpoint construction, establish normalized conditional environmental branch states that admit a common finite-record representation (or justified continuum analogue), with controlled relative phase defect and the W6/W7-D1 likelihood second moment. This is an additional hypothesis, not a consequence of classical likelihood data. Pure Yang–Mills on fixed spacetime remains a separate problem; no dynamical gravity is used in these results.

## R01.H01 — Pure-state complementarity

Let u,v be unit vectors in finite-dimensional complex Hilbert space, C=|<v,u>|, and D=||uu*−vv*||_1/2 (trace norm). If C=1, the projectors agree and D=0. Otherwise choose unit w perpendicular to u in their span, and write v=c u+s w, where c is complex, s=sqrt(1−|c|^2)>0 (absorb the phase in w). In the (u,w) basis the difference of projectors is
    [[s², −cs], [−conj(c)s, −s²]].
Its characteristic determinant at real λ is
    (λ−s²)(λ+s²)−|cs|² = λ²−s²,
since |c|²+s²=1. The operator vanishes on the orthogonal complement. It is Hermitian with eigenvalues ±s on the span, hence its trace norm is 2s and D=s. Therefore C²+D²=1. The equality is standard quantum information theory, not a new discovery.

## R01.H02 — Reduced-state coherence

For orthonormal path labels A,B, normalized conditional environment vectors u,v, and |α|²+|β|²=1, set Ψ=α A⊗u+β B⊗v. In an environment basis indexed by i, the AB entry of Tr_env |Ψ><Ψ| is
    Σ_i (α u_i) conjugate(β v_i)
      = α conjugate(β) Σ_i u_i conjugate(v_i).
The diagonal entries are |α|²,|β|². With balanced branches the fringe coherence factor is C=|Σ_i u_i conjugate(v_i)|. A deterministic branch-dependent phase changes its argument, not its magnitude. Global entanglement and reduced-state decoherence are not objective collapse.

## R01.H03 — Phase obstruction (supporting counterexample)

Let u=(1,1)/sqrt(2), v=(1,−1)/sqrt(2). Their record-basis probability laws coincide, so the likelihood ratio is identically 1 and χ² divergence is zero, yet <v,u>=0. Thus even perfect agreement of a selected classical record distribution does not imply quantum coherence. For general phases, any likelihood-to-coherence implication needs assumptions about the phase or full record state.

## R02 bridge preview — precise conditional estimate (not a Wilson proof)

For finite laws P,Q with Q≪P, define L=Q/P on the support of P, E_P L=1, M=E_P L²=1+χ²(Q||P), and A=E_P sqrt(L). Under shared record basis and phase alignment, A is the branch overlap. Define B=E_P L^(3/2). Cauchy–Schwarz gives 1≤AB and B²≤M, hence 1≤A²M. Therefore A≥1/sqrt(M). The estimate is sharp: take Q=P conditioned on an event with P-mass 1/M; then L=M on it and 0 elsewhere.
If relative phase θ_i is not constant, let η=Σ_i sqrt(P_i Q_i)(1−cos(θ_i−θ_0)) for a reference phase θ_0. Then C=|Σ_i sqrt(P_iQ_i)e^{iθ_i}|≥max(0,A−η), so C≥max(0,M^(-1/2)−η). In a model where χ² ≤ K exp(−2μr) and η≤ε(r), we get C≥max(0,(1+K exp(−2μr))^(-1/2)−ε(r)). The lower bound controls retained coherence, not guaranteed decoherence. It concerns only this specified encoding; the actual W6/W7-D1 estimate remains open.

## Next decisive objective

QICM-04 / QICM-R02.H01–H02: check existing W6-D1 exact moment/rare-event reductions before formalizing new material; prove likelihood-to-TV, rare-event tails, and (if not redundant) the affinity bound with explicit finite-record assumptions. Then address QICM-C01: gauge-invariant physical endpoint space, actual Wilson likelihood and phase defect, with cutoff-uniform physical-scale estimates. Do not infer operator contraction, mass gap, or gravity from this scalar bridge.

## Prior art and references

B.-G. Englert (1996), Fringe Visibility and Which-Way Information: An Inequality, Phys. Rev. Lett. 77, 2154, https://doi.org/10.1103/PhysRevLett.77.2154.
M. M. Wilde, Quantum Information Theory (2nd ed., 2017), Section 9.3, pure-state fidelity and trace distance.
A. Jaffe and E. Witten, Quantum Yang–Mills Theory, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
Existing owner work: W6-D1 https://sci-layer.vercel.app/articles/ym-w6-likelihood-budgets; historic midpoint-affinity research. Exact novelty and upstream target match not established. No external submission is asserted.

The equal-record phase-cancellation example is a standard illustration with related prior work; it is not counted as an independent discovery.

## Formal verification (exact scoped result)

Lean 4.33.1 and Mathlib v4.33.1 at 0df444a360eaa60ab8c11dca51a86af692955474 compiled CoherenceComplex.lean successfully, with the named axiom audit in LeanAudit.log. Six declarations checked: finite weighted affinity inequality; conditional scalar affinity step; finite complex partial-trace coefficient; rank-two characteristic polynomial; rank-two scalar complementarity; phase cancellation. Each depends only on propext, Classical.choice and Quot.sound. The full abstract trace-norm identification in R01.H01 is analytic in this note, not formalized as a Lean trace-norm theorem. R01.H02's finite coordinate equality and the finite moment bridge are kernel checked. No Wilson physical construction, phase bound, gravity theorem, continuum limit or mass gap has been established.
