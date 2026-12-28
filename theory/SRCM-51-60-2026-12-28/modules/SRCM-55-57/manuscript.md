# SRCM-55-57: Pilot, Prospective Registration and Blinded Acquisition Protocol

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0

**Status:** digital rehearsal plus prospective laboratory protocol. No physical pilot, external registration, enrolled site, data acquisition or participant consent. The author originated the research concept and directed the research; ChatGPT extensively assisted analysis, code, Lean, simulation, literature review and writing. CC BY 4.0 intended for eligible authorized manuscript; not peer reviewed.

## Abstract

We specify a pilot-to-confirmatory separation, evidence gates, fixed stopping and loss-inclusive acquisition for a two-arm test of a proposed extra quantum record-sensitive loss. We run a deterministic synthetic rehearsal using three scenarios of 56,515 pairs each, including an exact indistinguishability counterexample. This verifies data and decision logic, not physical dynamics. No final registration may occur before a laboratory agrees and fixes the actual apparatus.

## 55. Pilot protocol and feasibility stopping

RQ55: Can a laboratory demonstrate sufficient conventional coherence, validated reset, stable phase, controlled leakage and calibration before confirmation? First stage: use a heralded single-photon platform or qualified material marker; characterize source herald, detector dead time/dark counts, phase, timing and ancillary marker write/inverse gates. Measure control-arm contrasts using the four sequences in SRCM-51-54 plus a persistent-copy dephasing control. Select T and arm settings prior to prospective registration; log all changes, failures and drift. Pilot data may choose apparatus but cannot be reused as confirmatory data. Partition exploratory and independent validation calibration runs.

An illustrative 2,500 scheduled shots per control setting has conservative width-2 Hoeffding 95% half-width about 0.0543, before multiple-comparison correction. This is enough for coarse debugging, not the 0.005 calibration target. Choose pilot sample and downtime by instrument throughput and prespecified engineering objectives with the lab. In the final pilot report, list measured raw headroom lower bound, loss and double-click rates, matched physical channels, calibration covariance/drift, finite-lag carryover checks, and deviations. Lack of significant serial correlation does not prove independence. If reset cannot be justified, use independent sessions/blocks as units with a separately derived bound and sample plan; repeated copies of a single draw do not provide increasing independent information. No pilot pass is asserted.

## 56. Prospective design: concentration and gates

Let $D_i=X_{S,i}-X_{R,i}\in[-2,2]$ for independent pairs. Let $Y=\bar D-D_0$ (conventional contrast independently frozen). On calibration event $|\nu|\le B$, $E[Y]=\theta+\nu$. Statistical Hoeffding radius $r_s=\sqrt{8\log(2/\alpha_s)/n}$ with $\alpha_s=0.025$. Union bound with calibration failure $\alpha_c=0.025$ yields simultaneous coverage at least 0.95 if the conditional statistical bound holds given independent frozen calibration. Reject the no-extra-loss null if $Y>B+r_s$, calibration and data integrity pass, and directional test fixed. $\theta\ge0$ is a model prediction, not assumed for raw inference.

For effect $\theta_*>2B$ and $\beta=0.2$, worst-case mean is at least $\theta_*-B$. The one-sided radius $r_\beta=\sqrt{8\log(1/\beta)/n}$. Sufficient $r_s+r_\beta<\theta_*-2B$ gives

$$n>\frac{8(\sqrt{\log(2/\alpha_s)}+\sqrt{\log(1/\beta)})^2}{(\theta_*-2B)^2}.$$

At target 0.05 and B=0.005, 56,515 pairs, 113,030 scheduled heralded trials; r_s=0.024906. Conditional power >=0.80 under stated design, joint calibration-and-rejection lower bound 0.775 (conservative union bound). 0.10, 0.03 and 0.02 effect targets imply 11,164, 226,057 and 904,225 pairs respectively; at target 0.01 the bound cannot guarantee power because $\theta_*-2B=0$. These are conservative design calculations rather than observed power.

Registration gates: named laboratory and confirmed role, final instrument config, independent calibration certificate, positive raw-headroom certificate, justified reset or new cluster design, chosen exposures/dwell and exact physical trigger, code/hash/calibration versions, randomization procedure, sample size, missingness policy, power/alpha allocation, blind custody and planned open data. Register before acquisition; attach locked protocol and code/hash to OSF Registries [2], verify date and identifier, maintain versions/deviations. OSF requires completed submission and approval/archiving; a GitHub protocol or draft is not an external registration. Draft JSON intentionally has null fields. No actual registration now.

## 57. Unconditional blinded data and digital rehearsal

Schedule eligible herald before arm assignment; independent fair order per pair; freeze timing and phase. Include all scheduled eligible heralds in denominator; classify ambiguous/no-click outcomes as score zero under fixed rules. A truly missing row is not a zero: if m scores missing across n scheduled pairs, the unknown contrast contribution has absolute value <= m/n and must widen the interval, or the gate fails. No new trials replacing failures after assignment. Capture protocol SHA, session, pair, slot, coded arm, herald ID/time, event code, calibration ID, reset status, data manifest and checksum. Blinded custodian generates separate randomization seeds and a secret nonce/code mapping, commits hash and does not disclose until data/exclusions/calibration/code locked. Analyst uses coded labels and reports blinded descriptive statistics; operator blinding may be infeasible, explicitly document. No efficacy peeking.

**Executed synthetic dry run:** Python seeded 20261228 generated three scenarios, 56,515 pairs each (169,545 scenario-pairs, two identical scenarios intentionally); 0 measured records. The ideal null contrast was -0.000177 with interval [-0.030083, 0.029729]. In the specified 0.05 signal scenario contrast 0.050677 and interval [0.020771, 0.080583]. An ordinary unmatched noise scenario with identical score probabilities generates the exact same scheduled sequence and canonical JSON SHA-256 as the signal scenario. The algorithm flags both under a hypothetical valid calibration; it expressly refuses actual physical inference. The 12 regression tests validate fixed sample arithmetic, invalid rows, duplicate slots, missing pairs, assignment, rate mapping and equivalent synthetic scores. Initial floating point comparison failure recorded; corrected to tolerance, no change to mathematics. Seed is synthetic only, never a real allocation seed.

## Formal scope

`missing_contrast`, `cluster_duplicate`, `budget`, `prereg_required`, `custody_required`, `score_invariant_swap` in shared Lean source verify finite numerator and logical implications. Stochastic theorem applied analytically, not formally proved in Lean. Presence check in code cannot authenticate a real certificate. Reproduce in parent directory: `lean lean/SRCMVI.lean`; `python experiments/readiness.py`; `python -m unittest discover -s tests -v`. Files `publication/registration-draft.json`, `publication/acquisition-schema.json`, evidence JSON/logs, manifest. Actual hardware, independent calibration, final OSF registration, blind custodian and raw data are missing.

## References

[1] Manoharan, SRCM-V, https://sci-layer.vercel.app/articles/single-reality-commit-model-v.

[2] OSF Support, Registrations and Preregistrations, https://help.osf.io/article/330-create-a-preregistration.

[3] W. Hoeffding, Probability Inequalities for Sums of Bounded Random Variables, JASA 58, 13-30 (1963), https://doi.org/10.1080/01621459.1963.10500830.

[4] Englert, Fringe Visibility and Which-Way Information, https://doi.org/10.1103/PhysRevLett.77.2154.
