---
title: "CSBAD-07E | Conserved Computational Sources and Identifiable Gravity"
author: Ilakkuvaselvi Manoharan
date: "2026-12-28 | Version 1 | CC BY 4.0"
---

# Abstract
We extend CSBAD-07D by a covariant scalar proxy, an operational identifiability theorem for calibrated residuals, and a conditional confidence bound with a systematic-error budget. A diffeomorphism-invariant action gives an on-shell conserved stress tensor, but the tensor is conventional matter stress-energy unless a physically calibrated extra coupling is established. No measurement of a new force is claimed. The focal lemma is the projected identifiability and robust upper bound; differential tensor analysis and statistical coverage are analytic, with individually indexed real-arithmetic Lean certificates.

# 1. Background and questions
Q1: Can a proposed computational degree of freedom be modeled covariantly? Q2: When can its effect be separated from ordinary mass-energy and nuisance variables? Q3: What sensitivity would an independently calibrated instrument need to constrain an anomaly? General covariance and the Bianchi identity require a conserved total gravitational source. A count of operations has no unique stress tensor or invariant physical normalization. We distinguish the actual measured workload $w$ (a declared apparatus-dependent scalar in a specified rest frame), the scalar field proxy $\chi$, and an operational anomaly coefficient $\alpha$. No relationship among them is presumed. Units in the action are natural units; units in the laboratory model are SI.

# 2. R1 -- Covariant source and conservation
Assume a smooth four-dimensional Lorentzian metric of signature (-,+,+,+), torsion-free Levi-Civita connection, smooth scalar field, constant $Z>0$, and smooth potential $V$. Choose a compactly supported variation or boundary conditions eliminating surface terms. The action is

$$S_\chi=\int \sqrt{-g}[-Zg^{\mu\nu}\partial_\mu\chi\partial_\nu\chi/2-V(\chi)]d^4x.$$

Variation in the field gives $Z\Box_g\chi-V'(\chi)=0$. Metric variation gives

$$T_{\mu\nu}^{\chi}=Z\partial_\mu\chi\partial_\nu\chi-g_{\mu\nu}[Z(\nabla\chi)^2/2+V(\chi)].$$

The product rule and metric compatibility give $\nabla^\mu T_{\mu\nu}^{\chi}=(Z\Box_g\chi-V'(\chi))\partial_\nu\chi$: the two terms containing the Hessian cancel because the Hessian of a scalar is symmetric. Hence H1.1 (analytic): the field is separately conserved on shell if decoupled. H1.2 (Lean scalar reduction, on_shell_conservation): a vanishing Euler-Lagrange residual times any field derivative vanishes. Coupled fields exchange energy; only total stress-energy is conserved without separate field equations. A prescribed external workload source would in general spoil separate conservation and must include its controller.

This does not prove an anomalous force. In minimal Einstein gravity the stress is part of ordinary energy. A factor multiplying the entire scalar action may be absorbed into field normalization and potential parameters unless independent nongravitational calibration fixes them. H1.3 (open): construct a covariant microscopic identification of operation density with a field and a nonredundant, independently measured extra coupling. A field redefinition, stress bookkeeping, or arbitrary workload unit is not such identification.

# 3. R2 -- Projected identifiability focal lemma
Let $y\in\mathbb R^n$ be calibrated acceleration residuals after the conventional prediction, $X$ a known full-column-rank nuisance design (including intercept, drift and sensor terms), $x$ a prespecified anomaly template in acceleration units and $\beta$ nuisance coefficients. Model $y=X\beta+\alpha x+b+\epsilon$, with $b$ bounded unmodeled systematics. For independent homoscedastic Gaussian errors of known variance $\sigma^2$, set $M=I-X(X^TX)^{-1}X^T$, $r=Mx$, $k=\Vert r\Vert_2$. In a general known covariance use whitening before this projection.

Theorem H2.1 (analytic): if $k=0$, any $\alpha$ is observationally equivalent to a change in $\beta$ in the mean; if $k>0$, $r^Ty=\alpha k^2+r^T(b+\epsilon)$ and $\widehat\alpha=r^Ty/k^2$. Proof: $M$ is symmetric idempotent and $MX=0$. Then $r^Tx=x^TMx=k^2$, giving the result. When $r=0$, write $x=Xc$ and absorb $\alpha c$ into $\beta$. The two calibrated settings' elimination and nonzero-coefficient uniqueness are Lean statements projected_model and identifiable; confounded is the explicit rank-deficient counterexample. More sensors do not fix exact collinearity.

# 4. R3 -- Conditional statistical bound
Normalize the contrast $z=r^Ty/k$. Then $z=\alpha k+\delta+\varepsilon$, $\varepsilon\sim N(0,\sigma^2)$, and require independently established $|\delta|\le B$. If that systematic bound holds, the normal event $|\varepsilon|\le1.959964\sigma$ has 95% probability. Triangle inequality gives the signed interval

$$(z-B-1.959964\sigma)/k\le\alpha\le(z+B+1.959964\sigma)/k.$$

H3.1 (Lean bounded_interval, robust_upper): the deterministic implication on this event also yields

$$|\alpha|\le (|z|+B+1.959964\sigma)/k.$$

H3.2 (Lean budget_add, standardized_sensitivity): independent guaranteed component bounds add without assuming independence; increasing the residual design norm improves the random-error term. For estimated variance, correlated residuals, data-driven nuisance choices or multiplicity, use a validated covariance model, prespecified exact or simulation-calibrated intervals, and a held-out test. This bound is conditional on the noise model, the validity of the calibration and the prespecified analysis. No data-derived interval yet exists.

# 5. R4 -- Experimental design and sensitivity budget
Plan a blinded, randomized matched-workload versus sham comparison, with balanced power delivery, identical source enclosure, heat extraction and mechanical isolation. Prespecify template, sensors, contrast, measurement windows and rejection rules; independently calibrate nuisance slopes using deliberate changes with workload held fixed, and run source-mass and null-channel positive/negative controls. Use a calibrated differential accelerometer or comparable force sensor. Record temperature/gradients and expansion; currents and magnetic/electric fields; vibration and tilt; source masses, geometry and stored energy; and timestamps. Cross-check the projected rank and uncertainty with independent control data. Account for all mass-energy, radiation, stresses, and energy exchange (including power supply and thermal reservoirs). Newtonian energy-mass equivalence is only an illustrative benchmark, not the full gravitational source of an apparatus.

Example: a hypothetical 100 J localized energy difference at 0.1 m corresponds in a weak-field point-source approximation to $a_*=G(100\mathrm{J})/(c^2(0.1\mathrm{m})^2)=7.426\times10^{-24}$ m/s squared. Use a normalized anomaly template $x_i=\pm a_*$ after nuisance removal, 1024 balanced independent observations, and illustrative per-observation noise standard deviation $10^{-12}$ m/s squared, not an achieved instrument value. Specify per-observation projected bounds in acceleration units: thermal $10^{-14}$, electromagnetic $2\times10^{-14}$, mechanical $3\times10^{-14}$, conventional gravitational residual $10^{-14}$. In the worst-case aligned systematic direction the bound on $\delta$ is $\sqrt{1024}\,(7\times10^{-14})$. For a synthetic zero contrast, the absolute 95% sensitivity is approximately $1.77\times10^{10}$ on dimensionless $\alpha$ (run the experiment script for exact output). This is extremely weak; it is a prospective sensitivity calculation, not a real exclusion. H4.1 (open): physically calibrate all components and select apparatus from measured precision. H4.2 (open): perform blinded preregistered measurements and establish an observed bound. Use actual data or say unavailable.

# 6. Verification and dependencies
D-stage model: CSBAD-07D drift cancellation; canonical source https://github.com/ilakkmanoharan/ilak-conjectures/pull/44. Reproduce with tests/verify.sh and experiments/run.py. Lean formalizes the scalar algebra and deterministic bounds over real numbers using Mathlib, not full covariant differential geometry, matrix projection or statistical distribution theory. Synthetic regression tests validate the numerical design, rank failure, conditional interval and dimensional scale. The manuscript is not laboratory evidence, a peer-reviewed result, or proof that operations gravitate independently. The scalar action is a standard model, not a novelty claim.

# References and disclosure
1. R. M. Wald, General Relativity, University of Chicago Press (1984), standard covariant stress-energy and Einstein equations.
2. J. Frisch and F. Waugh (1933), Partial Time Regressions as Compared with Individual Trends, Econometrica 1, 387-401; M. Lovell (1963), Seasonal Adjustment of Economic Time Series and Multiple Regression Analysis, JASA 58, 993-1010.
3. CSBAD-07D (2026), https://sci-layer.vercel.app/articles/csbad-07d-operational-gravitational-discrimination.

Research direction and author attribution: Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416. AI-assisted drafting, mathematical derivation, Lean implementation and synthetic numerical experiments using ChatGPT; author review and independent scientific review outstanding. CC BY 4.0 for author-owned manuscript material.
