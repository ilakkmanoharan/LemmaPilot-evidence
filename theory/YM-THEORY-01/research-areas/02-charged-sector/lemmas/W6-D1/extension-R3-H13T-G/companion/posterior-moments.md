---
title: "Exact posterior inverse moments, entropy and winding-sector overlap"
author: "Ilakkuvaselvi Manoharan — Independent researcher; ORCID 0009-0008-8073-5416; AI-assisted research"
---

## R1. Finite neutral-first setting

Assume H13T-F: the full finite endpoint quotient is represented almost everywhere by a neutral base B and a freely translated sector t in a finite group G of fixed order m. The Q_g are translations of Q_0 on the second endpoint, have the same B marginal mu, and have strictly positive sector posteriors pi_g(B,t)=pi_0(B,g inverse t). M is their uniform mixture and its sector conditional law is uniform. Write pi=pi_0, l=min pi_t, h=max pi_t and K=h/l=exp D. L_g=dQ_g/dM=m pi_g.

## R1.H1 (G1). All positive inverse moments

For p>0, the exact conditional expression is

$$E_M[L_g^{-p}\mid B]=m^{-p-1}\sum_t\pi(B,t)^{-p}.$$

Because h>=1/m, l=h/K>=1/(mK). Hence every term (m pi_t)^(-p) is at most K^p. Since h<=1, the term for a minimal sector is at least (K/m)^p. The conditional expectation is its uniform average, proving

$$m^{-p-1}E_\mu e^{pD}\leq E_M L_g^{-p}\leq E_\mu e^{pD}.$$

This is an equivalence of uniform exponential moments and averaged inverse moments for fixed m. It is not a deterministic conditional essential-supremum bound. The same identity holds for each g.

## R1.H2 (G3). Common overlap and entropy

The common overlap of all shifted laws, alpha=integral min_g L_g dM, equals m E_mu l since the group acts transitively on sectors. Pointwise m l>=l/h=exp(-D), and Jensen gives

$$\alpha=m E_\mu l\geq E_\mu e^{-D}\geq e^{-E_\mu D}.$$

There is a second route using the symmetric relative entropy J between pi and the uniform law U. Let KL be relative entropy. Then

$$J=KL(\pi\Vert U)+KL(U\Vert\pi)=\frac{1}{2m}\sum_{t,u}(\pi_t-\pi_u)\log(\pi_t/\pi_u).$$

All summands are nonnegative. Keep only the two max/min ordered terms. Using h>=1/m gives

$$J\geq\frac{D(1-e^{-D})}{m^2}.$$

For D<=1, 1-exp(-D)>=D/2; for D>=1, it is at least 1/2. Consequently D<=m sqrt(2J)+2m squared J, so E D is bounded if E J is bounded (and tends to zero if E J tends to zero). The average over h of KL(Q_h||Q_g), for any fixed g, equals E_mu J. Indeed condition on B, expand the relative entropy, and average the translated sector masses: their average is U, while their own entropies are unchanged. This is an exact finite identity. Thus bounded averaged pairwise endpoint relative entropy suffices for common overlap even without bounded exponential moments.

For stationary Wilson endpoints H13T-A gives chi-square(Q_h||Q_g)<=raw v_(g inverse h)/b. Jensen under Q_h gives KL(Q_h||Q_g)<=log(1+chi-square). This yields a physical finite upper bound on E J through the raw scores. It does not establish the required raw running-coupling control.

## R1.H3 (G2). Tail integration

For p>0, Tonelli applied to exp(pD)=1+integral_0^D p exp(ps) ds gives

$$E e^{pD}=1+p\int_0^\infty e^{ps}P(D>s)\,ds.$$

If P(D>s)<=C exp(-(p+delta)s) for all s>=0 and delta>0, then the moment is <=1+pC/delta. Conversely a bounded q-moment for q>p gives the requested tail by Markov's inequality. In finite Wilson slabs the one-strip cut action H_g is bounded by 2 beta d_g and its normalized tilted path law pushes to Q_g. Therefore the endpoint ratio between any two sectors is bounded by exp(2 beta d_max), and

$$D\leq 2\beta d_{\max}.$$

This establishes only a cutoff-dependent tail prefactor exp(2 q beta d_max). A stronger finite tail follows from G1 and H13T-A/B: for q=1, P(D>s)<=m squared times (1+average v/b) times exp(-s); for general q>0, use the all-order block MGF bound of H13T-B. If the H13T-B sufficient condition 2 beta d_max<=log b+C holds uniformly, then this gives uniform tail at every fixed exponent q. That geometry/coupling condition is not known on growing three-dimensional slices.

## Scope and evidence

Finite analytic statements; probability-table regressions and six scoped Lean declarations (including the finite real-power comparison) are provided with an accepted [kernel audit](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52696665623/job/163086001028), standard axioms only. The measure and layer-cake arguments remain analytic. A physical weak-coupling estimate is not proved by these inequalities alone. Original W6-D1 (PR 11) explicitly allows bounded expected entropy for common overlap, distinct from its deterministic fine filtration criterion. Independent neutral coercivity and continuum reconstruction are still needed.

References: W6-D1 [PR 11](https://github.com/ilakkmanoharan/YangMillsResearch/pull/11); H13T-A [PR 95](https://github.com/ilakkmanoharan/YangMillsResearch/pull/95); H13T-B [PR 98](https://github.com/ilakkmanoharan/YangMillsResearch/pull/98); H13T-F [PR 111](https://github.com/ilakkmanoharan/YangMillsResearch/pull/111). Standard Jensen, Tonelli, Markov and relative-entropy identities are background. AI-assisted derivation and writing; independent review and manuscript-specific human approval not recorded.
