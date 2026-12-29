---
title: "Localized relative entropy for finite signed Wilson fields at strong coupling"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
---

**W6-D1.R3.H8-v0.1.** Analytic finite-volume strong-coupling result. No claim of continuum mass gap, novelty of Dobrushin comparison, or kernel verification.

## Abstract
We construct prefix-dependent couplings for the full finite signed SU(2) Gibbs laws in H7 and derive a spatially localized relative-entropy envelope. A sign change on a plaquette set F generates an explicit source term in a shared-plaquette influence matrix. In the regime 18 beta < 1 on a nondegenerate four-dimensional lattice, the total local reveal cost is bounded by 48 beta squared times |F| divided by 1-18 beta, uniformly in the number of other links. For an observation supported at interaction-graph distance r from the affected links, the bound decays geometrically. This is a finite signed-law comparison and does not address the running-coupling continuum limit.

## 1. Assumptions and notation
Use the same finite independent oriented-link set E for both measures, with fixed identical boundary values and nondegenerate plaquettes (each selected link occurs at most once in any plaquette). Let each sign be +1 or -1, and let the inverse coupling beta be common and nonnegative. The densities against product normalized SU(2) Haar are proportional to the exponential of beta times the sum of signed normalized real traces of plaquette products. Let F be the differing signs. Write f_i for the number of flipped plaquettes incident to link i; let n_ij count plaquettes containing distinct i and j. Each link lies in at most six plaquettes; every such plaquette has three other links. Thus f_i <= 6, sum_j n_ij <= 18, and n_ij=n_ji. Put C_ij=beta n_ij off diagonal and C_ii=0, rho=18 beta < 1 with beta nonnegative. We exclude degenerate repeated-link plaquettes. The case beta=0 gives identical product laws and zero entropy.

Define the nonnegative envelope by the convergent geometric series
$$d=\sum_{k=0}^{\infty}C^k\beta f.$$
It satisfies d=beta f+C d. If a subset of links is fixed to a common revealed prefix z, the same envelope bounds all unfixed coordinates' coupled mismatch probabilities asymptotically, uniformly in z.

## 2. R1: prefix-dependent coupling construction
For any unfixed link i, the difference of conditional log potentials when changing just one environment link j has oscillation at most 4 beta n_ij. For a sign-change perturbation the same bound is 4 beta f_i. For any two positive densities with log-potential difference h, exponential interpolation and the identity d(nu_t(A))/dt=Cov(1_A,h) show TV <= osc(h)/4: the covariance equals nu_t(A)(1-nu_t(A)) times a difference of conditional means, at most osc(h)/4 in magnitude. Hence the one-site maximal-coupling mismatch under differing unfixed environments is bounded by beta f_i + sum_j C_ij 1_{u_j != v_j}. Common fixed prefix values introduce no boundary mismatch.

Start the two conditional suffix Gibbs laws independently at their own stationary marginals; include the next revealed coordinate in the suffix update space. Use a coupled random-scan single-link heat bath, with each updated pair maximally coupled. A measurable maximal coupling is given by the common minimum of the two Haar densities and, if the residual mass is positive, their normalized product residual. All initial laws and transition kernels are measurable in the prefix; positive continuous finite densities give canonical conditional versions. With m unfixed coordinates and Hamming mismatch expectations p^(t), the recurrence is
$$p^{(t+1)}\le ((1-1/m)I+C_{SS}/m)p^{(t)}+\beta f_S/m.$$
The global d restricted to S is a supersolution because C is nonnegative. If R=(1-1/m)I+C_SS/m, then p^(t) <= d_S+R^t 1, using p^(0)<=1. The row norm of R is at most 1-(1-rho)/m < 1. At every finite t both marginals remain exactly the original suffix Gibbs laws. Project the coupling onto the hidden complement (omit the next revealed coordinate), providing H7 with measurable finite-time couplings. No joint stationary-limit or measurable-selection assumption is needed: use each finite-t H7 inequality and let its error bound tend to zero.

## 3. R1.H1: actual local staple comparison
The full-rest single-link kernel has exponential tilt parameter equal to beta times the signed sum of unit quaternion staples. Under coupled hidden complements with identical prefix values, let M_i be the number of incident plaquettes for which signs differ or at least one other link differs. Identical signs and identical environments produce identical oriented staple vectors. Consequently the Euclidean difference of the two parameters is at most 2 beta M_i. Independently, M_i<=6 and
$$M_i\le f_i+\sum_{j\ \mathrm{hidden}}n_{ij}1_{u_j\ne v_j}.$$
On the entire parameter space of a Haar spherical tilt, the Hessian of log partition is the covariance of a unit-vector random variable; its quadratic form is at most the Euclidean squared norm. Thus relative entropy of two tilts is at most half the squared parameter difference. Using M_i squared <= 6 M_i yields local cost at most 12 beta squared times M_i. Combining with Section 2 and the H7 joint-convexity inequality gives, for every prefix,
$$D(P_i(\cdot|z)\Vert Q_i(\cdot|z))\le 12\beta^2(f_i+\sum_j n_{ij}d_j)=12\beta d_i.$$
The use of the global sum only enlarges the hidden-coordinate sum; every quantity is nonnegative.

## 4. Localized observed-field and endpoint consequences
For any set A of links, order A first and stop the entropy chain at its last link. This gives
$$D(P_A\Vert Q_A)\le 12\beta\sum_{i\in A}d_i.$$
Any common measurable endpoint observable depending solely on A has no greater entropy by data processing. On the whole field, symmetry of C bounds its column norm by rho. Therefore sum_i d_i <= beta sum_i f_i/(1-rho) and sum_i f_i<=4|F|, giving
$$D(P\Vert Q)\le\frac{48\beta^2|F|}{1-18\beta}.$$
If A is at distance r from the affected links (support of f) in the shared-plaquette graph, paths of length k<r make zero contribution at each i in A. As f_i<=6 and the row norm of C is rho, d_i <= 6 beta rho^r/(1-rho). Hence
$$D(P_A\Vert Q_A)\le\frac{72\beta^2|A|\rho^r}{1-\rho}.$$
Disconnected support gives zero (all path terms vanish); F empty gives identical densities. The r=0 convention uses rho^0=1. These estimates do not assume the observations are gauge-fixed. The bound for the entire field also follows with arbitrary reveal order. It is a conservative sufficient estimate, not an optimal constant.

## 5. Scope and open obligations
Classical Dobrushin comparison already yields the local influence recurrence and the project L5E3-W establishes the 18 beta envelope for an actual Wilson law. H8 combines it with the H7 different-hidden-complement entropy comparison and obtains an explicit localized KL bound for sign perturbations, with a finite-time measurable coupling construction. Prior localized midpoint affinity work concerns a different observation comparison and strong-coupling screening; no priority claim is made here. The analysis has no useful control when 18 beta >= 1. The physical endpoint identification, weak-coupling block influence, cutoff scaling of the sign set and endpoint, gauge/OS reconstruction, and mass gap all remain open. A strong-coupling estimate is not a continuum gap theorem.

## Verification and reproducibility
Run the supplied finite binary plaquette analog tests with Python/NumPy. These enumerate positive finite signed product weights, exact graph incidences and analytic envelopes in floating point; not Wilson SU(2) simulation or experimental data. The two scalar Lean candidates are unexecuted and neither establishes the full Haar, measurable coupling or entropy argument. See the exact candidate status, declaration matrix and audit limits. No official registered target, checker verdict or publication receipt established. CC BY 4.0; substantial AI-assisted research and drafting; independent scientific review unrecorded.

## References
- K. G. Wilson, Confinement of quarks, Phys. Rev. D 10, 2445 (1974), [doi:10.1103/PhysRevD.10.2445](https://doi.org/10.1103/PhysRevD.10.2445).
- P. Rebeschini and R. van Handel, Comparison Theorems for Gibbs Measures, [arXiv:1308.4117](https://arxiv.org/abs/1308.4117).
- Prior owner work: [L5E3-W](https://github.com/ilakkmanoharan/YangMillsResearch/blob/main/theory/YM-THEORY-01/research-areas/03-neutral-sector/lemmas/L5E3-W/packet/manuscript.md).
- [H7 coupled reveal](https://github.com/ilakkmanoharan/YangMillsResearch/pull/72), [localized midpoint affinity](https://github.com/ilakkmanoharan/YangMillsResearch/blob/main/archive/research/yang-mills-wilson-2026-12-24/LocalizedMidpointAffinity.md).
