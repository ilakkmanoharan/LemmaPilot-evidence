---
title: "Center-sign transport with fixed revealed links on periodic Wilson lattices"
author: "Ilakkuvaselvi Manoharan"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "2026-12-29"
id: "W6-D1.R3.H11-v0.1"
license: "CC BY 4.0"
---

## Abstract

An unrestricted center-sign transport can change links already exposed in a Wilson common-history comparison. This finite study identifies exactly when a specified residual sign field survives fixed-link conditioning: the parity of an unrestricted transport on revealed graph cycles must agree with a single four-bit winding character. A forest never obstructs transport. For a general revealed set we bound the additional residual plaquette count by six times the minimum revealed-link mismatch, with a computable spanning-forest certificate and a sharp all-fixed example. The resulting conditional log-normalizer, KL and total variation bounds apply uniformly to matched fixed link values. This is a deterministic finite analytic argument, not a kernel-verified theorem or a solution of the continuum Yang-Mills mass gap.

## Problem and dependencies

On a finite rectangular periodic four-torus with side lengths at least three, represent plaquette signs and link center flips by binary cellular cochains. The preceding H10 result identified the minimum residual count for closed relative signs via its six flux classes. Conditioning on some exact link coordinates changes the permitted transport group. Write f for any relative plaquette sign field, λ for a binary link field, d for the coboundary, and R for the revealed subset. The residual is f+dλ. The fixed transport requirement is λ|R=0. The unrestricted and restricted minima d₀ and d_R exist by finiteness. When f is closed, H10 supplies d₀; when f is not closed one can still choose a minimizer.

## Reduction R1: reveal-graph obstruction

For any attainable residual t choose λ₀ satisfying f+t=dλ₀. The possible witnesses differ by closed 1-cochains. Every closed 1-cochain is a vertex coboundary plus a four-direction seam character: the integral of the cochain around coordinate loops fixes the four periods, and removing those periods gives a path-independent integral on the torus. See the standalone reduction for the elementary-square and spanning-tree proof.

The revealed graph (V,R) has a binary cycle space. The functional b(C)=Σ_{e∈C}λ₀(e) must equal α·w(C), where w is the four-bit winding map and α is one global character. This is necessary by telescoping vertex potentials. It is sufficient by selecting a spanning forest, integrating the adjusted edge values on its trees, and requiring the fundamental chord equations. Equivalently b vanishes on ker w, so it extends from im w to a linear functional on F₂⁴. Each cycle component uses the same α, even when the revealed graph is disconnected. The forest case imposes no cycle equations. These assertions describe a particular residual t, not a unique minimizer.

## Hypothesis H1: restoration cost and transport of conditionals

Select t with |t|=d₀. Let q_star be the smallest number of revealed sign mismatches among witnesses of this same residual. Removing those mismatches means adding a revealed-supported cochain b with |b|=q_star. The residual changes by db, which has at most six plaquettes per changed link. Consequently

$$
d_0\leq d_R\leq d_0+6q_*.
$$

One can upper bound q_star by optimizing the number of mismatched chords over 16 seam characters after integrating along a chosen revealed spanning forest. This is polynomial in finite graph size after the fixed 16-character enumeration; it need not compute q_star exactly. The original λ₀ also gives a direct certificate. If R is a forest, q_star=0. The coefficient six is sharp when all links are fixed and f=d1_e: the unrestricted distance is zero, the restricted distance is six and q_star=1. Failure to transport the selected t does not exclude another unrestricted minimizer.

For matched fixed values x on R, the Wilson law on hidden links is a positive conditional density with respect to product Haar. Center multiplication supported on hidden links preserves each conditional fiber and its reference measure. If the residual count of this transport is d, the difference of the two Wilson exponents is bounded by 2βd in absolute value for β≥0. The normalizer ratio, both oriented KL divergences and TV satisfy

$$
|\log Z_1(x)-\log Z_2(x)|\leq 2\beta d,
$$

$$
D_{KL}\leq\min(4\beta d,2\beta^2d^2),\qquad TV\leq\tanh(\beta d).
$$

The KL inequalities follow from boundedness and the Hoeffding exponential-moment bound. The TV inequality follows by bounding the density ratio's range ratio by exp(4βd) and maximizing the integrated chord bound for its positive deviation from one. The standalone H1 manuscript supplies these details and sharpness. In the exact compatible case d=0 the transported conditional densities are identical. The constants do not depend on x, but no mismatched-history or marginal equivalence is asserted.

## Evidence, status and next research

The deterministic checker `experiments/fixed_reveal_check.py` compares the spanning-forest graph algorithm against independent Gaussian elimination of the hidden-link system on tori of sizes 3×3×3×3, 3×3×3×4 and 3×3×4×4. It records 240 agreement cases (149 compatible and 91 incompatible), 60 forest witnesses, 240 restoration checks and nine all-fixed sharp examples. These are exact finite synthetic bitset calculations, not Monte Carlo SU(2) observations and not a proof of the analytic statements.

The pinned Lean candidate consists of scalar bound-transfer declarations only. Neither Lean nor Lake is installed in the available local runner; no kernel or axiom result is observed. The full graph/cochain and Gibbs arguments are analytical, and independent scientific review remains pending. No external eligible registered proof target or official submission is demonstrated.

The next decisive problem is to control q_T or a more localized hidden-link correction for the actual W6-D1 common-history revealed sets and sign patterns, where the law of the reveals is itself physical. A large graph cycle obstruction may persist even if global flux vanishes; the deterministic 6q estimate provides no uniform weak-coupling scaling. Actual endpoint representation, initial and residual costs, and continuum OS reconstruction remain open.

## Related work and attribution

Center twists and vortex free energies on the torus are well-established. P. de Forcrand and O. Jahn, [Vortex free energies in SO(3) and SU(2) lattice gauge theory](https://arxiv.org/abs/hep-lat/0209060), discuss twist free energies. N. Sale, B. Lucini and J. Giansiracusa, [Phys. Rev. D 107, 034501](https://doi.org/10.1103/PhysRevD.107.034501), study center vortices and deconfinement using persistent homology and twisted actions. H11 is an explicit fixed-reveal adaptation of elementary cochain topology and likelihood inequalities, not a claim that twist topology or spanning-tree methods are new. No exhaustive priority search or independent referee approval has been completed.

Author: Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA; ORCID 0009-0008-8073-5416. Research direction and attribution by owner; AI-assisted derivation, writing, synthetic implementation and audit. CC BY 4.0 for this authorized research manuscript.
