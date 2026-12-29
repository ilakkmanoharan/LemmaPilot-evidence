---
title: "Quotient-coordinate disintegration of a finite signed Wilson law"
author: "Ilakkuvaselvi Manoharan"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "2026-12-29"
id: "W6-D1.R3.H12.R1-v0.1"
license: "CC BY 4.0"
---

## Statement and scope

Consider a finite periodic four-dimensional Wilson lattice, with independent normalized Haar reference on oriented SU(2) links, one orientation per link and β≥0. The plaquette sign field is s and the exponent is β times the sum of sₚ times the real half-trace of Uₚ. The covering map π: SU(2) → SO(3) identifies u and −u. Choose a Borel section a of π, for instance using the first nonzero quaternion coordinate to select a representative. Write Uₑ = zₑ a(xₑ), where xₑ = π(Uₑ) and zₑ ∈ {−1,+1}.

## Proof: conditional sign law

Haar pushes forward to normalized SO(3) Haar, by uniqueness of invariant probability. On each inverse-image pair, the uniform counting law is a disintegration: the integral of a test function equals the integral of its two-point orbit average, since left multiplication by −1 preserves Haar. Taking products gives independent uniform sign variables under the Haar reference conditional on all quotients. This avoids needing a continuous global section.

Set Jₚ(x) = β sₚ Re Tr(a(x)ₚ)/2, with inverses of chosen link representatives where orientation requires. The sign of the inverse equals the original sign. The center commutes with each representative. Consequently the exact conditional Wilson sign law is proportional to

$$
\exp\left(\sum_p J_p(x)\prod_{e\in\partial p} z_e\right).
$$

The reference is normalized counting measure on the finite sign cube. The quotient density is the sign partition function, normalized over the product quotient Haar measure. This establishes an actual finite Wilson marginal, not a synthetic substitution.

For a fixed subset Q of quotient-revealed links, Fubini disintegrates the remaining links with product Haar and the revealed quotient fibers with uniform signs. The conditional density is positive for every chosen value of Q, with respect to this reference. Thus a fixed center translation of any links preserves this mixed reference and every quotient coordinate, including those around cycles. A Borel section only chooses coordinates and does not affect the underlying law.

## Implication and boundary

The conditional sign law can retain long-range correlations and negative effective couplings. The representation neither proves weak-coupling screening nor permits replacement of fundamental charged observables by quotient observables. A cycle may change its fundamental trace under a center translation while every quotient coordinate is identical. R1 feeds the mixed-history comparison in R1.H1.

## Related work and attribution

P. de Forcrand and O. Jahn, Vortex free energies in SO(3) and SU(2) lattice gauge theory, https://arxiv.org/abs/hep-lat/0209060 (2002); Comparison of SO(3) and SU(2) lattice gauge theory, https://arxiv.org/abs/hep-lat/0211004 (2002). These establish related center/twist context; no novelty or priority is asserted. The preceding H11 analysis is the finite fixed-link comparison in YangMillsResearch PR #86.

Ilakkuvaselvi Manoharan — Independent Researcher, Naperville, Illinois, USA; ORCID 0009-0008-8073-5416. Research direction by owner; AI-assisted mathematical derivation, writing, synthetic implementation and audit. CC BY 4.0. Independent scientific review and formal kernel verification pending.
