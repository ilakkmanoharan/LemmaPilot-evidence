---
title: "Winding-sector posterior concentration: projected Wilson defect covariance and a solvable circle theorem"
author: "Ilakkuvaselvi Manoharan — Independent researcher; ORCID 0009-0008-8073-5416; AI-assisted research"
---

## Abstract

We establish exact posterior moment equivalence and a symmetric entropy route, derive an actual conditional half-defect interpolation and projected plaquette covariance criterion for finite SU(2) Wilson slabs, and prove uniform running-coupling winding-sector screening on a solvable spatial circle. This advances H13T-F while separating the restricted lower-dimensional theorem from the unresolved interacting 3+1 dimensional continuum problem.

## Setting

Under H13T-F [PR 111](https://github.com/ilakkmanoharan/YangMillsResearch/pull/111), endpoints have an almost-everywhere invertible neutral-first representation (B,T) with a fixed finite center group G of order m, positive posteriors pi_g(B,t) translated by G, common neutral marginal mu, and uniform conditional T under the mixture M. Write D=log(max pi/min pi) and L_g=m pi_g(B,T). All results use the finite stationary Wilson ground-state slab assumptions of H13T and preserve the full endpoint residual.

## R1. G1, G3 and tail reduction

For every p>0 the exact conditional moment is m^(-p-1) sum of pi_t^(-p). Maximal probability is between 1/m and 1, and the minimum equals the maximum times exp(-D). Therefore

$$m^{-p-1}E_\mu e^{pD}\leq E_M L_g^{-p}\leq E_\mu e^{pD}.$$

This is an equivalence for fixed m. Alpha, the common overlap, equals m E min pi and is at least exp(-E D). The symmetric conditional relative entropy J=KL(pi||U)+KL(U||pi) obeys

$$J\geq m^{-2}D(1-e^{-D}),\quad E_\mu J=\frac{1}{m}\sum_h KL(Q_h\Vert Q_g).$$

Hence a bounded averaged endpoint relative entropy gives bounded E D and nonvanishing overlap without exponential moments. The original W6-D1 [PR 11](https://github.com/ilakkmanoharan/YangMillsResearch/pull/11) distinguishes this entropy route from its stronger deterministic inverse-moment filtration requirement. By layer cake, a tail C exp(-(p+delta)s) gives moment <=1+pC/delta. H13T-A/B yield finite tail bounds from raw cut budgets, but the requisite uniform physical cut estimates are not established.

## R2. G4 actual Wilson defect interpolation

For an order-two center twist h at a temporal cut, A_h flips signs of affected temporal plaquettes. The actual path defect H=-2 beta sum of cut traces defines nu_s proportional to exp(sH) nu. Change of variables gives nu_(1-s)=(A_h)_*nu_s, so at s=1/2 the seam couplings are zero and paired sector weights equal. On the neutral base let mu_s(t)=E_nu_s[H|B,t] and v_s(t)=Var_nu_s(H|B,t). The paired log odds satisfy

$$\log\frac{\pi_0(t)}{\pi_0(ht)}=-\int_0^{1/2}(\mu_s(t)-\mu_s(ht))\,ds.$$

The second derivative of log-odds is the paired difference of v_s. At midpoint the conditional means are antisymmetric, not necessarily zero. With V=Var_U(mu_s) over the uniform sectors and mu the *original* neutral marginal,

$$D^2\leq C(B):=m\sum_{h\ne e}\int_0^{1/2}V_{h,s}(B)\,ds.$$

Thus uniform E_mu C suffices for the weaker physical overlap target, and uniform E_mu exp(lambda C) for some lambda>0 suffices for all fixed positive exponential moments of D. Explicitly V is 4 beta squared times the sum of uniform-sector covariances of the conditional cut-plaquette means. This isolates the actual projected quantity that must be bounded and avoids mistaking intermediate neutral laws for mu. Different time-cut representations may be averaged but their tilted means are not known orthogonal.

## R3. G2 genuine uniform result in a lower-dimensional Wilson model

For the 1+1 dimensional SU(2) Wilson transfer model on a spatial circle of N links, spatial plaquettes are absent. Haar temporal integration yields central link convolution followed by gauge averaging, with constant ground state. The quotient characters of the total holonomy have exact b-step eigenvalues (I_(n+1)(beta)/I_1(beta))^(Nb). The Turan inequality and integration by parts give lambda_n<=lambda_1^n and lambda_1<=2 beta/(2 beta+3). Let r=(2 beta/(2 beta+3))^(Nb). Then

$$|k_b-1|\leq\frac{1+r}{(1-r)^3}-1.$$

For r<=1/16 this is below 1/2; the winding posterior satisfies D<log 3, alpha>=1/3 and P(D>s)<=3^q exp(-qs) for every q>0. The criterion Nb log(1+3/(2 beta))>=log 16 holds at small a for beta=O(log(1/a)) and b=ceil(t/a), t>0, N>=1. This is an actual weak-coupling estimate in the circle model. The product convolution fails to diagonalize the interacting physical 3D spatial lattice, so this does not solve the requested four-dimensional estimate.

## G5. Verification and remaining decisions

Exact rational probability-table checks, numerical tilted-fiber diagnostics, and actual circle character-coefficient diagnostics accompany the proofs. The latter are numerical, not certified SU(2) simulations of four-dimensional gauge theory. Scoped Lean declarations target the finite sector reciprocal and real-power sum, overlap, contrast, and tail arithmetic. Six exact scoped declarations were accepted by Lean 4.19.0 and the pinned Mathlib; each uses only propext, Classical.choice and Quot.sound. [Kernel audit job](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52696665623/job/163086001028). Full measure, layer-cake and Haar spectral theory are not formalized by these declarations.

H13T-G2 full target, G3 interacting mean bound, G4 physical covariance estimate, original fine conditional W6-D1, and independent W6-E1/54/55 remain OPEN. The next mathematical objective is to use a volume-sensitive charged transfer estimate or conditional bridge covariance on actual three-dimensional spatial Wilson lattices; prove uniform E_mu C first, then exponential integrability or a weaker admissible entropy criterion. Compare against the circle benchmark and the H13T-E obstruction with the exact same endpoint map.

Research direction Ilakkuvaselvi Manoharan; substantial AI-assisted derivation, coding and writing. Independently reviewable components are integrated once; citations in companions, no literature-wide novelty claim. Manuscript-specific human approval and independent review not recorded. No official upstream acceptance or external publication receipt.
