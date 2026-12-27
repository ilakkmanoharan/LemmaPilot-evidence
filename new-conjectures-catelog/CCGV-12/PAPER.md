# CCGV-12: Observational distinguishability from conventional galactic dynamics

**Ilakkuvaselvi Manoharan** — Independent Researcher, Naperville, Illinois, USA  
ORCID: https://orcid.org/0009-0008-8073-5416  
27 December 2026 · v0.1 · AI-assisted research draft, not peer reviewed. Manuscript license: CC BY 4.0 (original text only).  
Original conversation: https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16

**Status:** Numerical scale bound; preregistered observation plan. No Lean kernel check claimed.

## Abstract
We formulate a decisive comparison of the central-black-hole-only model, distributed gravitational potential, and an additional inward transport hypothesis. A reliable test must allow evidence against the research hypothesis.

## Newtonian scale calculation
Using $G=4.30091\times10^{-6}$ kpc (km/s)$^2$/solar mass, $M=4\times10^6$ solar masses and $R=8.2$ kpc, a central point mass yields $v=\sqrt{GM/R}\approx1.448$ km/s. The estimated local circular velocity is about 233 km/s. The ratio of squared velocities is about $3.86\times10^{-5}$; equivalently the spherical-equivalent enclosed mass needed for 233 km/s at this radius is about $1.04\times10^{11}$ solar masses. A real disk is not spherical: the equivalent mass is an illustrative proxy, not a mass measurement. The black-hole-only Newtonian circular model fails by orders of magnitude, without testing all possible dark matter or modified-gravity models.

## Preregistered test protocol
Define H0: distributed axisymmetric potential with nonaxisymmetric perturbations and independently constrained velocity dispersions; H1: H0 plus a transport coefficient $k(r)$ predicting a signed material radial velocity; H2: central mass only with a material-spiral trajectory. Fix data cuts, radial bins, reference frame, selection function, and error covariance before fitting. Fit H0/H1 on training galaxies, compare predictive likelihood and radial velocity residuals on disjoint holdout galaxies; use parameter-count penalties or held-out prediction. Use H2 as the simple rejected rotation-curve baseline. Require the same physical parameters to explain rotation curves, arm pitch, radial flux and stellar kinematics; density patterns alone are insufficient evidence. Estimate uncertainty by bootstrap across independent objects, not individual correlated pixels. A computational-source hypothesis CCGV-08 additionally needs an independently measured $C$ and a specified coupling. No real data fit has been performed; synthetic tests check arithmetic only.

## References
McMillan, https://arxiv.org/abs/1608.00971; NASA Galactic center, https://science.nasa.gov/mission/webb/science-overview/science-explainers/what-is-the-center-of-our-galaxy-like/; Reid et al. https://doi.org/10.1088/0004-637X/783/2/130.

## Verification and release status
Analytical arguments are subject to independent review. Reproduce relevant finite/synthetic checks with `python3 ../CCGV_validation.py` from this folder. Numerical checks do not prove general results. See `../VERIFICATION.md` for Lean/toolchain status and `../../theroy/CCGV/` for the preserved discussion in full archives. No venue acceptance or DOI is claimed.
