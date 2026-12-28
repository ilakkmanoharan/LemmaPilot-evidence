# UQSD-01.03: Quantum Locality, Unitary Propagation and Operational Graph Distance

Ilakkuvaselvi Manoharan | Independent Researcher | ORCID 0009-0008-8073-5416

28 December 2026 | Version 0.1 | CC BY 4.0 | Research note, not peer reviewed

## Abstract

This paper develops the finite-dimensional mathematical foundation for Universal Quantum Substrate Dynamics (UQSD). We prove disjoint-factor commutation for arbitrary complex matrices on finite tensor-product Hilbert spaces, unitary tensor products, invariant remote observables, and Born-probability conservation. In a separate single-excitation graph Hilbert space, we derive exact support propagation for time-dependent local unitary circuits. For a reflexive, symmetric connected transition relation, we construct edge-swap unitary circuits realizing every walk and prove that minimum controlled quantum arrival time equals shortest-path graph distance. This is operational reconstruction of a supplied interaction graph, not dynamical or Lorentzian spacetime emergence. Thirty-five named formal theorems compile with Lean 4.33.1 and pinned Mathlib; deterministic synthetic tests exhaust all 1,099 labeled simple graphs of one to five vertices and pass 144,204 assertions. These are supporting mathematical results, not a claim of new fundamental physics.

## 1. Background and questions

UQSD asks whether persistent quantum excitations, coherent propagation, geometry and physical records can arise from one microscopic interaction law. The earlier UQSD-01 integer-coordinate update theorem showed only that disjoint classical writes commute. Here we replace it with exact complex quantum operators. Related established work includes finite-speed bounds for quantum spin dynamics [1], causal unitary quantum cellular automata [2], and quantum causal graph dynamics [3]. The identities below are elementary or model-specific formal foundations; no originality over these established fields is asserted.

Q1: Do arbitrary operators on independent finite tensor factors commute? Q2: Do local unitary transformations preserve the norm and remote expectation values for arbitrary states, including entangled states? Q3: Can finite-speed propagation and an operational distance be derived from a permitted transition relation? Q4: Can the permitted relation, effective metric and propagating fields arise from a single autonomous, background-independent dynamics? The first three questions are answered in the stated finite models. Q4 remains open.

## 2. Definitions and model boundary

Model A (tensor-factor locality). Let a and b be finite types with decidable equality, and H_A = C^a, H_B = C^b equipped with the standard Hermitian inner products. In the orthonormal product basis H_A tensor H_B is C^(a x b). A and B are arbitrary complex square matrices on their respective factors; I denotes the identity. Define L(A) = A tensor I_B and R(B) = I_A tensor B by the Kronecker product. The dagger is conjugate transpose. A unitary certificate is U† U = I, sufficient in finite square dimensions. A pure state is a column vector psi, with total Born probability P(psi) = sum_i |psi_i|^2; normalized states satisfy P = 1. No physical location, nonzero minimum length, or tensor-factor emergence is proved by these definitions.

Model B (single excitation). Let V be a finite type with decidable equality, H = C^V, and basis |v>. This is not the many-body space tensor_v H_v. A relation R(i,j) means amplitude is allowed to transition from j to i in one step. U respects R if U_ij = 0 whenever not R(i,j). R is assumed reflexive and symmetric only when proving realizability and metric recovery; the support bound does not require either. Define Walk_R(0,i,j) iff i=j, and Walk_R(t+1,i,j) iff there exists k with R(i,k) and Walk_R(t,k,j). A chronological sequence U_1,...,U_t gives W_t = U_t ... U_1 with W_0 = I. The Lean list is stored latest gate first. Gates are complex unitary matrices with respect to R; arbitrary time-dependent gates are allowed. The connectedness hypothesis is that every ordered vertex pair admits a finite walk.

## 3. R1: Disjoint operator products and commutator

Hypotheses H1.1-H1.3: For all A, B, L(A)R(B) = A tensor B, R(B)L(A) = A tensor B and [L(A),R(B)] = 0. No Hermiticity or unitarity is needed.

Proof. In product basis, (A tensor B)_(i,k),(j,l) = A_ij B_kl. Matrix multiplication and finite-sum distributivity yield (A tensor B)(C tensor D) = (AC) tensor (BD). Set B and C to identities for the first product and reverse the factors for the second. Both equal A tensor B. Subtraction is zero. Fully formalized: left_right_product, right_left_product, disjoint_commutator, using Mathlib's existing mixed-product theorem.

This does not require product states: operator equality holds on every vector. It does not assert that interacting or overlapping operators commute. Pauli X and Z on one qubit give XZ = -ZX, hence a nonzero commutator.

## 4. R2: Unitarity and local measurement invariance

H2.1: If A†A = I and B†B = I then (A tensor B)†(A tensor B) = I. In particular L(U) is unitary. Proof: dagger distributes over Kronecker products, then mixed-product multiplication gives identity tensor identity. H2.2: If U and W are unitary, (UW)†UW = W†(U†U)W = I. Induction proves powers and finite gate products are unitary.

H2.3: A local unitary U leaves every remote observable R(B) invariant in the Heisenberg picture: L(U)†R(B)L(U) = R(B). By commutation, move R(B) past L(U), simplify L(U)†L(U), and obtain R(B). Sandwiching this identity with psi† and psi proves identical expectation values for every pure state, including entangled states. For any remote POVM effect B the probability is unchanged, so the local unitary cannot signal to the remote subsystem. Mixed states follow mathematically by convex combination or trace linearity, but this additional density-matrix generalization is not a Lean theorem in this packet. Postselection is not covered. The two systems may remain entangled.

## 5. R3: Conservation of probability

H3.1: For a column psi, the scalar (psi†psi)_*,* has real part sum_i normSq(psi_i), since each star(psi_i) psi_i is the real nonnegative squared modulus. H3.2: (U psi)†(U psi) = psi†U†U psi = psi†psi for a unitary U. Taking real parts proves P(U psi) = P(psi). H3.3: A finite sequence of such gates conserves total Born probability by H2.2. The exact real probability sum is formalized, not merely a symbolic norm. This supplies quantum probability conservation as a consequence of assumed unitarity, not a derivation of the Born rule or fundamental conservation of energy.

## 6. R4: Causal support of graph quantum evolution

H4.1: If U respects relation R and M respects S, then UM respects relational composition T(i,j) iff there exists k with R(i,k) and S(k,j). Proof: failing T, for each k at least one factor U_ik or M_kj is zero; their products and finite sum are zero.

H4.2: By induction using H4.1 and the identity matrix, U^t respects Walk_R(t). Any nonzero transition amplitude therefore implies a walk of exactly t steps. The same proof applies to W_t = U_t ... U_1 when each U_s respects R. Unitarity is not necessary for this support theorem, but is necessary for the closed quantum system interpretation and probability result.

H4.3: If the graph is connected, let d_R(i,j) be the least t with Walk_R(t,i,j). Then t < d_R(i,j) implies (W_t)_ij = 0. This proves a strict discrete causal cone for one excitation under the stated local-gate dynamics. It does NOT prove a strict cone for arbitrary continuous Hamiltonian evolution exp(-itH): powers of a graph-local H can spread to distant sites and exponential tails may appear [1]. Neither does single-excitation support prove general many-body signaling bounds.

## 7. R5: Graph metric from walks

H5.1: Walks concatenate: a walk of length m from k to i and a walk of length n from j to k give a walk of length m+n from j to i, by induction. Every edge gives a length-one walk. Under R symmetry, reversing a walk preserves its length, proved by induction using concatenation. For connected R, natural-number well-ordering yields an attained least length d_R.

H5.2: The distance is zero iff i=j because Walk_R(0,i,j) iff i=j. Reversal and minimum comparison give symmetry. Concatenating minimum walks supplies triangle inequality d_R(i,j) <= d_R(i,k)+d_R(k,j). These establish a discrete metric on V, provided connectedness and symmetry. A disconnected graph instead has infinite distances across components; this extension is not the metric definition formalized here.

## 8. R6: Controlled operational reconstruction

Let Arrival_R(t,i,j) mean there exists a length-t list of R-respecting unitary gates whose product W has W_ij != 0. H6.1: Arrival implies Walk by R4.

H6.2: Conversely take any walk j=v_0,...,v_t=i. For each step define a permutation sigma swapping v_(s-1) and v_s, fixing all other vertices (identity for a self-loop). The matrix P_sigma has entries 1 if row = sigma(column) and 0 otherwise. Its columns are a permutation of the orthonormal basis, hence P_sigma†P_sigma=I. R is reflexive (fixed vertices) and symmetric (both directions of the swap); thus P_sigma respects R. Products map the initial basis vector to the successive walk vertex, ending at |i> with amplitude exactly 1. The Lean proof constructs the gate list by induction and proves these facts for arbitrary finite V.

H6.3: Arrival_R(t,i,j) iff Walk_R(t,i,j). Therefore min{t: Arrival_R(t,i,j)} = d_R(i,j). The minimum is attained by a unit-amplitude transfer and every shorter circuit has zero amplitude. This provides an operational distance using only controllable quantum propagation, in units of gate steps. Its triangle and symmetry laws follow from R5; no coordinates or edge lengths are supplied beyond the permitted relation. The result is not valid for arbitrary fixed U: U=I on a connected graph never transfers an excitation to another vertex. Interference can also cancel an allowed path, as H^2=I for the Hadamard gate illustrates. The minimum quantifies over all permitted gate sequences, not trajectories of a single autonomous law.

## 9. Formal verification and reproducibility

The Lean file lean/QuantumLocality.lean imports Mathlib's Kronecker, conjugate transpose and complex finite-sum APIs. The compiler and kernel accepted all 35 named theorem declarations and the axiom audit reports only propext, Classical.choice and Quot.sound (or subsets; one theorem uses none). No sorryAx, custom axiom or admitted declaration occurs in the accepted file. See evidence/lean.log for exact output, and REDUCTIONS.md for the theorem-to-hypothesis map. Lean 4.33.1 commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6; Mathlib commit 0df444a360eaa60ab8c11dca51a86af692955474. The final compile timestamp is in the log. Earlier failed attempts (rectangular identity rewrite, complex summation lemma naming, permutation delta equality) were corrected before final verification. No hosted CI result is inferred from local compilation.

Reproduce in a Lean environment with the pinned Mathlib revision: lake update; lake exe cache get; lake env lean lean/QuantumLocality.lean. Run python experiments/check.py with NumPy 2.3.5. Run sha256sum -c SHA256SUMS against the released payload. See LEAN_AUDIT.md and RELEASE.md.

## 10. Synthetic regression evidence

Seed 103; absolute and relative tolerance 1e-12 for numerical comparisons. 320 pairs of random complex matrices (factor dimensions 1-4) test tensor products, commutators, unitary composition, conservation and remote expectations. All 1,099 labeled simple undirected graphs on 1-5 vertices were exhaustively enumerated; 772 connected instances. For every reachable ordered pair, BFS constructs a shortest path and its swap sequence transfers amplitude exactly 1 (maximum error 0). Random edge-local complex two-mode mixing circuits check locality, zero outside the causal cone and unitarity. Metric tests check separation, symmetry and triangle inequalities. Five explicit counterexample/entanglement tests delimit the claims. Total: 144,204 assertions passed. These are mathematical regression experiments, not laboratory measurements, empirical support for quantum gravity or evidence of a new force. Floating-point tests supplement, not replace, kernel verification.

## 11. Open hypotheses and next research objective

UQSD-01.04: Graph-independent quantum algebra reconstruction. Define an autonomous unitary update family without a supplied graph and recover a local relation from operational algebraic influence; prove relabeling equivariance, a nondegenerate metric on causally connected components, and stability under coarse-graining. This is a genuinely new requirement beyond the present result. One candidate relation permits i->j when a local perturbation at i changes some expectation at j within one step. Specify local algebras without presupposing a preferred tensor factorization; distinguish basis-dependent matrix support from invariant algebraic influence. Demonstrate a controlled example and counterexamples where factor ambiguity, state dependence or inaccessible interactions defeat uniqueness.

Additional unresolved objectives: general many-body local commutator bounds; a single autonomous graph-changing rule compatible with unitarity and gauge constraints; continuum Lorentz invariance and metric signature; emergent curvature and Einstein dynamics; physical excitations reproducing observed matter and radiation; and experimentally distinguishable predictions. A tensor-product representation, discrete gate count and graph metric alone establish none of these. The operational reconstruction theorem supplies a reproducible finite baseline for subsequent work.

## References

[1] S. Bravyi, M. B. Hastings, F. Verstraete. Lieb-Robinson Bounds and the Generation of Correlations and Topological Quantum Order. Physical Review Letters 97, 050401 (2006). https://doi.org/10.1103/PhysRevLett.97.050401

[2] P. Arrighi, V. Nesme, R. Werner. Unitarity plus causality implies localizability. Journal of Computer and System Sciences 77 (2011). https://arxiv.org/abs/0711.3975

[3] P. Arrighi, S. Martiel. Quantum causal graph dynamics. Physical Review D 96, 024026 (2017). https://doi.org/10.1103/PhysRevD.96.024026

[4] The Mathlib community. Lean mathematical library, revision 0df444a360eaa60ab8c11dca51a86af692955474. https://github.com/leanprover-community/mathlib4

## Disclosure and publication metadata

The UQSD conceptual direction and research objectives are supplied by the named author. AI assistance (ChatGPT) developed the mathematical reductions, drafted this research note, wrote and executed formal proofs, and conducted synthetic tests. Independent human review of this particular manuscript has not been attested. Standard mathematical identities are not asserted as discoveries. CC BY 4.0 applies to the original manuscript where permitted; Mathlib retains its own license. DOI not assigned; no peer review or external acceptance implied. Keywords: finite quantum systems, operator locality, discrete quantum walks, operational graph metric, formal verification.
