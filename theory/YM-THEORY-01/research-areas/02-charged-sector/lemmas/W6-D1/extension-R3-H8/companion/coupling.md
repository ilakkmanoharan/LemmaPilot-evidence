---
title: "A measurable prefix-dependent coupling for signed Wilson perturbations"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
---

**W6-D1.R3.H8.R1-v0.1.** Reduction and analytic coupling construction; independent review unrecorded. This companion contains the prerequisite to the localized entropy theorem rather than a duplicate scholarly record.

## Statement
On a finite common independent-link SU(2) lattice with identical fixed boundary values and at most six nondegenerate plaquettes per link, let P,Q differ only by fixed plaquette signs at the same beta. Let f_i count changed signs incident to i, C_ij=beta n_ij for the shared-plaquette count of distinct links, C_ii=0, and rho=18 beta < 1 with beta nonnegative. Define d by the convergent series of C powers applied to beta f. At every common prefix z, for any nonempty suffix S there exist measurable finite-time pair laws of its two exact conditional Gibbs distributions whose mismatch probabilities obey
$$p^{(t)}\le d_S+R^t\mathbf{1},\quad R=(1-1/m)I+C_{SS}/m,$$
where m is the cardinality of S. The right error vanishes as t increases, uniformly over prefix values.

## Proof
Positive continuous densities on the compact finite product give everywhere-defined conditional densities by ratios of marginal integrals. The one-link conditionals are Haar tilts. Changing another link j affects at most n_ij bounded plaquette terms; changing all differing signs affects at most f_i. The oscillation in the log perturbation is bounded respectively by 4 beta n_ij and 4 beta f_i. Interpolating the normalized positive densities exponentially, the derivative of the probability of a measurable event is its covariance with the log perturbation. Writing this as event probability times complementary probability times the difference of conditional means gives absolute value <= one quarter of the oscillation. Integrating yields the corresponding TV bound; a telescoping sequence through differing environments adds the coordinate effects.

The coupled Gibbs scan chooses the same uniformly random suffix link and maximally couples its two full-rest conditionals. Construct a maximal coupling directly: common mass on the diagonal using the pointwise minimum of densities, plus the product of normalized residual densities weighted by the residual mass. If residual mass is zero, omit that part. This construction is measurable in prefix and environments since the conditional densities are positive continuous and integrals measurable. Start with independent draws from the two exact stationary conditional suffix laws. Each marginal is unchanged under each heat-bath update.

Let p denote linkwise mismatch probabilities. A coordinate is refreshed with probability 1/m and otherwise retains its value, hence p(next)<=R p+beta f_S/m. The global geometric envelope satisfies d=beta f+C d, so its restriction is a supersolution to this submatrix recurrence. Since p(0)<=1, induction gives the displayed bound. The norm of R is at most 1-(1-rho)/m because every row of C sums to at most 18 beta. Thus its powers vanish. For H7, project each finite-time coupling onto the unrevealed complement excluding the next link. This has exactly the required two marginals. No limiting measurable coupling need be selected; apply the scalar cost comparison for every finite t, then let the explicit error go to zero.

## Limits and reproduction
This is a self-contained specialization of the classical Dobrushin comparison method, not a new general coupling theorem. It is valid only under the strong-coupling row condition; common-prefix conditioning does not remove that assumption. The binary plaquette enumeration in the batch checks finite graph envelopes but is not physical data. No Lean kernel verdict for this analytic coupling. See parent manuscript, matrix and evidence.

## References
- [Rebeschini and van Handel, Comparison Theorems for Gibbs Measures](https://arxiv.org/abs/1308.4117).
- [H7 finite Wilson coupled reveal](https://github.com/ilakkmanoharan/YangMillsResearch/pull/72).
- [Wilson (1974)](https://doi.org/10.1103/PhysRevD.10.2445).

CC BY 4.0; AI assistance disclosed; scientific review pending.
