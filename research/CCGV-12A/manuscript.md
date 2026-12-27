---
title: 'CCGV-12A: Joint dynamical and lensing discrimination of a screened scalar proxy'
author: 'Ilakkuvaselvi Manoharan (research-program owner; AI-assisted draft)'
date: '27 December 2026 · v0.2'
---
ORCID: <https://orcid.org/0009-0008-8073-5416>. Intended CC BY 4.0 for original manuscript. Not peer reviewed; author review pending. Extends [CCGV-12, PR #20](https://github.com/ilakkmanoharan/ilak-conjectures/pull/20), uses CCGV-08A.

## Abstract

A conformal scalar tensor proxy changes circular dynamics without a direct change in leading-order lensing potential. In a restricted spherical point-source model with calibrated lensing mass, two positive excess measurements at distinct radii identify range and coupling magnitude uniquely. We specify failure cases and a synthetic recovery test. This is not observational evidence or a unique computational-collapse signature.

## 1. Questions and assumptions

Q1: Can the proxy be distinguished from a calibrated common-mass GR model? Q2: Are coupling and range identifiable? Q3 (open): can any observable distinguish the computational interpretation from conventional scalar-tensor gravity? Adopt CCGV-08A's conformal $A(\phi)=e^{\alpha\phi}$, $\alpha=\beta/M_P$, inverse range $\mu\ge0$, weak-field unscreened point-source model. Actual disks have extended mass, anisotropy and noncircular motion. Background [1,2].

## 2. Lensing/dynamics reduction

Write $ds^2=-(1+2\Phi_E)dt^2+(1-2\Psi_E)d\mathbf x^2$. Multiplication by $A^2\simeq1+2\alpha\phi$ gives physical potentials 
$$\Phi_J=\Phi_E+\alpha\phi,\qquad\Psi_J=\Psi_E-\alpha\phi.$$
Their sum is unchanged to first order; unparameterized null paths are conformally invariant. Dynamics responds to $-\nabla\Phi_J$ while lensing depends on $\Phi_J+\Psi_J$. Neglect quadratic scalar stress in the Einstein metric; assume $\Phi_E=\Psi_E=-GM/r$, and independently calibrated lensing mass $M_L=M>0$ within these approximations. Then 
$$D(r)=rv_c(r)^2/(GM_L)-1=C h(\mu r),\qquad
C=2\beta^2,\quad h(x)=(1+x)e^{-x}.$$
This expression is not a generic disk mass estimator.

## 3. Two-radius identifiability theorem

Suppose $0<r_1<r_2$, $C>0$, exact positive $D_1,D_2$ and $\mu\ge0$. Ratio $\mathcal R(\mu)=D_2/D_1=h(\mu r_2)/h(\mu r_1)$ is continuous, equals one at zero, tends to zero at infinity, and is strictly decreasing for $\mu>0$. Indeed 
$$\frac{d\log\mathcal R}{d\mu}=-\mu\left[\frac{r_2^2}{1+\mu r_2}-\frac{r_1^2}{1+\mu r_1}\right]<0,$$
since $r^2/(1+\mu r)$ increases for $r>0$. Thus every ratio in $(0,1)$ uniquely identifies $\mu>0$, and $C=D_1/h(\mu r_1)$ identifies $|\beta|=\sqrt{C/2}$. Ratio one identifies $\mu=0$ in this ideal model; ratio greater than one refutes the exact positive proxy. Sign of $\beta$ is unidentifiable. If $C=0$, $\mu$ is unidentifiable; near zero the derivative vanishes and practical inference is ill-conditioned. Unknown calibration can mimic constant excess, and at short range signal can be below noise.

## 4. Preregistered synthetic recovery and frontier

Generate synthetic dimensionless observations at 24 radii 0.4 through 5 with $C=0.32,\mu=0.7$ and seeded Gaussian noise $\sigma=0.01$. Train on even indices; nonnegative least-squares amplitude is solved for each inverse range on grid $[0,2]$; report held-out odd-index residuals and compare $D=0$. Exact noiseless two-radius inverse by bisection. Check null and calibration-degenerate cases. This is synthetic, not real survey data. Run python3 experiments/run.py and python3 tests/test_regression.py. Lean verifies additive lensing arithmetic only, not exponential uniqueness. See LEAN_AUDIT.md.

CCGV-12B: preregister real systems, baseline extended mass model, lensing and dynamical error covariance, screening, standard dark halo/density wave competitors and out-of-sample model comparison. Conventional scalar-tensor theories yield the same relation: even strong observational support for it cannot demonstrate garbage collection. An independent computational-specific observable is prerequisite.

## Numerical results

773 checks; exact inversion error 2.67e-15; synthetic fit recovered mu=0.718 and C=0.324005 versus injected 0.7 and 0.32. Held-out RMSE 0.01336 versus null 0.16744; exact zero and constant calibration cases checked. Each run is deterministic with documented parameters, and the regression test reran the script twice. These checks are not proofs or empirical astronomical measurements.

## References and disclosure

1. *Conformal Transformations and Weak Field Limit of Scalar-Tensor Gravity*, <https://arxiv.org/abs/1310.7097>.
2. *Gravitational-Wave Tests of General Relativity with Ground-Based Detectors and Pulsar-Timing Arrays*, scalar-tensor section, <https://doi.org/10.12942/lrr-2013-9>.
3. Original hypothesis: <https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16>.

Owner supplied computational hypothesis and observational direction; ChatGPT assisted reductions, writing, code and synthetic recovery. Human review pending; no actual observations, peer review or originality certification.
