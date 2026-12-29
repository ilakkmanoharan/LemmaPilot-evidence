---
title: "Quotient and forest mixed histories in finite signed SU(2) Wilson comparisons"
author: "Ilakkuvaselvi Manoharan"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "2026-12-29"
id: "W6-D1.R3.H12-v0.1"
license: "CC BY 4.0"
---

## Abstract

A full revealed-link cycle can obstruct center transport even at zero unrestricted residual distance. We separate full link observations from center-invariant quotient observations. The exact Haar disintegration gives a conditional binary sign system with Wilson-dependent weights. For mixed fixed histories, only fully revealed links constrain transport: quotient coordinates never impose a center-sign constraint. Fully revealed forest signs are uniform conditional on all quotient coordinates, and if the full-link subset is a forest, the unrestricted residual bound is recovered for arbitrary quotient reveals. This supplies a precise finite Wilson history construction, not an identification of the physical charged-sector endpoint or a continuum mass-gap proof.

## Research question and predecessor

H11 gives the fixed full-link cycle-character criterion and a restoration penalty d_R≤d₀+6q*. Can a genuinely Wilson-distributed common history avoid that penalty without ignoring the charged information? We establish an exact conditional comparison for a mixed observation scheme and exhibit the information it does not preserve.

## R1: exact disintegration

Assume β≥0. For every link Uₑ choose xₑ=π(Uₑ) in SO(3) and a representative a(xₑ), then Uₑ=zₑ a(xₑ) with zₑ a center sign. The product Haar reference is exactly product quotient Haar times independent uniform signs, by averaging over the two-element center and invariance of Haar. Multiplication of plaquettes shows that given all x the positive sign weight is

$$
\exp\left(\sum_p J_p(x)\prod_{e\in\partial p}z_e\right),
$$

where Jₚ=β sₚ Re Tr(a(x)ₚ)/2. This is a derived finite Wilson law, not an independently postulated Z₂ model. Integrating signs gives the actual quotient marginal. The standalone R1 paper supplies the Borel section argument and partial quotient disintegration.

## R1.H1: mixed-fiber transport and uniform signs on a forest

For fixed sets Q of quotient observations and R of full-link observations, a center transport leaves all quotient observations unchanged but must vanish on R. Product Haar disintegration on the remaining links is invariant under any such translation. The minimum number of residual plaquettes is exactly the H11 restricted minimum d_R, unchanged by Q. For fixed consistent history x, the exponent difference is bounded by 2βd_R. Therefore the absolute difference of conditional log normalizers is ≤2βd_R, each directed KL ≤min(4βd_R,2β²d_R²), and TV ≤tanh(βd_R) for the transported conditional fiber measures. These follow by likelihood comparison with the same reference, bounded-span Hoeffding and the range-ratio bound (see H11).

If R is a forest, any edge bit assignment on R is a vertex coboundary restricted to R, by recursive root-to-vertex integration. Add this coboundary to a minimizing unrestricted transport. Its plaquette residual is unchanged, while the modified transport fixes R. Consequently d_R=d₀ even if Q contains every cycle or all lattice links. For zero d₀, the fiber comparison is exact after transport.

The conditional sign model also has exact vertex-center gauge symmetry. Each sign pattern on R is related to any other by a vertex bit potential, so the sign pattern on R given the entire quotient vector is uniform, independent of that vector. This does not establish independent signs on cycles or screening. The companion proof states the precise mixed-history assumptions and bounds.

## Evidence and interpretation

The deterministic synthetic integer factor model on a planar 2×2 square system checks four quotient-like strata with four plaquette fields each. Exhaustive enumeration of 4096 sign states yields 4096 forest marginal equalities, 262144 gauge equalities, 327680 transport pointwise equalities and 80 partition equalities. These are exact arithmetic tests of the algebraic mechanism, not SU(2) samples or empirical evidence.

Two scalar Lean candidates are included with Lean 4.19.0 and Mathlib commit c44e0c8ee63ca166450922a373c7409c5d26b00b. The local runner has neither Lean nor Lake; no kernel or declared axiom verdict was obtained. They only target scalar monotonicity/zero transfer, not Haar disintegration, conditional distributions or the full theorem.

## Open physical obligations

The fundamental half-trace along a closed loop changes sign when a single loop link is center-flipped, while its entire quotient history is unchanged. Hence a quotient-only history cannot in general reconstruct the charged Wilson endpoint. Construct a physical common-history coupling that preserves the necessary lift information without incurring uncontrolled cycle frustration, then estimate weak-coupling block costs and prove endpoint equivalence. The current analytic result applies to fixed mixed observation sets; adaptive history selection needs separate disintegration. A continuum construction, uniform gap, and external target acceptance remain open.

## Related work and attribution

P. de Forcrand and O. Jahn, Vortex free energies in SO(3) and SU(2) lattice gauge theory, https://arxiv.org/abs/hep-lat/0209060 (2002); Comparison of SO(3) and SU(2) lattice gauge theory, https://arxiv.org/abs/hep-lat/0211004 (2002). These establish related center/twist context; no novelty or priority is asserted. The preceding H11 analysis is the finite fixed-link comparison in YangMillsResearch PR #86.

Ilakkuvaselvi Manoharan — Independent Researcher, Naperville, Illinois, USA; ORCID 0009-0008-8073-5416. Research direction by owner; AI-assisted mathematical derivation, writing, synthetic implementation and audit. CC BY 4.0. Independent scientific review and formal kernel verification pending.
