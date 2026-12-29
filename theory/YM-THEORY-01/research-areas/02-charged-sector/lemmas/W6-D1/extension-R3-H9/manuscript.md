---
title: "A sharp cube-frustration obstruction for signed SU(2) Wilson actions"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "29 December 2026"
---

**W6-D1.R3.H9-v0.1.** Finite-lattice analytic result and obstruction to extrapolating the unsigned low-action estimate to arbitrary signed backgrounds. No mass-gap or novelty claim.

## Abstract and question
H6 established a low mean action estimate for the unsigned Wilson field; H7-H8 developed signed-field conditional entropy comparison, with H8 restricted to strong coupling. The question here is whether all signed fields can be assumed to approach zero signed plaquette deficit at weak coupling. We prove a deterministic counter-obstruction controlled by the number of elementary cubes whose face signs multiply to minus one. The local constant is sharp on an isolated cube. This is not a weak-coupling entropy-screening theorem.

## Definitions
Let a finite nondegenerate hypercubic lattice of dimension four have each unoriented plaquette counted once and each elementary three-cube with six distinct faces. A link matrix is an SU(2) element; reversed orientation gives its inverse. The oriented plaquette holonomy is P; changing the starting vertex conjugates it. Choose a sign sigma_p in {+1,-1} for each plaquette, independent of orientation. The signed deficit is u_p=1-(sigma_p/2) Re Tr P, in [0,2]. Write U_sigma for their sum, P_count for number of plaquettes, L for number of independent links and N_odd for number of cubes with product of six face signs equal to -1. Periodic boundary lengths at least three, or ordinary open boxes, meet the required incidence bound: each plaquette belongs to at most four distinct three-cubes. For the partition bound below only, take all link variables independently integrated with normalized Haar measure and no forced nontrivial boundary links.

## R1: noncommutative local constraint
Transport each oriented face holonomy to a common vertex using cube tree paths. The companion gives an explicit spanning-tree gauge and an ordered product of six transported face holonomies (some inverted) equal to I. Inverting a face does not change its normalized real trace. Since center signs commute, the corresponding ordered signed face elements multiply to -I exactly on an odd cube. No commutativity of the original links or face group elements is assumed.

## R1.H1: sharp energy obstruction
For an SU(2) matrix g write theta(g)=arccos((1/2) Re Tr g) in [0,pi]. Identify SU(2) with unit quaternions. If alpha and beta are angles, the real part of their product is at least cos(alpha+beta), by Cauchy-Schwarz on imaginary components. When alpha+beta<=pi, the decreasing cosine gives theta(gh)<=alpha+beta; when larger the bound is automatic. Thus on an odd cube the six signed angles sum to at least pi. Their deficits are 1-cos(theta).

If any angle is at least pi/2, its deficit alone is at least one. Otherwise the function 1-cos(theta) is convex on [0,pi/2]. Jensen and monotonicity give the same uniform bound in either case:
$$\sum_{p\in\partial c} u_p\geq 6(1-\cos(\pi/6))=6-3\sqrt{3}.$$
The constant is less than one and positive. It is attained on an isolated cube: prescribe all six ordered signed elements equal to the same unit quaternion q of angle pi/6; q^6=-I, and the unsigned ordered product is I because the sign product is -1. The explicit tree-gauge reconstruction in the R1 companion realizes any tuple with unsigned ordered product I. This does not assert simultaneous equality on adjacent cubes.

## Global bound and implication for H6
Summing over odd cubes, all deficits are nonnegative and each plaquette is counted at most four times. Therefore
$$U_\sigma\geq \frac{6-3\sqrt{3}}{4}N_{\mathrm{odd}}.$$
In particular the same lower bound holds for the signed Gibbs expectation at every beta. If the odd-cube density relative to the plaquette count stays positive, a uniform unsigned-style vanishing mean signed deficit is impossible. This obstructs directly porting the H6 estimate to arbitrary signs; it does not by itself lower-bound a local conditional staple-radius deficit. Indeed the inequality between the radius deficit and an incident plaquette action is in the other direction.

The signed normalized partition function using exp(-beta U_sigma) satisfies
$$Z_\sigma\leq\exp[-\beta(6-3\sqrt{3})N_{\mathrm{odd}}/4].$$
H6's unsigned Haar-ball estimate follows by restricting every link to geodesic radius beta^(-1/2) around I for beta>=1. Each plaquette angle is at most 4 beta^(-1/2) by the triangle bound and its deficit at most 8/beta. The normalized SU(2) Haar ball mass is (2/pi) times the integral of sin^2(t) from zero to the radius; sin(t)>=2t/pi for 0<=t<=1. Hence mass >= c_H beta^(-3/2), with c_H=8/(3 pi^3). Consequently
$$\log Z_+\geq -8 P_{\mathrm{count}}+L(\log c_H-\frac{3}{2}\log\beta).$$
Combining yields an explicit upper bound on log(Z_sigma/Z_+): minus beta times the odd-cube lower bound plus 8 P_count + L((3/2) log beta - log c_H). This bound establishes suppression for fixed positive odd-cube density as beta grows and L/P_count stays bounded, but is generally too loose for sparse defects. It is a partition-ratio bound, not a relative-entropy bound between arbitrary endpoints.

## Exact sign equivalence and open obligations
For an edge sign field eta, replacing U_e by eta_e U_e preserves product Haar and multiplies the plaquette by the product of four edge signs. Therefore if a difference of signs is such an edge coboundary, the two signed laws are exactly transported by that bijection. Matched observables related by the same transport have identical pushforward laws. A cube-closed sign difference need not be a coboundary on the torus; global twists and arbitrary observables require further work. Nontrivial boundary link conditions would also require admissible edge signs. The actual weak-coupling hidden-complement coupling, physical endpoint identification, uniform scaling, OS reconstruction and continuum mass gap remain open.

## Evidence and relation to existing literature
The explicit quaternion test checks the ordered identity, all odd sign patterns, sharpness and center edge-sign parity using deterministic seed and finite floating arithmetic. It is synthetic algebraic testing, not simulated Wilson Gibbs draws or an experiment. The two named Lean candidates only prove scalar inequality helpers; compiler and axioms are unobserved. No registered LeftToSolve target or official checker receipt established. The center flux/monopole and lattice Bianchi framework is established literature; we make no claim this local bound is historically novel. This packet provides an explicit constant and a project-specific obstruction for the H6-H8 program.

## References
- O. Borisenko, S. Voloshyn and J. Boháčik, Monopoles in the Plaquette Formulation of the 3D SU(2) Lattice Gauge Theory (2011), [arXiv:1106.0293](https://arxiv.org/abs/1106.0293). Context: plaquette variables and lattice/continuum Bianchi distinctions.
- M. Creutz et al., Monte Carlo computations in lattice gauge theories, Physics Reports 95 (1983), [public scan](https://latticeguy.net/mypubs/pub068.pdf). Context: Z2 cube variables and absorption of link signs; not a claimed source for our constant.
- Prior project: [H6 finite Gibbs action](https://github.com/ilakkmanoharan/YangMillsResearch/pull/66), [H7 coupled reveal](https://github.com/ilakkmanoharan/YangMillsResearch/pull/72), [H8 screening](https://github.com/ilakkmanoharan/YangMillsResearch/pull/75).

CC BY 4.0. AI-assisted mathematical derivation, tests and writing. Independent scientific review unrecorded.
