# UPSAM-C4.2 / C7-R4 — Independent all-herald calibration witness
Working theoretical preregistration skeleton, December 29, 2026. No lab data has been received, no calibrated B_cal reported, and no experiment is represented as completed.

## Observable and randomized design
At each predetermined exposure g, independently randomize the phase among 0, π/2, π, 3π/2. Retain every primary herald; encode single plus as +1, single minus as -1, none or double as 0. Preserve raw event categories, timestamps, phase, exposure and assignment order. The signed score Y is always in [-1,1]. Use independent calibration and primary acquisition, prespecified sample sizes by phase, detector-loss/dropout controls, blinded labels where practical, calibration of phase drift, marker overlap, ordinary dephasing, detector asymmetry and background. Use independent replicate runs. With correlated/drifting events, the independent-sample bound below cannot be used without a justified martingale/block design or validated dependence model.

## Atomic C4.2-R1.H1 — simultaneous score intervals
Under independent bounded scores in each fixed predeclared group j, with n_j observations, Hoeffding's inequality gives P(|mean_j-EY_j|>e_j)≤2 exp(-n_j e_j²/2). For M prespecified groups (all phases, exposures, calibration and primary comparisons), choose e_j=sqrt(2 log(2M/α)/n_j). A union bound gives simultaneous coverage ≥1-α; no assumption of independence between group intervals is required by the union bound. Counts must not be selected based on outcomes without an appropriate sequential method. This is a theoretical confidence method, not a collected sample.

## Atomic C4.2-R2.H1 — two-quadrature confidence radius
For true means m_φ, define A=(m_0-m_π)/2, B=(m_π/2-m_3π/2)/2 and signed-score fringe amplitude V=sqrt(A²+B²). Estimates replace means by observed group averages. On the simultaneous score event,
|Ahat-A|≤(e_0+e_π)/2=:r_A, |Bhat-B|≤(e_π/2+e_3π/2)/2=:r_B.
The reverse triangle inequality gives |Vhat-V|≤sqrt(r_A²+r_B²)=r_V. This estimates the amplitude of the all-herald signed score (not postselected visibility). A conventional visibility interpretation requires a separate validated measurement model.

## Atomic C4.2-R3.H1 — independent null envelope
From a calibration sample independent of the primary outcome sample, let δ≥0 bound the systematic transfer error between calibrated and primary null apparatus under documented conditions. Then L_cal=max(0,Vhat_cal-r_cal-δ), B_cal=Vhat_cal+r_cal+δ. A primary residual in the increasing-visibility direction is certified at the stated simultaneous coverage only if Vhat_obs-r_obs>B_cal; an extra-dephasing direction requires Vhat_obs+r_obs<L_cal. If L_cal=0, the ratio method is not informative. When L_cal>0, the simultaneous interval for V_obs/V_null is [max(0,Vhat_obs-r_obs)/B_cal,(Vhat_obs+r_obs)/L_cal] if B_cal>0. This interval does not by itself identify a physical mechanism. Calibration systematic δ must be independently justified; choosing it after observing primary residual invalidates the procedure.

## Atomic C4.2-R4.H1 — unresolved physical research
The extra-dephasing proposal V_obs/V_null=exp(-γg) is a standard effective channel unless independently constrained effects exclude ordinary environmental noise. Preregister exposure units and model, α, M, sampling scheme, systematic bounds and all exclusions; use calibration to verify assumptions, not outcome-dependent fitting. Report multiple comparisons, all failed controls, missingness and stability. Replicate independently. The prior 203,008 herald count was a planned estimate, not observations. There are no measured means, error bars, calibration values or p-values in this note.

## Reference
W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, Journal of the American Statistical Association 58(301):13–30 (1963), DOI 10.1080/01621459.1963.10500830. C7 analysis and channel background: https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/pull/2 .

## Verification scope
Prior C4 finite inequalities (calibrated_witness_sound, two_sided_error_budget, signed_herald_score) are applicable to restricted fixed-point error bounds; their original canonical proof batch remains https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/pull/1. The Hoeffding and reverse-triangle arguments here are analytical, not new Lean-verified probability theorems; full statistical formalization remains open.
