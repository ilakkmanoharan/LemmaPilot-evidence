---
title: "Exact center-sign transport distance on periodic Wilson lattices"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "29 December 2026"
---

**W6-D1.R3.H10-v0.1.** Finite-lattice analytic calculation extending the H9 obstruction. No claim of novelty, weak-coupling screening, or continuum mass gap.

## 1. Question and exact result

H9 distinguishes odd elementary cubes, which carry a definite signed action cost, from closed but potentially nontrivial sign differences. Here we solve the finite combinatorial optimization problem for two sign fields with the same cube syndrome. It is a preprocessing step before applying Wilson likelihood budgets: determine precisely how many plaquette differences remain after the best unrestricted change of central link signs.

Let the periodic four-dimensional rectangular cubical complex have lengths L_i >= 3 (i=1,2,3,4), V = product_i L_i vertices, and one independent SU(2) matrix per positive-oriented link. A sign field sigma assigns +/-1 to each unoriented elementary plaquette. Write the sign ratio sigma/tau as (-1)^f, where f is a degree-two cochain over F_2; products of face signs on cubes equal when delta f=0. Let b_ij in {0,1} be the mod-two sum of f on the ij-oriented coordinate two-torus, at any fixed transverse coordinates. Define the minimum residual support over all edge sign fields a by

$$d(f)=\min_a |\mathrm{supp}(f+\delta a)|.$$

Then for every closed f,

$$d(f)=\sum_{i<j} b_{ij}\prod_{k\notin\{i,j\}} L_k.$$

This holds even if both underlying sign fields separately have odd cubes, provided their cube syndromes coincide. Arbitrary unequal syndromes are outside the formula. The two companions give the constructive flux reduction and the minimum/likelihood proof.

## 2. Why the six fluxes are complete

Use the cubical cochains of one periodic circle, with vertex functions v and edge functions g. The coboundary is (delta v)(x)=v(x+1)+v(x). Project vertex functions to the constant v(0); project edge functions to their sum times the indicator edge at coordinate zero. A homotopy h takes an edge function to the vertex function with h(g)(0)=0 and successive differences g(x)+P1(g)(x). It is periodic because those differences sum to zero in F_2. Direct evaluation gives delta h+h delta=I+P, degree by degree.

The four-dimensional complex is the tensor product of these circle complexes over F_2. Tensor the projections and telescope the homotopy by applying h on one factor, P on the preceding factors, identities on later factors. Thus I+P_tensor=delta H+H delta. For closed f this implies f+P_tensor(f)=delta H(f). The degree-two projection is a sum of six sheet generators S_ij: the ij plaquettes with their i and j coordinates fixed at zero, at all transverse sites. Their coefficients are precisely b_ij. Hence a central link-sign transport gives the canonical sheet representative. This argument is explicit and does not assume commuting SU(2) holonomies; the cochains record only center signs.

## 3. Exact minimum

In every parallel ij plane, delta a has zero mod-two sum (each link in the plane occurs twice). Closedness makes b_ij independent of the transverse plane, by summing delta f over the slab of cubes separating consecutive planes. So each residual sign field in the class has at least one negative ij plaquette in each of the product_{k not in {i,j}} L_k parallel planes with b_ij=1. Planes of a fixed orientation partition that orientation's plaquettes. Different orientations are disjoint. The lower bounds therefore add, and the sheet representative has exactly one plaquette in each active plane and none in the others. This proves equality, not only a representative-dependent upper bound.

## 4. Consequences for finite Wilson measures

Use normalized product Haar measure, inverse temperature beta>=0, normalized trace t_p in [-1,1], signed action U_sigma=sum_p(1-sigma_p t_p), partition function Z_sigma, Gibbs law mu_sigma. Multiplying each link by (-1)^a_e is a bijective Haar-preserving map; the plaquette trace picks up (-1)^{delta a}. For the minimizing a, the transported tau law has signs tau' differing from sigma at exactly d(f) plaquettes. For every link configuration, |U_sigma-U_tau'|<=2d(f). Consequently

$$|\log Z_\sigma-\log Z_\tau|\leq 2\beta d(f).$$

The unnormalized log-density difference lies in [-2 beta d,2 beta d]; after normalization its oscillation is still at most 4 beta d. For the transported laws,

$$D(\mu_\sigma\Vert a_*\mu_\tau)\leq \min(4\beta d,2\beta^2 d^2).$$

The same bound holds in the other direction. The first follows from the bounded log-density and log normalizer; the second follows by differentiating the log moment generating function of the unnormalized log-density difference and bounding its variance by (range length)^2/4, then integrating the variance with weight t in [0,1]. The total variation distance is at most tanh(beta d), as proved explicitly in the second companion. These estimates apply to matched observables under the same transport, not to arbitrary observables left untransformed. If all six fluxes vanish, the exact action and measure are transported, giving zero divergence.

Divide the partition bound by V: the right hand side becomes 2 beta sum_{i<j} b_ij/(L_i L_j). At fixed beta and all directions enlarging this controls the pressure difference, but does not control unnormalized entropy or the continuum limit when beta grows. A global twist costs an area in this deterministic budget; weak-coupling screening, the actual physical common-history measure, and uniform local conditional estimates remain unresolved.

## 5. Scope and evidence

Exact synthetic F_2 rank tests on four rectangular periodic complexes recover H^2 dimensions 1,3,6,6 in dimensions 2,3,4,4. All 138 flux masks in these four examples are represented; 1104 sampled edge-sign transports satisfy the plane lower bound. This is algebraic bitset testing, not Gibbs simulation, experiment, or general proof. Two Lean candidates formalize only the finite sum quota inequality and its attaining-vector consequence. Exact kernel and axioms are unobserved; the full cubical homotopy and likelihood arguments are analytic. No distinct registered official proof target or official checker/venue receipt has been demonstrated.

## 6. Prior work and limits

Twisted periodic SU(2) actions and codimension-two stacks are established, not novel. Sale, Lucini and Giansiracusa give the standard coclosed stack with two coordinates fixed and discuss vortex free energies. De Forcrand and Jahn study twisted-to-periodic partition ratios. Our calculation isolates the exact Hamming minimum for a relative closed sign field and gives elementary deterministic estimates useful for the H9 program. No new confinement mechanism is claimed.

- N. Sale, B. Lucini, J. Giansiracusa, Probing center vortices and deconfinement in SU(2) lattice gauge theory with persistent homology, Phys. Rev. D 107, 034501 (2023), [DOI](https://doi.org/10.1103/PhysRevD.107.034501), section II.C.
- Ph. de Forcrand, O. Jahn, Vortex free energies in SO(3) and SU(2) lattice gauge theory, Lattice 2002 proceedings, [arXiv preprint](https://arxiv.org/abs/hep-lat/0209060).
- Prior project: [H9 cube obstruction](https://github.com/ilakkmanoharan/YangMillsResearch/pull/79), [H8 strong-coupling screening](https://github.com/ilakkmanoharan/YangMillsResearch/pull/75), [H7 coupled reveal](https://github.com/ilakkmanoharan/YangMillsResearch/pull/72).

CC BY 4.0. Independent scientific review pending. All evidence scope and open obligations preserved.
