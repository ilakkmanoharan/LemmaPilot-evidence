---
title: "Sharp six-face action cost and finite Wilson frustration density"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "29 December 2026"
---

**W6-D1.R3.H9.R1.H1-v0.1.** Hypothesis companion; analytically discharged on finite nondegenerate lattices, full formal theorem not verified.

## Required local result
Given six signed SU(2) elements with ordered product -I, put theta_j=arccos(Re Tr g_j/2) and u_j=1-cos(theta_j). In the unit quaternion representation, the real part of a product with angles alpha and beta is cos(alpha)cos(beta) minus the inner product of imaginary parts, and is at least cos(alpha+beta). Thus theta is subadditive when total angle is at most pi; otherwise theta<=pi supplies the inequality. Applying repeatedly gives sum theta_j>=pi.

If a single theta_j>=pi/2 then its action is at least one. Otherwise all six angles are in the interval of convexity of 1-cos(theta); Jensen at their mean, followed by monotonicity, gives
$$\sum_{j=1}^6 u_j\geq 6-3\sqrt{3}.$$
Because this constant lies strictly between zero and one, both cases suffice. All six elements equal to q=(cos(pi/6),sin(pi/6),0,0) attain equality. The reduction companion proves that for any odd cube sign pattern these equal signed elements are simultaneously realizable on that isolated cube.

## Global consequence
For a four-dimensional nondegenerate hypercubic lattice, any unoriented plaquette lies in at most four elementary three-cubes. Sum the local bound across the odd cubes. The per-plaquette incidence multiplicity is at most four and all u_j>=0; hence
$$\frac{6-3\sqrt{3}}{4}N_{\mathrm{odd}}\leq U_\sigma.$$
This is deterministic for every link configuration, so it persists under Gibbs expectation. It obstructs an assertion that the signed mean action per plaquette vanishes for arbitrary sign fields with positive odd-cube density. It does not imply that every link staple radius is small, nor rule out a coboundary gauge transformation for sign differences that are cube-closed.

## Verification and limits
experiments/cube_check.py tests noncommuting samples under all odd sign configurations and exact equality constructions to floating tolerance. formal/CubeBudget.lean provides two unexecuted scalar candidates (constant interval and incidence envelope implication), not a proof of subadditivity, geometry or lattice summation. See evidence/CHECKER_STATUS.md and the hypothesis matrix. H6-H8 remain finite research; sparse twist surfaces, uniform weak-coupling conditional estimates, physical endpoint representation and continuum mass gap remain open. No registered official target or external receipt. CC BY 4.0; no independent review or novelty claim. See parent for related-work sources and derivation of the partition-ratio bound.
