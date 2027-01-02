---
title: "UPSAM-C4: Calibrated Residual Quantum Coherence"
subtitle: "A two-path operational null, complementarity witness, and preregistered discrimination protocol"
author: "Ilakkuvaselvi Manoharan"
date: "28 December 2026"
---

**Research ID:** UPSAM-C4 · **Version:** 0.1 (exploratory preprint)  
**Affiliation:** Independent Researcher, Naperville, Illinois, USA  
**ORCID:** https://orcid.org/0009-0008-8073-5416  
**License:** CC BY 4.0 for this manuscript.  
**Status:** Theory, analytical reductions, 15 kernel-checked finite Lean declarations and synthetic arithmetic; no physical experimental data.

## Abstract

The Universal Probabilistic State Assignment Model (UPSAM) asks whether an observable interaction can provide a definite record while underlying quantum possibilities continue to evolve. Standard quantum theory already predicts measurement-conditioned states, renewed superposition after unitary evolution, decoherence, and conditional quantum erasure. C4 isolates a narrower, experimentally discriminable question: after independent calibration of the complete which-path instrument, can an **unconditioned** two-path interference contrast exceed its standard quantum bound? We derive the standard marker-overlap formula, prove a pure-marker distinguishability--visibility identity and a conservative classifier bound, derive quadrature reconstruction and calibration error budgets, and distinguish interference conditioned on erasure from unconditional marginal results. An all-herald scoring design includes no-click and double-click trials, randomized phases, blinded calibration, a conservative finite-sample statistical witness, and replication criteria. Exact rational and integer exercises reproduce 29,442 synthetic cases; the companion Lean 4.19.0 suite kernel-checked 15 narrowly scoped algebraic and logical declarations, with individually audited standard axiom dependencies. A significant residual, if replicated after controls, would challenge the *specified calibrated model*, not by itself establish new quantum dynamics, survival of consciousness, or a preferred ontology. The physical residual hypothesis is open.

**Keywords:** quantum coherence, which-path information, complementarity, quantum eraser, single-photon interferometry, Lean, finite-sample inference, measurement.

## 1. Motivation and scope

In the motivating computational analogy, a variable has a space of possible states, interactions record selected outcomes, and later evolution generates further possibilities. The foundational UPSAM paper (v0.1, [public repository](https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel)) showed that classical probability vectors alone lose quantum relative phase and cannot predict every subsequent measurement. Its discrete Lean suite and exact CI evidence are historical, not claims that the present physical conjecture has been proved.

Standard quantum theory describes interactions as quantum instruments; an outcome-conditioned state can evolve unitarily and acquire coherence in a chosen basis. Unread records still matter through entanglement. A quantum eraser can reveal coherent fringes in correlated subensembles while the unconditioned distribution is unchanged. Complementarity bounds visibility and distinguishability [1]. Nondestructive optical photon detection has been demonstrated [2], but such a detector is technically different from a destructive photodiode and can have imperfect survival; detecting the same ordinary photon twice is not assumed.

This paper tests a precisely defined departure from a calibrated reference model, not all interpretations of quantum mechanics. It asks whether a residual amplitude exists *in the all-trial marginal* beyond calibrated overlap, imbalance, losses and background. The correct falsifiable null is standard instrument dynamics plus quantified nuisance parameters. A global pure state retaining coherence across path--marker correlations is standard and is distinct from locally observable path coherence.

## 2. Operational definitions and hypotheses

Let the signal path be a qubit, marker Hilbert space $M$, and two normalized marker states $|m_0\rangle, |m_1\rangle$. The ideal balanced state after marking and phase setting $\phi$ is

$$|\Psi_\phi\rangle=\frac{|0\rangle|m_0\rangle+e^{i\phi}|1\rangle|m_1\rangle}{\sqrt2}.$$

Define $\gamma=\langle m_1|m_0\rangle$, $x=\operatorname{Re}\gamma$, $y=\operatorname{Im}\gamma$. Measurement in the Hadamard output basis gives probabilities $p_\pm$ and signed ideal contrast $z=p_+-p_-$. The marker is ignored in this primary statistic, not selected by its outcome.

- **H0 (calibrated instrument null):** the signal follows quantum mechanics with the independently estimated instrument, including marker overlap, phase alignment, imbalance, and measurement/loss response. Allowed nuisance parameter set $\Theta$ is a calibrated confidence set, established without looking at the signal-test data.
- **H1 (residual-coherence alternative):** the phase-sensitive marginal contrast vector lies outside the calibrated null confidence region by a nonzero amount, consistently across randomized cycles and independent replication. This alternative is operational; it does not specify a new CPTP channel.
- **H2 (pure-marker reduction):** in a restricted balanced pure conditional-marker model, optimal which-path distinguishability $D$ and visibility $V$ satisfy $D^2+V^2=1$. Mixed systems and imperfect marker readout generally yield a weaker inequality or calibrated bound.
- **H3 (identifiability conditions):** phase settings, heralds, detector outputs, gate definitions, marker calibration and exclusions are independently specified. Unknown nuisance functions that freely depend on phase would make a residual non-identifiable.
- **H4 (sampling assumptions):** trial-indexed scores are bounded and independent conditional on preregistered settings and stationary nuisance values for the finite-sample calculation. Drift, source correlation and adaptive acquisition require block-level analysis or valid alternatives; no unconstrained iid claim is made.

## 3. Focal lemma and numbered reductions

**UPSAM-C4-L1 (Calibrated marginal interference witness).** Under H0--H4, a jointly calibrated bound on the standard model's contrast vector and a simultaneous sampling confidence region give a conservative one-sided rejection rule. The physical hypothesis is the possible existence of a repeatable out-of-model residual; the witness itself is a mathematical/statistical implication.

### R1. Marker-overlap and complementarity reduction

Trace out the marker:

$$\rho_P=\frac12\begin{pmatrix}1&e^{-i\phi}\gamma\\ e^{i\phi}\bar\gamma&1\end{pmatrix}.$$

Projection onto $|+\rangle$ gives

$$p_+(\phi)=\frac{1+x\cos\phi+y\sin\phi}{2},\qquad
z(\phi)=x\cos\phi+y\sin\phi.$$

Thus $V=\sqrt{x^2+y^2}=|\gamma|$. Orthogonal marker states give $\gamma=0$ and no unconditioned ideal fringe. Equal marker states up to phase give full ideal visibility. For pure normalized markers the trace-distance distinguishability is

$$D=\tfrac12\| |m_0\rangle\langle m_0|-|m_1\rangle\langle m_1|\|_1
=\sqrt{1-|\gamma|^2}.$$

*Derivation.* In their two-dimensional span, write $m_1=\bar\gamma m_0+\sqrt{1-|\gamma|^2}u$ with $u$ orthogonal to $m_0$. The difference of the two rank-one projectors has trace zero and determinant $-(1-|\gamma|^2)$. Its two possible nonzero eigenvalues are $\pm\sqrt{1-|\gamma|^2}$. This yields $D^2+V^2=1$, including the coincident-state limit.

**R1.H1** The two-real-coordinate Gram identity

$$(ac+bd)^2+(ad-bc)^2=(a^2+b^2)(c^2+d^2)$$

follows by expansion; Lean checks the integer polynomial analogue. **R1.H2:** zero overlap gives zero fringe in every quadrature. **R1.H3:** equal norm square $n$ yields the scaled budget $n^2$; Lean checks the exact integer specialization. The pure complex Hilbert-space trace-norm argument above is analytic, not kernel-formalized here.

Operationally a measured marker classifier's distinguishability lower bound $D_{L}$ can be conservative. With equal path priors and two-outcome classifier $E$, define $D_{\mathrm{obs}}=|\Pr(E=1|0)-\Pr(E=1|1)|$. By the variational characterization of trace distance, $D_{\mathrm{obs}}\leq D$. If $D_{L}\leq D_{\mathrm{obs}}$ with calibrated coverage, under the pure-marker null

$$V\leq\sqrt{1-D_L^2}.$$

For broader mixed-state instruments use the appropriate certified complementarity bound [1] and a forward model, rather than treating detector counts as optimal state discrimination. A detector that is switched off need not erase a physically retained marker.

### R2. Quadrature reconstruction and error rejection

At cardinal phases the ideal contrasts are $(x,y,-x,-y)$. Under a constant offset $b$,

$$q_x=\tfrac12[z(0)-z(\pi)],\quad
q_y=\tfrac12[z(\pi/2)-z(3\pi/2)].$$

They reconstruct $(x,y)$ and cancel $b$. An offset varying between opposing phases contributes half its difference and does *not* cancel. A phase-dependent response or setting-correlated loss can mimic coherence. This motivates calibration rather than merely assuming all residuals are new physics.

**R2.H1:** reconstruct the midpoint and signed contrast at fixed-point scale $m$ using $m\pm x$. **R2.H2:** both port masses stay in $[0,2m]$ whenever $-m\leq x\leq m$ and $m\geq0$. **R2.H3:** constant offset cancels, while differing offsets add $b_0-b_\pi$ to the doubled contrast. These exact integer statements are separately identified in Lean.

If the incident populations are $p$ and $1-p$ then ideal contrast is $2\sqrt{p(1-p)}\operatorname{Re}(e^{-i\phi}\gamma)$, so imbalance attenuates the fringe. The raw detected contrast may additionally include unequal efficiency and dark counts. Model detector responses separately for each setting, with a null confidence region derived from independent calibrations and uncertainty bounds.

### R3. Eraser controls and marginal consistency

For orthogonal markers define $|e_\pm\rangle=(|m_0\rangle\pm |m_1\rangle)/\sqrt2$. Conditioning on these outcomes prepares signal states with opposite fringe terms:

$$p_+(\phi|e_\pm)=\tfrac12(1\pm\cos\phi).$$

The two marker outcomes each have probability $1/2$. Summing both gives $p_+(\phi)=1/2$. An observed conditional fringe is therefore a positive control, not evidence of excess marginal coherence. Quantum erasure with separated choices is experimentally established [3,4]; the interference is recovered in correlations, not by retrocausally changing exhaustive unconditioned counts.

**R3.H1:** exact equal-weight fringe/antifringe cancellation $(m+x)+(m-x)=2m$. **R3.H2:** a partition into exhaustive marker alternatives preserves their combined count; the Lean proof is elementary count arithmetic, not a general no-signalling theorem. Analytically, tracing a trace-preserving local marker channel leaves the distant signal marginal invariant. Any new dynamics must preserve observed no-signalling, positivity and normalization or explicitly supply a physically consistent alternative.

### R4. Calibrated confidence witness

Let $Z\in\{-1,0,+1\}$ be the all-herald score from a permitted detector outcome: +1 for a single click at plus only, -1 for minus only, 0 for no click or double click. With $n$ independent trials assigned to each phase, define

$$\widehat x=(\bar Z_0-\bar Z_\pi)/2,\quad
\widehat y=(\bar Z_{\pi/2}-\bar Z_{3\pi/2})/2.$$

The mean of $2n$ bounded signed phase-adjusted observations represents each contrast. Hoeffding's inequality gives $\Pr(|\widehat x-x_*|>t)\leq2e^{-nt^2}$ and the same for $y$. A union bound controls both by $4e^{-nt^2}$. The starred quantities are actual mean raw contrasts, not necessarily the ideal marker overlap.

Let $B_{\mathrm{cal}}$ be a validated upper bound on the norm of standard predicted raw contrast across the entire null confidence set (including systematics). With failure probability at most $\alpha_{\mathrm{cal}}$, the true contrast satisfies $\|q_*\|_2\leq B_{\mathrm{cal}}$ under H0. If the simultaneous measurement event holds, then by the triangle inequality

$$\|\widehat q\|_2\leq B_{\mathrm{cal}}+\sqrt2\,t.$$

Reject the specified null only when the observed norm exceeds this bound, using $t=\sqrt{\log(4/\alpha_{\mathrm{meas}})/n}$ and $\alpha_{\mathrm{cal}}+\alpha_{\mathrm{meas}}\leq0.05$. A calibration-only estimate of pure-state visibility is not automatically a bound on raw contrast with setting-correlated artifacts. Obtain $B_{\mathrm{cal}}$ by independently characterizing the entire score response model and taking a conservative supremum, adding systematic bounds once. If a bounded null cannot be defended, no test is reported.

**R4.H1:** if measured value $o\leq t_*+e_m$ and $t_*\leq b+e_c$, then $o\leq b+e_m+e_c$. **R4.H2:** two-sided errors combine into a two-sided residual interval. **R4.H3:** a contrast outside a valid componentwise box contradicts the box assumptions. Lean formalizes these signed-integer order reductions; Hoeffding, trace distance and real norm arguments are analytical, not proved by the finite Lean source.

This is a sufficient rejection rule, not an equivalence, and the false-positive bound is conditional on calibration assumptions and the sampling model. The exact null could be true even if the assumed instrument is wrong. A null result bounds repeatable excess in the tested apparatus and cannot distinguish interpretations that predict identical outcomes.

### R5. All-herald denominator and loss reduction

For each phase record plus-only $N_+$, minus-only $N_-$, no-click $N_0$, double-click $N_b$, and $N=N_++N_-+N_0+N_b$. Then $\bar Z=(N_+-N_-)/N$ when $N>0$ and $|\bar Z|\leq1$. Do not drop no-click or double-click trials. A coincidence-only curve can be biased by outcome-dependent acceptance. Record a separate conditional-on-survival diagnostic and the acceptance fraction; do not label it the primary witness.

**R5.H1:** accepted single clicks cannot exceed all heralds. **R5.H2:** signed all-herald count lies between $-N$ and $N$. **R5.H3:** if a fixed recorded signed sum is completed by at most $M$ bounded scores, the completion lies in the interval $[S-M,S+M]$. Lean checks these elementary count/order consequences under explicit premises. Their assumptions do not guarantee a physically valid herald detector; that is an experimental obligation.

## 4. Experimental implementation and calibration plan

The practical minimal experiment uses a heralded photon's path qubit and its polarization as a coherent marker, rather than two independent absorbing detectors attempting to see the same traveling photon. A polarization- or path-based single-photon Mach--Zehnder is suitable; a true nondestructive cavity measurement is a separate, more demanding follow-up [2]. Use established laboratory laser and electrical safety procedures with supervision. No apparatus has been acquired or operated in this work.

**E0 — independently calibrate.** Fix herald definition, coincidence window and detector time gates; record heralded $g^{(2)}(0)$ or equivalent source-purity diagnostic, accidentals with displaced gates, arm balance, phase-reference stability, detector efficiencies/dead time, background, double-clicks, marker preparation and classifier confusion matrix. Calibrate path states by blocking one arm at a time and measuring marker discrimination using independent samples. Calibrate phase-dependent raw response and drift using matched reference runs, with uncertainty and coverage. Freeze $\Theta$, a bound $B_{\mathrm{cal}}$, nuisance model and instrument configurations before unblinding test outcomes.

**E1 — settings.** Randomize interleaved blocks of four cardinal phase settings (0, $\pi/2$, $\pi$, $3\pi/2$) and marker regimes: identical (no record), partially distinguishable (known tunable overlap), near-orthogonal (primary), coherent reversal/eraser (control), source blocked/dark (background), and one arm blocked (classical detector-response control). Time stamps and settings are fixed prospectively. Independent randomization is recorded; block structure must be represented in the analysis.

**E2 — counts and data.** Save one immutable row per eligible herald: trial ID, run and block, assigned phase and marker setting, calibration version, marker outcome if measured, plus/minus gate clicks, score, inclusion decision and reason determined solely by preregistered gate and hardware validity rules. Use a separate housekeeping file for equipment, detector calibrations, phase logs, raw file hashes, code commit, timestamps and any documented interruption. The test uses all trials meeting its predetermined eligibility rule, not just surviving clicks. Detector saturation or synchronization failure invalidates a prespecified block or triggers a repeat justified before inspecting contrasts.

**E3 — primary and controls.** The primary setting is near-orthogonal markers, all heralds, four randomized phases, with planned confidence $\alpha_{\mathrm{cal}}=\alpha_{\mathrm{meas}}=0.025$. Identical markers should produce observable interference; an orthogonal marker gives negligible calibrated marginal coherence; partial settings should follow the independently estimated contrast; eraser coincidence classes should exhibit opposite conditional fringes whose exhaustive sum does not. If these controls fail, classify the primary run as instrument-invalid or inconclusive, not as evidence against quantum theory.

**E4 — power and stopping.** With measurement radius $t=0.01$ per component, $n=\lceil\log(4/0.025)/0.01^2\rceil=50,752$ heralds per phase, 203,008 primary heralds across four settings. The simultaneous vector radius is $\sqrt2\,t\approx0.01414$. This is a conservative precision design under H4, not guaranteed power for a chosen alternative. Choose a minimum scientifically relevant excess before collecting data; plan power from expected calibrated $B_{\mathrm{cal}}$, loss and contrast vector with simulations or exact likelihood. If calibration uncertainty dominates, increased heralds cannot alone solve it. Do not stop for significance; repeat exactly on a second apparatus or independent day with frozen analysis.

**E5 — decision.** First check calibration coverage and control validity. Next compute vector and confidence bound; report the observed raw scores, full outcome counts, calibration intervals and confidence region, not merely a p-value. If the inequality is exceeded and controls pass, label it an out-of-model residual requiring independent replication and systematic reconsideration. If not, report upper bounds/compatible region. Compare standard quantum instrument fit versus an explicit alternative only after both are defined, with model selection or held-out prediction. A phenomenological residual $\epsilon$ can be introduced as a component of $q_*-q_{\mathrm{std}}$, subject to physical consistency; a nonzero fitted $\epsilon$ alone is not a new law.

## 5. Reproducibility and verification

The bound and state formulas are analytic consequences of standard quantum theory and concentration inequalities. The 15 Lean declarations in `lean/UPSAMC4.lean` are exact restricted signed-integer and natural-number results; the companion audit reports the actual source SHA-256, checker commit and axiom output. They do not prove complex density operator positivity in arbitrary dimension, the physical residual hypothesis, or the iid nature of an experiment. The public checker is pinned to Lean 4.19.0. Exact synthetic tests enumerate the real Gram arithmetic, quadrature probabilities, rational complementarity and erasure, exhaustive count bounds, and calibration-error intervals; 29,442 cases and three regression tests passed locally. The finite case grid is synthetic arithmetic, not observed frequencies.

Run `lean research/UPSAM-C4/lean/UPSAMC4.lean` from the pinned UPSAM repository, then `python3 research/UPSAM-C4/experiments/checks.py` and `python3 -m unittest discover -s research/UPSAM-C4/tests -v`. The same file can be checked in the public hosted workflow; private mirrors should reuse the exact source hash and evidence, not incur redundant compute. No failure or partial checker result will be described as verified.

## 6. Open problems and falsification conditions

- **C4-O1:** implement a validated physical raw contrast model and bound $B_{\mathrm{cal}}$ with independent metrology. This is the first decisive obligation.
- **C4-O2:** perform the preregistered near-orthogonal marker experiment, controls and independent repeat. Without real counts, C4-H1 is open.
- **C4-O3:** if a robust residual survives, construct an explicit alternative dynamics with probabilities in range, composition, complete positivity/appropriate generalized operational constraints, no-signalling, and conservation consistency. Distinguish apparatus deviations from physical novelty.
- **C4-O4:** expand formalization from discrete kernels to complex finite-dimensional operators, instrument composition, trace norm, and concentration bounds using pinned Mathlib interfaces. Do not silently upgrade the present finite evidence.
- **C4-O5:** develop an independent prediction for changing measurement timing at fixed instrument; a change in state due to intervening unitary evolution is not distinct from ordinary quantum mechanics.

The theory is falsifiable only in its stated operational extension. If no residual survives with controlled uncertainty, that extension's parameter is constrained; a broad metaphysical claim not specifying observables is not tested. An apparent residual must not be interpreted as evidence for consciousness persisting after death, a computer simulating the universe, or instantaneous assignment across spacelike events.

## 7. Conclusion and disclosure

The focal result is a calibrated marginal witness, supported by exact finite checked algebra and a conservative experimental design. Standard quantum complementarity provides a strong obstacle to the idea that complete recorded path information and full marginal coherence coexist. Quantum erasure, nondestructive measurement and subsequent evolution supply controls and preserve the legitimate computational intuition, but are not new phenomena predicted uniquely by UPSAM. The open scientific objective is a reproducible, model-discriminating result with independent calibration.

The organizing research question originates with Ilakkuvaselvi Manoharan. AI assistance contributed literature-guided development, derivations, formal proof source, synthetic arithmetic and manuscript drafting. This is an exploratory, non-peer-reviewed theoretical preprint; no laboratory data, new physical law, or author-specific attestation is asserted.

## Exact verification receipt

The public PR-head checker succeeded at commit `355e6acf912758cd2734dd22074c6cd113ef1db1`: [GitHub Actions run 52443038162](https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/actions/runs/52443038162), job 162230541717, Lean 4.19.0, toolchain commit 6caaee842e94. The source SHA256 is `ae790ba2b2ef155bb446e41df139fc0d425a5728e41fa2fe4eb024a59de967fb`. Fifteen printed axiom audits contain only standard Lean dependencies (one none; one propext only; eight propext and Quot.sound; five additionally Classical.choice); no sorryAx. The 29,442 exact checks and three regression tests also succeeded in CI. No physical hypothesis is verified by this finite algebraic suite.

## References

1. B.-G. Englert (1996), Fringe Visibility and Which-Way Information: An Inequality. *Physical Review Letters* 77, 2154–2157. https://doi.org/10.1103/PhysRevLett.77.2154
2. A. Reiserer, S. Ritter, G. Rempe (2013), Nondestructive detection of an optical photon. *Science* 342, 1349–1351. https://doi.org/10.1126/science.1246164
3. X.-s. Ma et al. (2012/2013), Quantum erasure with causally disconnected choice. https://arxiv.org/abs/1206.6578
4. Delayed-choice quantum eraser for the undergraduate laboratory (preprint). https://arxiv.org/abs/1601.06089
5. J. Watrous (2018), *The Theory of Quantum Information*, Cambridge University Press. https://jhwatrous.github.io/books-and-courses.html
6. W. Hoeffding (1963), Probability inequalities for sums of bounded random variables. *Journal of the American Statistical Association* 58, 13–30. https://doi.org/10.1080/01621459.1963.10500830
7. Manoharan, I. (2026), Universal Probabilistic State Assignment Model (UPSAM), v0.1. https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel
