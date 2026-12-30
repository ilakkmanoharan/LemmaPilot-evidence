# Rare-event obstruction to uniform relative moments: a Lean-verified conditional Wilson bridge criterion

**YM-WB-CM-01 | v1.0 | 30 December 2026**  
Ilakkuvaselvi Manoharan — Independent Researcher, Naperville, Illinois, USA  
ORCID: 0009-0008-8073-5416. Preprint, not peer reviewed. AI-assisted research drafting and formalization. Manuscript: CC BY 4.0.

## Abstract

This note separates the geometric and measure-theoretic ingredients of a possible finite Wilson bridge obstruction from the presently unproved physical realization. We give explicit rational upper and lower bounds for a scalar exponent on a unit-quaternion coordinate domain and a general rare-event criterion showing that no finite uniform relative p-moment bound can hold for any fixed real p > 1 when reference event mass tends to zero while its density-weighted mass stays bounded below. Eleven declarations were checked by Lean 4.19.0 against a pinned Mathlib revision. The physical SU(2) conditional lattice law, Haar normalizer, two-residual disintegration and concentration limits are not proved here. This note makes no claim about the continuum Yang–Mills mass gap, novelty over existing inequalities, or upstream acceptance.

## 1. Questions and definitions

Q1: Can a scalar candidate Wilson bridge exponent be separated on positive-coordinate, far-coordinate and small-chord regions by rational constants? Q2: Which precise measure-theoretic premise suffices to rule out a uniform relative p-moment? Q3 (open): do actual admissible Wilson conditional laws realize the required premise?

Let x, z, r be real, with -1 <= x <= 1, z >= 0, z^2 <= 1-x^2, r >= 0 and r^2 = 2+2x. This is the domain Geometry in the Lean source; for unit-quaternion coordinates x is a scalar coordinate, z an absolute transverse coordinate and r a chord length. Define F = x/10 + z - r. This is a scalar model, not a definition of a lattice Gibbs law.

## 2. R1. Geometric reduction

R1.H1: -1+1/20+1/20+1-1+1 = 1/10. R1.H2: x >= 0 implies F <= -3/10. Indeed z <= 1 and r >= 7/5; the bound follows from x <= 1. R1.H3: r <= delta implies F >= -1/10-delta, since x >= -1 and z >= 0. R1.H4: x >= -1/2 implies r-z >= (1+x)/4. Here r >= 1, z <= r, r+z <= 4(1+x), and (r-z)(r+z) >= (1+x)^2; divide by the positive sum. R1.H5: using H4 gives F <= -7/40. R1.H6: x >= 1/2 implies z <= 7/8 and r >= 17/10, hence F <= -29/40. R1.H7: at x=1/4, with nonnegative z,r and z^2=15/16, r^2=5/2, z >= 19/20 and r <= 8/5, so F >= -5/8. R1.H8: the strict rational separations -3/10 < -3/20, -7/40 < -1/8 and -29/40 < -5/8 hold. These are exact consequences of the specified domain, not Haar-integral results.

## 3. R2. Event-to-moment reduction

Let (mu_n) be measures on a common measurable space, E_n subsets, and D_n measurable functions into the extended nonnegative reals. For p,q Holder-conjugate, R2.H1 proves the event inequality:
integral_E D d mu <= (integral D^p d mu)^(1/p) * mu(E)^(1/q).
Apply Holder to D and the constant one in the restricted measure, then use monotonicity of the nonnegative integral under measure restriction. The Lean statement requires no probability normalization; it uses the correct extended nonnegative integral.

R2.H2: if mu_n(E_n) tends to zero and eventually integral_E_n D_n d mu_n >= 1/2, then there is no finite extended-nonnegative K with integral D_n^p d mu_n <= K for all n. Suppose such K exists. The event bound is at most K^(1/p) mu_n(E_n)^(1/q); since K is finite and both exponents are positive this tends to zero. Eventually it is strictly less than 1/2, a contradiction. R2.H3 specializes to every fixed real p>1 by choosing the conjugate exponent. The result applies to normalized reference probabilities and their measurable density ratios when those premises are verified. Without them no obstruction is inferred; for instance D=1 does not force divergence.

## 4. Scope and decisive open obligations

The scalar bounds can guide a future concentration argument, but do not establish an event limit. To instantiate the criterion for an actual finite Wilson bridge, separately define the admissible lattice and quenched boundary, establish the exact SU(2) conditional action and normalized Haar-cap measures, derive the two-residual disintegration and density, show reference event mass vanishes and residual weighted event mass is eventually at least 1/2, and prove compatibility with the intended physical hypothesis. These physical tasks remain open here. The complete physical obstruction and mass gap are not certified; no external problem registration or reviewer verdict is implied. Any broader candidate should be reviewed independently before a claim of novelty or full formalization.

## 5. Reproduction and verification

The accompanying Obstruction.lean has 11 named declarations and #print axioms commands. Toolchain leanprover/lean4:v4.19.0; Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. From the packet, run lake update, lake exe cache get, and lake env lean Obstruction.lean; check SHA256SUMS and the eleven axiom reports. The successful source commit is a8001113dd066b524422533fc0a0ac8b945c6476; Actions run 52825673411, job 163522298556, completed 2026-12-30 at 19:42 UTC. All eleven verdicts reported only propext, Classical.choice and Quot.sound. The formal file contains no admitted proof. Prior cache and compilation failures were repaired; see receipt. Repository mirrors preserve the verified source bytes, not independent kernel replays.

Evidence: https://github.com/ilakkmanoharan/YangMillsMassGapLab/actions/runs/52825673411/job/163522298556

## References and background

K. G. Wilson, “Confinement of quarks,” Physical Review D 10 (1974), 2445–2459, doi:10.1103/PhysRevD.10.2445 (background for the Wilson action, not a claim of precedent for this obstruction). Mathlib, MeasureTheory.Integral.MeanInequalities and Analysis.SpecialFunctions.Pow.Continuity, pinned revision above. Standard Holder inequality is established mathematical background; the contribution here is its explicit, reusable checked conditional interface and rational bound package.
