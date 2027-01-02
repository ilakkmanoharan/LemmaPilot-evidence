# UPSAM-C4 pre-registration protocol (draft, no experimental data)

## Objective
Reject only a specified independently calibrated standard quantum instrument model, not quantum mechanics or interpretations wholesale.

## Apparatus and sequence
Heralded single-photon source; two-path interferometer with tunable coherent path marker (e.g. polarization); variable phase; fixed output gates; independent marker preparation/readout calibration; balanced or measured imbalance. Ordinary final detectors absorb the photon. Randomized phase/marker block order must be fixed before acquisition.

- Baseline: identical marker states / high visibility.
- Near-orthogonal markers: primary all-herald score.
- Intermediate marker overlaps: calibration cross-check.
- Marker measured in eraser basis: opposite conditioned fringes; sum to marginal.
- One arm blocked separately and source blocked: dark/cross-talk and setting-dependent detector/offset controls.
- Calibrate source purity, gates, accidentals, loss, dead time, phase and marker distinguishability, raw response nuisance parameters. Bound raw contrast across independently validated null set, not just ideal visibility.
- Freeze the calibration confidence set, alpha split, null bound, inclusion/exclusion rules, phase order seed and minimum relevant residual before unblinding.

## Trial schema
```csv
run_id,block_id,trial_id,phase,marker_setting,calibration_version,herald_time,plus_click,minus_click,marker_outcome,score,eligible,exclusion_reason
```
The primary score is +1 for plus-only, -1 for minus-only, 0 for no/double click, on every eligible herald. Never remove a no-click based on outcome. Fix technical invalidity rules before analysis; report invalid trials and reasons. Keep raw metadata, count report, phase order, software commit and SHA256.

## Analysis
Per phase collect n=50752 independent eligible heralds (illustrative precision target), 203008 across four phases, before testing. Use signed means at phase 0 vs pi and pi/2 vs 3pi/2. With Hoeffding/union bound, t=sqrt(log(4/0.025)/n) <= .01; vector radius sqrt(2)*t <= .01415, under independence. Calibrate B_cal at simultaneous 97.5% confidence with independent calibrations and nuisance systematics. Reject only if ||qhat|| > B_cal + sqrt(2)*t and all controls valid. A null bound on ideal marker overlap alone is inadequate if the raw response has phase-dependent artifacts. Stationarity/independence must be checked; if not, predefine valid block-level inference. No optional stopping. Publish compatible confidence set, not a bare significance statement.

## Replication
Repeat on an independent day and preferably different apparatus, with identical predefined analysis and external metrology. A deviation is an out-of-model residual, not proof of measurement-created existence. Report control failures and missing data as inconclusive, not favorable evidence.
