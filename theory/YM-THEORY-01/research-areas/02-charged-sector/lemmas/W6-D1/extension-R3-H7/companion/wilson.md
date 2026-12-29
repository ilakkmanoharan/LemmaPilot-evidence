---
title: "Finite signed SU(2) Wilson Gibbs entropy from sequential reveals"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.88in
fontsize: 11pt
---

**W6-D1.R3.H7.R2.H1.** Conditional application of R1.H1, analytic; independently reviewable component of one parent scholarly record.

## Finite specification and proof

On a common finite set of independent links $E$, consider strictly positive Gibbs densities formed by exponentiating $\frac{\beta}{2}\sum_p\eta_p\operatorname{Re}\operatorname{Tr}U_p$ with fixed signs $\eta_p\in\{\pm1\}$, finite coupling and normalized product Haar. Require that a plaquette does not traverse a selected independent link twice. For each link $i$ and full complement, all terms depending on that link are a real linear functional of its four unit-quaternion coordinates: multiplication by a fixed quaternion and quaternion conjugation are real-linear, and the real trace is twice the scalar coordinate. Terms independent of $U_i$ cancel from its normalized conditional density. Therefore the full-rest law has precisely density $p_a(x)=e^{a\cdot x-\psi(\|a\|)}$ relative to Haar.

Use a common link ordering, and at each prefix $z$, choose a measurable coupling $\pi_i$ of the two hidden-complement laws. The conditional mixture comparison (R1.H1) gives the exact bound on each prefix conditional KL by expected full-rest staple KL at paired hidden environments. Factor each positive joint density as the product of its successive conditional densities. Taking the expectation under $P$ of the log ratio and applying the per-prefix bound yields
$$D(P\|Q)\le\sum_i\int\!\int D(p_{a_i(z,u)}\|p_{b_i(z,v)})\,d\pi_i(u,v\mid z)\,dP_{<i}(z).$$
Every prefix is under the same outer law $P_{<i}$ but the two hidden future environments can differ. This is not an algorithmic heat-bath mixing claim.

For any measurable map $T$ common to both finite configurations, projection/data processing gives $D(T_*P\|T_*Q)\le D(P\|Q)$. Applying the previously derived adaptive local radial and angular bounds to each pair gives the parent manuscript inequality. Their use is conditional on the exact staple parameters. No extra initial or residual term arises for the full joint link field starting from an empty prefix; additional random variables in any actual physical endpoint model are not silently discarded.

## Obstructions and tests

The product of conditional hidden laws is a measurable coupling but need not give volume-uniform cost. The number of revealed links is the full lattice link count. Neither uniform mixture coupling estimates nor identification of actual physical center-twist endpoint laws with the same endpoint map has been proved. The SU(2) representation here uses fixed center signs on a common finite link space, not a continuum construction or an assertion for arbitrary gauge groups. The finite discrete regression is not physical SU(2) data. The named Lean candidate `WilsonReveal.endpoint_cost_le` only combines an assumed endpoint inequality, assumed chain identity and per-step bounds; it proves neither Gibbs disintegration nor physics, and remains unexecuted.

## Related work

Wilson, *Phys. Rev. D* 10, 2445 (1974), [DOI](https://doi.org/10.1103/PhysRevD.10.2445); Kennedy and Pendleton, *Phys. Lett. B* 156, 393--399 (1985), [DOI](https://doi.org/10.1016/0370-2693(85)91632-6); project [H6 adaptive gate](https://github.com/ilakkmanoharan/YangMillsResearch/pull/66) and R1.H1. Standard inequalities are used with attribution; no independent novelty or mass-gap claim.
