---
title: 'CCGV-07A: Compressible spiral transport and density-arm amplification'
author: 'Ilakkuvaselvi Manoharan (research-program owner; AI-assisted draft)'
date: '27 December 2026 · v0.2'
---
ORCID: <https://orcid.org/0009-0008-8073-5416>. Intended CC BY 4.0 for original manuscript. Not peer reviewed; author review pending. Extends [CCGV-07, PR #21](https://github.com/ilakkmanoharan/ilak-conjectures/pull/21).

## Abstract

An axisymmetric sink vortex can move particles along spirals without producing spiral overdensities. We solve steady continuity for an explicitly nonaxisymmetric, compressive velocity prescribed on an annulus with uniform inlet density. The solution has exact logarithmic density ridges, contrast and Fourier amplitudes. It is a kinematic existence result, not a derivation from a galactic potential.

## 1. Research questions and background

Q1: What condition converts spiral trajectories into spiral density patterns? Q2: Can overdensities grow while preserving inward flux? Q3 (open): can a self-consistent disk generate that flow? Stellar density waves, transient modes, bars and tidal forcing provide existing alternatives (Sellwood [1]).

## 2. Definitions and hypotheses

On a flat annulus $a<r<R$, let $A,B>0$, $m\ge1$ an integer and $0<\delta<B$. Assume steady smooth prescribed velocity, surface density $\Sigma$, uniform positive boundary density $\Sigma_0$ at $R$, and no mass sources:
$$\psi=\theta+\frac BA\log(r/R),\qquad
v_r=-A/r,\qquad v_\theta=(B+\delta\sin(m\psi))/r.$$
Continuity is $\partial_t\Sigma+\nabla\cdot(\Sigma v)=0$. Momentum balance, pressure, self-gravity and constitutive laws are not imposed.

## 3. Theorem: exact density-ridge formation

Put $s=A^{-1}\log(R/r)$, $y=m\psi$, $K=m\delta s$. Along a streamline, $ds/dt=1/r^2$ and $dy/ds=m\delta\sin y$. Separation in each interval between fixed phases yields $\tan(y/2)=e^K\tan(y_0/2)$. The smooth phase flow is an orientation-preserving circle diffeomorphism. Differentiating its inverse gives
$$\frac{\partial y_0}{\partial y}=\frac1{\cosh K+\sinh K\cos y}.$$
The expression extends by continuity at fixed phases. Across a circle the inward mass flux per angular interval is $A\Sigma\,d\theta$. Stream-tube mass conservation equates this to $A\Sigma_0\,d\theta_0$. At fixed $r$, $d\theta_0/d\theta=dy_0/dy$, yielding
$$\boxed{\Sigma(r,\theta)=\frac{\Sigma_0}{\cosh K+\sinh K\cos(m\psi)}.}$$
The integrated inverse Jacobian is $2\pi$ over a full circle (the phase map has degree one), so flux is $2\pi A\Sigma_0$, independent of radius. Substitution provides an alternative direct continuity check. The denominator is positive. Maxima occur at $m\psi=(2j+1)\pi$, thereby forming $m$ logarithmic ridges. Peak and trough are $\Sigma_0e^K$ and $\Sigma_0e^{-K}$; contrast is $e^{2K}$.

Let $q=\tanh(K/2)$. The profile is the Poisson kernel $(1-q^2)/(1+2q\cos y+q^2)$ with complex Fourier coefficients $(-q)^{|n|}$ at harmonics $nm$, using the geometric series. Leading normalized mode amplitude is $q$. Compression is imposed by $\delta$, not derived from central gravity.

## 4. Counterexamples and next frontier

For $\delta=0$, spiral streamlines coexist with uniform density. Even nonaxisymmetry alone is insufficient: $v_r=-A(1+\epsilon\cos(m\theta))/r$, $v_\theta=B/r$ with $|\epsilon|<1$ is divergence free, so uniform density persists. The new model instead has divergence $m\delta\cos(m\psi)/r^2$. Diverging ideal contrast as $r\to0$ indicates model breakdown, not a physical singularity.

CCGV-07B: derive the phase drift from Euler-Poisson or collisionless Boltzmann-Poisson with admissible boundary data, investigate shocks, pressure, self-gravity, pattern speed and stability. No claim that a galaxy's stars must fall into its black hole.

## 5. Reproducibility and proof status

Synthetic tests: RK4 phase integration, flux and Fourier quadrature, contrast, finite-difference continuity. Run python3 experiments/run.py and python3 tests/test_regression.py. Results in evidence/results.json. Lean supports restricted discrete flux arithmetic, not the continuum theorem. See LEAN_AUDIT.md for subsequent actual kernel status.

## Numerical results

434 checks; phase error 8.51e-13, flux normalization error 2.22e-16, Fourier error 2.22e-16, finite-difference continuity residual 3.21e-6. At r/R=0.1 the synthetic contrast is 9.58999, normalized arm amplitude 0.51181. Each run is deterministic with documented parameters, and the regression test reran the script twice. These checks are not proofs or empirical astronomical measurements.

## References and disclosure

1. J. A. Sellwood, *Secular Evolution in Disk Galaxies*, <https://ned.ipac.caltech.edu/level5/Sept13/Sellwood/Sellwood3.html>.
2. Original hypothesis: <https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16>.

Owner supplied research hypothesis; ChatGPT assisted derivation, writing, code and synthetic checks. Human review pending; no observations, peer review or originality certification.
