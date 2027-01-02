---
title: "CSBAD-07D | Operational Gravitational Discrimination"
author: "Ilakkuvaselvi Manoharan, Independent Researcher (ORCID 0009-0008-8073-5416)"
date: "2026-12-28 | Version 0.1 | Research-stage preprint draft"
geometry: margin=0.9in
fontsize: 11pt
---

# Abstract

We extend CSBAD-07C by separating operational workload calibration, conserved ordinary mass-energy, and a parameterized anomalous gravitational response. For stationary compact conserved stress in a flat-background weak-field expansion, the stress trace integral vanishes, eliminating a potential spurious pressure contribution to the monopole. Matched workload contrasts cancel affine drift and yield an explicit sensitivity bound. We provide a randomized, blinded, energy-matched experiment specification. No physical measurements or independently calibrated anomalous coupling exist.

# 1. Background and questions

Q1: Can the workload be independently measured in physical units without counting already-accounted energy twice? Q2: What does weak-field general relativity predict under matched total sources? Q3: When is an additional workload coefficient statistically identifiable? Q4: What experimental precision is needed?

In the earlier CSBAD-07C, the scalar-field stress tensor was conserved on shell, but its relation to operation counts remained conjectural. The present work is a falsification-oriented sequel, not a new field equation. Let hardware events of a fixed, documented class be counted in a proper-time gate, with number $N$, gate duration $\Delta\tau$, and comoving volume $V$. An independently calibrated conventional energy cost $e_*$ produces the workload proxy $W=e_*N/(V\Delta\tau)$ (W/m$^3$). The quantity $E_*=e_*N_*$ for a reference operation count $N_*$ is an energy-equivalent normalization, not an assertion of stored new energy. The raw counter N and measured heat/power must be logged independently. If operation cost varies across contexts, calibrate $e_*$ by class and freeze the calibration before analysis, instead of using a universal logical operation energy. In particular, integrating dissipated power gives energy delivered over time, not the energy still contained in the apparatus. Calorimetry and electrical power measurements plus emitted heat and stored energy account for the ordinary source.

# 2. Conserved-source reduction

Use signature $(-,+,+,+)$ and $x^0=ct$. At leading weak-field order for stationary, compact, sufficiently smooth total stress-energy on Minkowski background assume $\partial_i T^{ij}=0$. For each spatial pair i,j (no sum on i), the product rule gives

$$\partial_k(x^i T^{kj})=T^{ij}+x^i\partial_k T^{kj}=T^{ij}.$$

The divergence theorem and compact support imply $\int T^{ij}d^3x=0$. In particular $\int\sum_i T^{ii}d^3x=0$. This is the stationary stress-integral identity (Laue theorem), applied to the *complete* apparatus, including mechanical support. In the stationary linearized approximation the active monopole is

$$M_{\rm lin}=c^{-2}\int (T^{00}+\sum_i T^{ii})d^3x=E_{\rm total}/c^2.$$

It does not follow that the spatial stress makes no contribution at finite distance, during switching, or in self-gravitating nonlinear GR. Nor does it apply to a subsystem subject to external forces. Any ordinary energy, momentum, heat, pressure, support, electromagnetic, and redistribution effects must be included in the baseline. The stronger matched-total-source result is conditional: if total stress and compatible initial/boundary data are identical and the GR solution is unique up to gauge, geometric observables are identical. The gravitational field depends on physical sources, not software semantics. A candidate extra tensor must be included in a conserved total tensor, with explicit exchanges; adding the same heat as a separate field would double count. Scalar $P(X)$ from 07C remains a constitutive hypothesis, not a laboratory calibration.

# 3. Operational anomalous response

For a far-field stationary test at distance r, define signed acceleration residual after conventional source subtraction. The alternative response is

$$y_i=b_0+b_1 t_i+\alpha s_0 z_i+u_i,\qquad s_0=GE_*/(c^2 r^2),$$

where dimensionless $z_i$ is the independently acquired, centered workload contrast relative to $N_*$, $\alpha$ is dimensionless, and $u_i$ includes measurement noise and unmodeled conventional effects. This is a phenomenological calibration model. It would correspond at the monopole level to an independently conserved extra effective mass $\alpha E_* z/c^2$ when the full source is stationary and compact. Negative z denotes a contrast, not negative absolute mass. No local covariant action realizes this fitted response without additional physical hypotheses. H0 is $\alpha=0$ under the stated residual model. Two physically identical stress-energy configurations can have different computational labels without any GR residual.

For arbitrary observations, let X be the nuisance design matrix and let P be its orthogonal projector. If $z\in \operatorname{col}(X)$, an apparent effect can be absorbed into nuisance coefficients; $\alpha$ is not identifiable. Otherwise $z_\perp=(I-P)z$ is nonzero and the least-squares estimator, after subtracting the conventional signal, is

$$\hat\alpha=\frac{z_\perp^T y}{s_0\|z_\perp\|^2},\qquad
|\hat\alpha-\alpha|\leq
\frac{\|(I-P)u\|}{|s_0|\|z_\perp\|}.$$

Proof: multiply by $z_\perp^T$, use orthogonality to X and $z_\perp^Tz=\|z_\perp\|^2$, then Cauchy-Schwarz. If z is collinear with energy or thermal covariates, no sample size resolves this failure.

# 4. Four-gate cancellation theorem

For equally spaced gates $t_i=i\Delta t$ with contrasts $(+1,-1,-1,+1)$, define $C(y)=y_0-y_1-y_2+y_3$. Both $C(1)=0$ and $C(t)=0$. Thus

$$\hat\alpha=C(y)/(4s_0),\qquad
|\hat\alpha-\alpha|\leq\epsilon/|s_0|$$

if each residual error is bounded by $\epsilon$. Proof: the workload contrast has C(z)=4 and the triangle inequality bounds $|C(u)|\leq4\epsilon$. If independent zero-mean noise has common standard deviation $\sigma$, the variance of the estimator is $\sigma^2/(4s_0^2)$ per block; averaging B independent blocks divides variance by B. A two-sided normal approximation with systematic contrast bound $\epsilon_{\rm sys}$ yields the planning half-width

$$w_{95}=\frac{1.96\sigma/(2\sqrt B)+\epsilon_{\rm sys}}{|s_0|}.$$

The normal interval needs an appropriate sampling model; real drift, correlation, workload miscalibration and multiple comparisons require separate control. The signs must be randomized by block between ABBA and BAAB, used consistently in the contrast, and not leaked to the analyst before lock. A bounded systematic uncertainty does not vanish with increasing B.

# 5. Experimental protocol (proposed, not conducted)

1. Use one shielded apparatus with fixed mechanical supports; choose high and low counts of the predeclared operation class at matched total dissipated energy. Use independently instrumented compensating loads and equal timing. Log measured voltage/current, temperature gradients, heat flux, motion, EM fields and mass configuration. Independent calibration must establish delivered vs stored energy and sensor transfer function.
2. In pilot runs, characterize sensor readout, gravitational reference mass response, ambient tides, vibration, thermal expansion, electromagnetic coupling, nonlinear drift, autocorrelation and settling time. Quasistatic interpretation requires settling; otherwise fit the full time-dependent conventional transfer function. Use differential sensing, sham workloads, reversed contrast order, and independent thermal-only controls. Reference mass calibration verifies sensitivity without asserting detection of 100 J.
3. Predeclare z, conventional gravity model (including multipoles and supports at finite r), exclusion rules, nuisance design, systematic envelope, minimum effective sample size, zero-residual null, primary contrast and confidence interval. Randomize ABBA/BAAB within blocks; blind analysts; record immutable raw data.
4. Check design rank and measured energy mismatch before unblinding. Compare with null and thermal-only shams. A nonzero residual requires independent replication and exclusion of ordinary source and detector changes before interpreting it as anomalous gravity. A null result constrains only the specified alpha model.

# 6. Synthetic calculation and feasibility

For illustration, $E_*=100$ J, $r=0.1$ m, $G=6.67430\times10^{-11}$ SI and $c=299792458$ m/s give $s_0=7.42616027\times10^{-24}$ m/s$^2$. The corresponding mass-equivalent is approximately $1.11\times10^{-15}$ kg. Under hypothetical $\sigma=10^{-12}$ m/s$^2$, B=10,000 independent blocks and $\epsilon_{\rm sys}=10^{-13}$ m/s$^2$, $w_{95}\approx1.48\times10^{10}$. These are chosen illustrative values, not claimed sensor performance. Even with infinite blocks the systematic floor would exceed $10^{10}$ for alpha. This design is therefore *not* a feasible alpha=1 test at the illustrative uncertainty. A proposed experiment must first establish a sensitivity budget and independently bound the conventional residual. 109,142 exact synthetic arithmetic checks verify the affine cancellation and worst-case error envelope over finite integer grids.

# 7. Open obligations

H07D.1: Demonstrate repeatable hardware calibration and a noncollinear workload contrast with complete source accounting. H07D.2: Construct a physically admissible coupled conserved stress-energy theory whose weak-field limit independently predicts alpha, not merely fits it. H07D.3: Carry out the calibrated blinded test and independent replication. These remain open; the work establishes an operational rejection/bounding methodology, not new physics or a measured gravitational contribution.

# References

- D. Giulini, Laue's Theorem Revisited: Energy-Momentum Tensors, Symmetries, and the Habitat of Globally Conserved Quantities, arXiv:1808.09320 (2018), https://arxiv.org/abs/1808.09320.
- R. M. Wald, General Relativity (1984), classical GR and linearized field equations.
- NIST, 2022 CODATA speed of light, https://physics.nist.gov/cuu/Constants/Value/c.html.
- I. Manoharan, CSBAD-07C (2026), https://sci-layer.vercel.app/articles/csbad-07c-operational-workload-covariant-stress-energy.

# Verification, provenance and license

Eight supporting integer-algebra theorems in lean/CSBAD07D.lean were checked with Lean 4.19.0; vector projection, differential geometry and statistical claims are analytic only. Run tests/verify.sh with pinned Lean and Python/NumPy. Evidence: evidence/FINAL_CHECKS.log. Ilakkuvaselvi Manoharan originated and directed the research questions; ChatGPT developed the derivations, models, code, formalization, numerical checks and manuscript. No independent human derivation or review of this particular draft is attested; no experimental or clinical data. Manuscript proposed CC BY 4.0, consistent with author preference, pending venue-specific review. No DOI or peer-review claim.
