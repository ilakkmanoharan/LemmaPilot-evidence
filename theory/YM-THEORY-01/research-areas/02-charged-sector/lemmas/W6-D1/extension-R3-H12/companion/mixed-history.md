---
title: "Mixed Wilson histories: exact forest-sign freedom and a residual bound"
author: "Ilakkuvaselvi Manoharan"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "2026-12-29"
id: "W6-D1.R3.H12.R1.H1-v0.1"
license: "CC BY 4.0"
---

## Finite statement

With R1 notation and β≥0, reveal quotient coordinates on Q and full links on R, where R may overlap Q (a full link already fixes its quotient). Let s and t be two plaquette sign fields. For a binary link transport λ, let d be the number of plaquettes on which t differs from s after the center change λ. Let d₀ be the unrestricted minimum and d_R the minimum over λ that vanishes on R. No restriction on λ arises from Q.

## Proof of exact mixed-history comparison

For each consistent fixed history, take any minimizing λ for d_R. Center multiplication preserves the full coordinates in R and all quotient coordinates, as well as the conditional reference described in R1. The two transformed Wilson exponents differ by at most 2βd_R pointwise since every real half-trace lies in [−1,1]. Integrate to obtain the conditional absolute log-normalizer ratio ≤ 2βd_R. The span of the log weight difference is ≤ 4βd_R; hence each directed KL is ≤ min(4βd_R, 2β²d_R²) by boundedness and Hoeffding's exponential-moment inequality. By the density-ratio range bound, TV ≤ tanh(βd_R) as in H11. The TV and KL compare the transported laws on the same conditional fiber.

If R is a forest, choose a vertex bit potential g whose edge coboundary equals λ on R: set the root of each tree to zero and propagate recursively. Replacing λ by λ+dg does not change its plaquette coboundary and makes λ vanish on R. Thus d_R=d₀, independently of the size, cycle structure or values of Q. In particular pure quotient histories have no restoration penalty even when Q is the entire lattice. When d₀=0 the matched-history conditional law is identical after transport.

## Exact forest signs

Given all quotient coordinates, the conditional sign weights from R1 are invariant under zₑ ↦ (−1)^(g(u)+g(v)) zₑ for arbitrary vertex bits g. A forest admits every prescribed sign change on R by this action. Therefore each pattern of signs on a forest has identical conditional mass 2^(−|R|), for every quotient vector. This is a precise uniform marginal, independent of the quotient vector; it makes no assertion that all unobserved edge signs are independent. Fixed full-link histories on cyclic R require the cycle criterion from H11.

## Limits

A charged loop L transforms by the product of center signs along L. The quotient records do not determine this product: a single center flip on a loop edge changes it while all quotient coordinates remain fixed. This demonstrates the precise information lost by quotient-only histories. The bound is a conditional comparison, not an identification of the user's physical endpoint, continuum gap or weak-coupling scaling. For adaptive selection, a separate argument must prove that the actual transcript disintegrates into these fibers with its selection mechanism; no arbitrary adaptive endpoint is claimed.

## Related work and attribution

P. de Forcrand and O. Jahn, Vortex free energies in SO(3) and SU(2) lattice gauge theory, https://arxiv.org/abs/hep-lat/0209060 (2002); Comparison of SO(3) and SU(2) lattice gauge theory, https://arxiv.org/abs/hep-lat/0211004 (2002). These establish related center/twist context; no novelty or priority is asserted. The preceding H11 analysis is the finite fixed-link comparison in YangMillsResearch PR #86.

Ilakkuvaselvi Manoharan — Independent Researcher, Naperville, Illinois, USA; ORCID 0009-0008-8073-5416. Research direction by owner; AI-assisted mathematical derivation, writing, synthetic implementation and audit. CC BY 4.0. Independent scientific review and formal kernel verification pending.
