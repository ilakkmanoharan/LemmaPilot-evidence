---
title: 'CCGV-08B: Operational covariant interaction workloads and stress-energy nonidentifiability'
author: 'Ilakkuvaselvi Manoharan (research-program owner; AI-assisted draft)'
date: '27 December 2026 | v0.3'
---
ORCID: <https://orcid.org/0009-0008-8073-5416>. Research preprint draft; intended CC BY 4.0; author review pending. Parent: [CCGV-08, PR 19](https://github.com/ilakkmanoharan/ilak-conjectures/pull/19).

## Abstract
A collision-event rate per proper four-volume provides a candidate operational covariant workload proxy. We derive its invariance in binary relativistic kinetic theory and a stress-energy nonidentifiability obstruction: a fixed one-particle distribution can support different collision rates. An extra gravitational coupling is not inferred from the rate. A two-bin test and Lorentz boosts illustrate the result.

## 1. Questions and assumptions
Q1: Define a coordinate-independent measurable rate. Q2: Is the rate determined by ordinary matter stress-energy? Q3: Can an extra conserved source depend on independently measured rates? Use a classical dilute gas, identical mass $m>0$, elastic binary scattering, molecular chaos, future mass shell in metric signature $(-+++)$, units $c=1$, nonnegative scalar distribution $f(x,p)$ and invariant total cross section $\sigma(s)$, $s=-(p+q)^2$. Assume all moment integrals exist and detector efficiency is known.

## 2. Definition and lemma: invariant workload proxy
For local region $B$ define $V_4(B)=\int_B\sqrt{-\det g}\,d^4x$ and count $N_B$ of unordered collision events. With a mass-shell measure $dP$ proportional to $d^3p/p^0$ in local inertial frames, define the expected event intensity
$$W(x)=\frac12\int f(x,p)f(x,q)\sigma(s)F(p,q)\,dP\,dQ,$$
$$ F(p,q)=\sqrt{(p\cdot q)^2-m^4}.$$
Factors of two or measure normalization are fixed consistently with the cross-section convention. This counts physical collision events, not abstract computer instructions. It has units events per proper four-volume. For two future timelike vectors on the same mass shell, the reverse Cauchy inequality gives $-p\cdot q\ge m^2$, so $F$ is real. All ingredients are Lorentz invariant under local frame changes (mass-shell measure follows from restricting invariant $d^4p\,\delta(p^2+m^2)\,\mathbf{1}_{p^0>0}$); thus the integral is a scalar. It is nonnegative. This is a local kinetic approximation, not a generally valid microscopic event counter for arbitrary interacting quantum fields.

## 3. Theorem: stress-energy does not determine W
Define $T^{ab}[f]=\int fp^ap^b\,dP$ with compatible normalization. Suppose $f$ has support on pairs with nonzero relative velocity and $\sigma_1$ gives finite positive $W_1$. For $\lambda>0$, compare two models with the same $f$ and cross sections $\sigma_1$ and $\lambda\sigma_1$. They have identical $T^{ab}$, but by linearity $W_2=\lambda W_1$. For $\lambda\ne1$, no universal function of $T$ alone can return $W$ on the class of such models. This is an instantaneous comparison across collision laws; if a stationary example is required, an elastic detailed-balance equilibrium distribution remains an equilibrium when the collision operator is scaled. Scaling must stay within physical cross-section admissibility; two distinct allowed positive scales suffice. It is not a claim about varying fundamental constants within our universe.

## 4. Measurement and conservation obstruction
For a homogeneous rate in $B$ with independent Poisson count model $N_B\sim\mathrm{Poisson}(WV_4)$, positive known $V_4$, estimator $\widehat W=N_B/V_4$ has mean $W$ and variance $W/V_4$. This follows from the mean and variance of a Poisson variable. Detector uncertainty, correlations, changing $f$ and inhomogeneity violate the simple noise model. In GR, the contracted Bianchi identity requires total stress-energy to be covariantly conserved. A naive added source $\Delta T^{ab}=\eta W g^{ab}$, constant $\eta$, satisfies $\nabla_a\Delta T^{ab}=\eta\nabla^b W$, so it cannot be independently conserved when $W$ varies. Even a scalar rate therefore needs a physical action, exchange current, dimensions, causal dynamics and independent calibration. Kinetic interactions already contribute to standard matter physics. A separate gravitational source must not double count that energy.

## 5. Example and reproducibility
Two unit-mass momenta $p=(\sqrt3,1,1,0)$, $q=(\sqrt6,-1,2,0)$ and quadrature weights 0.4, 0.6 give a positive pair flux. The script checks invariance under 181 boosts between -0.90 and 0.90; maximum absolute error $4.45\times10^{-15}$. Changing constant cross section from 1 to 2 in normalized units yields rates 0.7403025 and 1.480605 while leaving the displayed moment tensor unchanged. This is a discrete quadrature example, not a measured physical cross section. A Poisson illustration reports the model-based variance. Run python3 experiments/run.py and python3 tests/test_regression.py. 182 checks. Lean support targets exact finite nonidentifiability of a moment proxy and an additive count identity, not Lorentzian geometry or kinetic theory.

## 6. Open conjectures and falsification
CCGV-08C: Specify a physically realizable collision observable by probe/calibration protocol; construct a covariant action with a conserved total stress-energy, and predict a difference from GR at fixed independently measured standard sources. If no extra observable remains after conservation and nuisance controls, reject the added-source model. A black-hole garbage-collection or simulation interpretation remains speculative; the present observable neither proves simulation nor explains collapse.

## References and disclosure
1. R. M. Wald, *General Relativity*, University of Chicago Press, 1984 (stress-energy conservation).
2. C. Cercignani and G. M. Kremer, *The Relativistic Boltzmann Equation: Theory and Applications*, Birkhäuser, 2002.
3. Original hypothesis: <https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16>.

The owner supplied the research questions; ChatGPT assisted analytical development, writing and synthetic computations. Author review and independent assessment remain pending.
