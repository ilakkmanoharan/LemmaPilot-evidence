---
title: "Strong-coupling spatial screening of relative entropy for a signed Wilson law"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
---

**W6-D1.R3.H8.R1.H1-v0.1.** Conditional analytic result with the exact finite-volume hypotheses of companion R1. No continuum proof or official checker acceptance.

## Statement and assumptions
For the pair of finite signed SU(2) Wilson laws P,Q of R1, let A be any link subset and let rho=18 beta<1 with beta nonnegative. Let d solve d=beta f+C d by its convergent nonnegative series. Then
$$D(P_A\Vert Q_A)\le 12\beta\sum_{i\in A}d_i.$$
In particular, the whole-field bound is at most 48 beta squared |F|/(1-rho). At graph distance r from the support of f, the observed-field entropy is at most 72 beta squared |A| rho^r/(1-rho). The beta=0 case has zero cost.

## Derivation
Order A first, fixing a common prefix at every reveal. H7's conditional mixture comparison bounds relative entropy of the next marginal by expected relative entropy of the two full-complement kernels under any coupling of their hidden-complement laws. R1 supplies a family of such exact-marginal couplings with mismatch envelope d plus a vanishing finite-time error.

The log partition of a Haar unit-vector tilt has Hessian equal to its covariance. For any direction v, variance of v dot X is at most the squared norm of v, since X has unit norm. Integrating the Hessian along the straight segment gives the Bregman relative-entropy bound by half the squared parameter displacement. The staple vector contribution of each signed incident plaquette has norm beta. A changed sign or differing other coordinate can change a single contribution by at most 2 beta; unchanged contributions cancel. With M affected incident plaquettes, M<=6 and M<=f_i+sum over hidden j of n_ij times mismatch indicator. Thus half the squared displacement is at most 2 beta squared M squared, at most 12 beta squared M. Take the coupled expectation, then let the explicit R1 error vanish. Because C=beta n and d=beta f+C d, the conditional entropy is bounded by 12 beta d_i. The chain rule over A gives the statement without assuming the next marginal is itself a full-rest conditional.

The column norm of C is at most rho by symmetry, hence summing the geometric series gives sum d_i<=beta sum f_i/(1-rho). Each flipped plaquette contains at most four links, giving the whole-field result. If A is far from changed plaquettes, terms C^k f vanish at A for k<r. Bound the remaining terms by 6 rho^k in the maximum norm and sum. For disconnected links all terms vanish. By projection, a common measurable endpoint observable supported in A inherits the bound.

## Scope
This is a finite fixed-beta statement. It does not establish the matching charged physical endpoint, strong-coupling applicability to the weak-coupling continuum limit, or a uniform bound for an increasing flip-set or growing observed subset. No novelty claim for the underlying entropy inequalities or Dobrushin method. The exact local-hash and per-declaration status are recorded in the matrix. Lean candidates only address scalar arithmetic; unexecuted.

## References
- [H7 exact coupled reveal](https://github.com/ilakkmanoharan/YangMillsResearch/pull/72).
- [R1 classical comparison background](https://arxiv.org/abs/1308.4117).
- [Wilson (1974)](https://doi.org/10.1103/PhysRevD.10.2445).

CC BY 4.0; research direction by author, substantial AI-assisted derivation and writing; independent review pending.
