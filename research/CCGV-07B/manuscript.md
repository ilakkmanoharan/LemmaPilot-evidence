---
title: 'CCGV-07B: Self-consistent local Euler–Poisson disk waves and spiral compression'
author: 'Ilakkuvaselvi Manoharan (research-program owner; AI-assisted draft)'
date: '27 December 2026 | v0.3'
---
ORCID: <https://orcid.org/0009-0008-8073-5416>. Research preprint draft; intended CC BY 4.0; author review pending. Parent: [CCGV-07, PR 21](https://github.com/ilakkmanoharan/ilak-conjectures/pull/21).

## Abstract
We replace the imposed spiral compression of CCGV-07A with a dynamically derived local thin-disk linear Euler–Poisson model. Shearing nonaxisymmetric perturbations have time-dependent radial wavenumber and a self-consistent gravitational potential. We derive the gas stability threshold and compare self-gravitating and non-self-gravitating waves numerically. This is neither a global galaxy formation theorem nor a black-hole capture theorem.

## 1. Questions and definitions
Q1: Can disk gravity generate density amplification without an imposed converging flow? Q2: Does shear wind an initial nonaxisymmetric perturbation? Q3: Can these results be extended to a nonlinear global disk with a central sink?

Work in a Cartesian patch of a rotating razor-thin isothermal gas disk at radius $R_0$, with radial coordinate $x$, azimuthal coordinate $y$, constant background surface density $\Sigma_0>0$, rotation $\Omega>0$, shear $q=-d\log\Omega/d\log r$, $0\le q<2$, sound speed $c_s>0$, and background flow $-q\Omega x\,\hat y$. The background tidal field is absorbed into equilibrium; only the perturbation potential is solved by Poisson. The sheet approximates short wavelengths relative to the disk radius; it excludes vertical thickness, collisionless stellar kinetics, viscosity and a central sink boundary.

## 2. Linearized Euler–Poisson equations
Write $\delta=\delta\Sigma/\Sigma_0$ and velocity perturbation $(u,v)$, $D=\partial_t-q\Omega x\partial_y$. Linearization yields
$$D\delta+\partial_xu+\partial_yv=0,$$
$$Du-2\Omega v=-\partial_x(c_s^2\delta+\Phi),$$
$$Dv+(2-q)\Omega u=-\partial_y(c_s^2\delta+\Phi).$$
The perturbation obeys
$$\Delta_3\Phi=4\pi G\Sigma_0\delta(x,y,t)\delta_D(z).$$
Here $\delta_D$ denotes the Dirac measure, not the dimensionless density. For horizontal Fourier wavevector $k\ne0$, continuity and decay across the sheet force a vertical form $C e^{-|k||z|}$. Integrating the Poisson equation across $z=0$ gives jump $-2|k|C=4\pi G\Sigma_0\delta_k$, so $\Phi_k=-2\pi G\Sigma_0\delta_k/|k|$.

## 3. Theorem 1 (axisymmetric instability)
For $k_y=0$, nonzero frequency compressive modes proportional to $e^{i(kx-\omega t)}$ satisfy
$$\omega^2=\kappa^2+c_s^2k^2-2\pi G\Sigma_0|k|,$$
where $\kappa^2=2(2-q)\Omega^2$. Proof: eliminate density via $\omega\delta=ku$, and azimuthal velocity via $-i\omega v=-(2-q)\Omega u$ in the radial Euler equation. The zero-frequency balance mode is not lost from the full system but is excluded from the elimination. Complete the square:
$$\omega^2=c_s^2(|k|-\pi G\Sigma_0/c_s^2)^2+\kappa^2-(\pi G\Sigma_0/c_s)^2.$$
Thus some compressive mode has negative squared frequency iff $Q=\kappa c_s/(\pi G\Sigma_0)<1$. At $Q=1$ there is a marginal mode. At $G=0$, all compressive frequencies are real. This is the standard gas Toomre criterion, not a new result or a nonaxisymmetric instability theorem.

## 4. Theorem 2 (sheared wave reduction)
Let $k_y\ne0$, $k_x(t)=k_{x0}+q\Omega k_y t$, and use a real density amplitude $d$ with complex velocity amplitudes $iU,iV$. Differentiating the phase $k_x(t)x+k_y y$ using $D$ cancels its coefficient of $x$. With $H(t)=c_s^2-2\pi G\Sigma_0/\sqrt{k_x(t)^2+k_y^2}$, the full linear system reduces exactly to
$$\dot d=k_x U+k_y V,\quad \dot U=2\Omega V-k_xHd,$$
$$\dot V=-(2-q)\Omega U-k_yHd.$$
Conversely any solution of these ODEs generates a linearized real solution by taking real parts of the wave. Continuous coefficients yield unique solutions on bounded time intervals. Constant phase gives the slope $dy/dx=-k_x/k_y$; the absolute pitch relative to azimuth satisfies $\tan i=|k_y/k_x|$ when $k_x\ne0$. Winding is a kinematic consequence of differential rotation; density amplification depends on the ODE, not simply on winding or mean radial inflow. In the rigid rotation case $q=0$, rotation symmetry allows the wavevector to be aligned with $x$, so Theorem 1 also gives a nonaxisymmetric plane-wave example.

## 5. Experiment and counterexamples
The deterministic RK4 experiment uses units $\Omega=c_s=k_y=1$, $k_x(0)=-3$, $q=1$, $0\le t\le6$, $d(0)=1,U(0)=V(0)=0$, and varies $g=2\pi G\Sigma_0$ over 0, 1, 2, 3. The respective sampled peak $|d|$ values at step .001 are 1.109872, 1.596159, 8.008263 and 335.883788. The endpoint max difference on step-halving from .002 to .001 is $1.98\times10^{-10}$. Normalize initial density arbitrarily small to remain within the linear regime; the largest ratio alone does not imply nonlinear validity. At $g=2$, $Q=\sqrt{2}>1$, yet a nonaxisymmetric wave transiently amplifies. At $g=3$, $Q<1$, axisymmetric instability is also possible. These are specific initial conditions, not an optimization or observational result. Uniform equilibrium and stable circular orbits refute universal inflow. Shear alone can incline a wave but cannot guarantee concentration.

## 6. Proof scope and reproducibility
Run python3 experiments/run.py and python3 tests/test_regression.py. The exact Python output records 103 checks. Lean candidate support certifies finite phase arithmetic and ordering, not differential calculus or PDE existence. Kernel verification is recorded separately in LEAN_AUDIT.md. CCGV-07C: establish nonlinear finite-time amplification and a global gas/stellar disk with bounded angular-momentum transport, then compare density-wave baselines. A central black hole is not needed for this local mechanism.

## References and disclosure
1. J. Binney, *The shearing sheet and swing amplification revisited*, 2019, <https://arxiv.org/abs/1906.11696>.
2. C. Dobbs et al., *Formation of Molecular Clouds and Global Conditions for Star Formation*, <https://ned.ipac.caltech.edu/level5/Sept13/Dobbs/Dobbs3.html>.
3. Original hypothesis: <https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16>.

The owner supplied the research direction. ChatGPT assisted derivations, writing, experiments and code. Standard mechanisms are explicitly attributed; no independent peer review or originality claim.
