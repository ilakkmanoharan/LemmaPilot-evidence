---
title: 'CCGV-08A: Covariant workload-proxy stress-energy and a screened scalar force'
author: 'Ilakkuvaselvi Manoharan (research-program owner; AI-assisted draft)'
date: '27 December 2026 · v0.2'
---
ORCID: <https://orcid.org/0009-0008-8073-5416>. Intended CC BY 4.0 for original manuscript. Not peer reviewed; author review pending. Extends [CCGV-08, PR #19](https://github.com/ilakkmanoharan/ilak-conjectures/pull/19).

## Abstract

A computational-workload contribution to gravitational curvature requires a covariant conserved source. We derive an obstruction to a separately conserved variable vacuum-like term, and present a standard scalar-tensor proxy with compensating exchange current. Its point-source weak-field limit predicts a screened force. This is a falsifiable mathematical template, not evidence for computational garbage collection.

## 1. Research questions and background

Q1: Can arbitrary workload produce curvature consistently with the contracted Bianchi identity? Q2: Can a dynamical completion conserve total stress-energy? Q3 (open): which independent operational observable distinguishes the computational interpretation from conventional scalar-tensor gravity? The conformally coupled scalar action is established literature [1,2], not a newly discovered field theory.

## 2. Covariant obstruction

Use signature $(-,+,+,+)$ and units $c=\hbar=1$. Assume connected domain and separately conserved ordinary matter. If $G_{\mu\nu}=8\pi G(T^m_{\mu\nu}-W(x)g_{\mu\nu})$, metric compatibility and Bianchi imply $\partial_\nu W=0$. Thus separately conserved vacuum-like workload must be constant; a variable contribution requires a compensating field or exchange.

## 3. Conditional dynamical completion

Let $M_P=(8\pi G)^{-1/2}$, $\alpha=\beta/M_P$. Take
$$
S=\int\sqrt{-g}\left[\tfrac12M_P^2R-\tfrac12(\nabla\phi)^2-V(\phi)\right]d^4x
+S_m[e^{2\alpha\phi}g,\chi],
\qquad V=\tfrac12\mu^2\phi^2.
$$
Here $\mu\ge0$ has inverse-length units, $\beta$ is dimensionless, $\phi$ canonical with mass dimension one. The interpretation of $\phi$ as a workload proxy is an additional unvalidated hypothesis. On matter equations, variation and diffeomorphism invariance yield
$$\Box\phi-V'=-\alpha T_m,\qquad
\nabla_\mu T_m^\mu{}_\nu=\alpha T_m\partial_\nu\phi.$$
For the canonical tensor
$$T^\phi_{\mu\nu}=\partial_\mu\phi\partial_\nu\phi-g_{\mu\nu}\left[\tfrac12(\nabla\phi)^2+V\right],$$
the product rule and commuting covariant derivatives on a scalar give divergence $(\Box\phi-V')\partial_\nu\phi$. The two divergences cancel. Null contraction is $(k^\mu\partial_\mu\phi)^2\ge0$. This establishes conservation on shell, not physical identification of the scalar.

## 4. Weak-field force theorem

Assume static weak perturbations, unscreened nonrelativistic matter $T_m\simeq-\rho$, and decay at infinity. Neglect scalar metric backreaction at leading order because scalar stress is quadratic. Then $(\Delta-\mu^2)\phi=\alpha\rho$. For point mass $M>0$,
$$\phi=-\alpha M e^{-\mu r}/(4\pi r).$$
Outside the source this solves the radial Helmholtz equation; small-sphere derivative flux is $\alpha M$. Nonrelativistic matter in the conformal metric feels acceleration $-\alpha\nabla\phi$, so
$$\frac{|a_\phi|}{GM/r^2}=2\beta^2(1+\mu r)e^{-\mu r}.$$
The singular point is a distributional source, not a black-hole interior. At $\beta=0$ no force exists; at $\mu=0$ the constant rescaling can be degenerate with mass. The result cannot establish that the scalar is sourced by operations instead of matter trace.

## 5. Reproducibility and open problems

Synthetic tests compare the Yukawa derivative with central differences, exterior differential equation, force limits and discrete exchange. Run python3 experiments/run.py and python3 tests/test_regression.py. Lean supports only restricted exchange algebra, not field equations or force derivation. See LEAN_AUDIT.md.

CCGV-08B: specify a measurable covariant workload observable independent of $T_m$, with dimensions, a variational source and a prediction not already implied by scalar-tensor theory. Investigate screening, stability, solar-system constraints and backreaction. No proof of solar collapse.

## Numerical results

784 checks; maximum Yukawa gradient error 4.22e-9, exterior Helmholtz residual 1.51e-8. At beta=0.4 and mu*r=1, the extra inward force ratio is 0.235443 in this model. Each run is deterministic with documented parameters, and the regression test reran the script twice. These checks are not proofs or empirical astronomical measurements.

## References and disclosure

1. *Gravitational-Wave Tests of General Relativity with Ground-Based Detectors and Pulsar-Timing Arrays*, scalar-tensor section, <https://doi.org/10.12942/lrr-2013-9>.
2. *Conformal Transformations and Weak Field Limit of Scalar-Tensor Gravity*, <https://arxiv.org/abs/1310.7097>.
3. Original hypothesis: <https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16>.

Owner provided computational-collapse direction. ChatGPT assisted derivations, writing, code and synthetic checks; human review pending. No observations or peer review.
