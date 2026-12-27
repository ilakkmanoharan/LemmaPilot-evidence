---
title: 'CCGV-12B: Exploratory joint lensing–dynamics comparison with 15 SLACS galaxies'
author: 'Ilakkuvaselvi Manoharan (research-program owner; AI-assisted draft)'
date: '27 December 2026 | v0.3'
---
ORCID: <https://orcid.org/0009-0008-8073-5416>. Research preprint draft; intended CC BY 4.0 for original analysis and code, not third-party data. Parent: [CCGV-12, PR 20](https://github.com/ilakkmanoharan/ilak-conjectures/pull/20). Author review pending.

## Abstract
We compare a conventional singular isothermal sphere (SIS) mass proxy with a common multiplicative lensing-to-dynamics scale against 15 published SLACS galaxy lenses. A fixed alternating train/test split yields a modest held-out log-error change. An exact nuisance-parameter equivalence proves that this one-scale model cannot independently identify new gravity. This exploratory use of real, GR-derived lensing masses is not a gravity measurement or evidence of computational collapse.

## 1. Questions and dataset
Q1: Can a lensing-versus-dynamics discrepancy be defined using real public measurements? Q2: Does a common multiplicative scale improve a simple held-out prediction? Q3: What prevents interpreting that scale as new gravity? Use all 15 galaxies in published Table A1 [1], which reports Einstein radii and GR-derived projected masses from Auger et al. [3] and SDSS aperture velocity dispersions from Bolton et al. [2]. Table order, numerical columns, units, and source URL are preserved in experiments/slacs.csv. These are selected massive early-type lenses, not a random galaxy sample. No target is excluded. The tabulated dispersions are not aperture-corrected.

## 2. Model derivation and assumptions
An isotropic spherical isothermal equilibrium with one-dimensional dispersion $s$ has $\rho(r)=s^2/(2\pi G r^2)$ under the SIS assumptions. Projecting along the line of sight yields $\Sigma(R)=s^2/(2G R)$ since $\int_{-\infty}^{\infty}(R^2+z^2)^{-1}dz=\pi/R$. Integrating over the projected disk gives
$$M_{SIS}(<R)=\pi s^2 R/G.$$
Use $s=\sigma_{SDSS}$ as a rough observed proxy and $G=4.30091\times10^{-6}$ kpc (km/s)$^2/M_\odot$. For galaxy $i$ let $r_i=\log[M_{E,i}/M_{SIS}(R_{E,i})]$. Baseline predicts $r_i=0$; model B predicts constant $r_i=\alpha$. Model B is phenomenological: it is not a solution of a modified-gravity field equation or the workload model.

## 3. Theorems: calibration and degeneracy
For nonempty training set, unweighted squared residual $L(\alpha)=\sum_i(r_i-\alpha)^2$ is minimized uniquely at the sample mean $\bar r$ by completing the square $L(\alpha)=L(\bar r)+n(\alpha-\bar r)^2$. Test with the held-out set, not the same training points. Moreover, model $M_E=e^\alpha\pi s^2R/G$ coincides exactly with the baseline using effective dispersion $s'=e^{\alpha/2}s$. Hence a free multiplicative dispersion calibration and an extra lensing multiplier are observationally indistinguishable in this reduced model. This equality applies to each galaxy, not merely the mean. A new physical parameter requires separately constrained anisotropy, mass profile, stellar tracer, lensing geometry, external convergence and selection. The tabulated $M_E$ values already assume a gravitational lens model; raw imaging and dynamical likelihood are essential for actual alternative-gravity inference.

## 4. Experiment using real tabulated data
Eight alternating rows (1,3,...,15) form the training set; the remaining seven form test. This is a declared deterministic split for the current exploratory analysis, not a preregistered experiment. The fitted log scale is 0.04325666, mass multiplier 1.04420587, equivalent dispersion multiplier 1.02186392. Training RMSE in natural log mass ratio improves from 0.10582064 to 0.09657572; held-out RMSE from 0.19390900 to 0.18414790. This small difference does not demonstrate significance, model validity or new gravity. We report per-row $2\delta s/s$ first-order dispersion-only log uncertainty; lens mass/radius covariance, selection and systematic errors are unmodeled, so we do not report a p-value or confidence interval. No observational claim about a central sink follows. The experiment is real-data descriptive analysis, not synthetic mock lensing.

## 5. Reproducibility and limitations
All 15 factual measurement rows (six fields per galaxy) are transcribed from [1]; consult the original publications for measurement and reuse terms. Run python3 experiments/run.py, then python3 tests/test_regression.py, with Python standard library; output records per-row ratios and split, 3 explicit regression assertions plus deterministic rerun. Lean support verifies a simple exact finite parameter nonidentifiability certificate, not SIS continuum derivation or astronomy. Next CCGV-12C: generate predictions from a conserved CCGV-08C action in extended lenses and fit raw lensing observables and stellar kinematics with a full GR+dark-matter baseline and priors; independently measure workload rather than fitting a free scale. If workload is collinear with conventional predictors, the hypothesis is not identifiable.

## References and disclosure
1. Published Table A1, *Basic properties of the 15 SLACS lens galaxies*, Oxford Academic, <https://academic.oup.com/view-large/109888410> (data transcription).
2. A. Bolton et al., *The Sloan Lens ACS Survey. V. The Full ACS Strong-Lens Sample*, 2008, <https://arxiv.org/abs/0805.1931>.
3. M. Auger et al., *The Sloan Lens ACS Survey. IX. Colors, Lensing, and Stellar Masses of Early-type Galaxies*, 2009, <https://arxiv.org/abs/0911.2471>.
4. Original hypothesis: <https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16>.

The owner provided the scientific question; ChatGPT assisted sourcing, derivation, manuscript writing, data transcription and analysis. Third-party factual measurements are attributed, not represented as the author's measurements. Independent review and publication checks pending.
