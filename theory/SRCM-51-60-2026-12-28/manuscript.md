# Single-Reality Commit Model VI: Laboratory Readiness, Experimental Gates and Partial Rate Identification

Research ID SRCM-51-60-2026-12-28 | Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0

**Publication and proof status:** prospective, AI-assisted methods preprint, not independently peer reviewed. Ilakkuvaselvi Manoharan supplied the original single-reality concept and objectives; ChatGPT extensively assisted research development, conditional proofs, Lean, simulation, citations and writing. The planned physical investigations have not been conducted. Manuscript license CC BY 4.0 where eligible and authorized.

## Abstract

We move from a proposed paired record/sham interferometry experiment to a staged feasibility and inference program. Three standalone companion papers cover independent laboratory qualification and coherence/noise (SRCM-51-54), pilot/registration/acquisition (SRCM-55-57), and rate identification/replication/theory revision (SRCM-58-60). Precise decision gates prevent interpreting missing calibration or physically unrecoverable coherence as evidence. Lean 4.19.0 checks 28 restricted finite/logical results, 12 Python regression tests pass, and three synthetic 56,515-pair scenarios exercise the pipeline. No lab collaborator, lab data, external preregistration or actual rate bound has been obtained.

## 1. Research questions and dependency sequence

51: identify/qualify prospective laboratory; 52: demonstrate positive unconditional conventional record-arm coherence; 53: independently establish nuisance/transfer error B; 54: validate matching, trigger and reset; 55: complete independent engineering pilot; 56: externally register locked protocol before confirmatory data; 57: acquire blinded scheduled observations; 58: estimate a specified physical rate conditional on calibrated exposure/headroom; 59: independent replication; 60: revision and model-set exclusion on actual observations. Dependency: 51 -> 52-54 -> 55 -> 56 -> 57 -> 58 -> 59 -> 60. Only candidate identification and pre-acquisition methods/software have been worked. Every physical gate remains open.

## 2. Laboratory feasibility reduction

Primary recommended prospect: Kwiat group, UIUC, documented single-photon, tomography, quantum-memory and quantum eraser work [1,2]. Zhong group UChicago studies quantum photonics and solid-state quantum networking [3]; Maurer UChicago material spin/sensing alternative [4]; NIST single-photon metrology [5]. Technical fit by literature, not a collaboration or verified availability. Ask for instrument review and independent calibration feasibility; no payment, access, or authorship agreements assumed.

In balanced fixed-phase readout the raw conventional score contribution is $q=\eta V\cos\phi$. The normalized fringe visibility alone omits detection efficiency. Bertocchi et al. [6] report net single-photon Sagnac visibility 0.992 +/- 0.004; hypothetical efficiency 0.65 gives q=0.6448 at zero phase, not a measured record-arm value. Candidate excess-loss law $\theta=q(1-e^{-\lambda A})$, positive exposure, finite nonnegative rate. Then $0\le\theta<q$ for q>0. Without positive record-arm headroom, no test of this response is possible. For target 0.05, q=0.6448 would correspond to lambda A=0.080715. This is design arithmetic only.

Persistent orthogonal environmental records conventionally suppress unconditional path interference; an untouched exported record cannot be undone locally. Reversible marker and persistent copy are distinct. Quantum erasure and complementarity [1,2,7] provide controls but not ontological proof. Define the new trigger in physical variables (written marker degrees of freedom, exposure, control). If a transient coherent marker does not constitute the proposed irreversible record, this experiment does not test that stronger claim. Standard phase-flip noise exactly mimics proposed attenuation; without independent control of that noise the extra law is not identified.

## 3. Calibration and power reduction

On independently justified simultaneous calibration event $|\nu|\le B$, and for independent pair outcomes $D_i=X_{S,i}-X_{R,i}\in[-2,2]$ with scheduled scores in {-1,0,1}, $Y=\bar D-D_0$ has expectation $\theta+\nu$. Hoeffding with alpha_s=0.025 gives $r_s=\sqrt{8\log(2/\alpha_s)/n}$. With independent calibration failure <=0.025 and statistical bound conditional on calibration, union bound gives joint coverage >=0.95. The fixed test is $Y>B+r_s$, if all gates pass. Worst-case power for theta target 0.05, B=0.005, beta=0.2 yields 56,515 independent pairs (113,030 scheduled trials), 80% conditional power. Sufficient $r_s+r_\beta<\theta_*-2B$. At 0.01 target and B=0.005 the sufficient condition is unattainable at finite n. Increasing n cannot cure an uncontrolled nuisance bias.

Independent ordinary calibration at 0.005 radius by width-4 Hoeffding alone requires 1,402,249 independent calibration pairs at alpha 0.025. Split budget 0.002/0.0015/0.0015 with alpha 0.025/3 yields 10,961,278/19,486,717/19,486,717 illustrative pairs. This resource hurdle justifies laboratory feasibility first; not an asserted cost or required best design. Trace norm, independent sensor model and rigorously bounded drift may reduce burden. A 2,500 shot pilot on width-2 scores has nominal single-setting radius 0.0543 at alpha 0.05, not sufficient for the advertised precision.

## 4. Engineering pilot, registration and digital evidence

Prospective instrument work: predeclared herald, two detectors, phase lock, coherent marker/inverse, matched sham and persistent-copy control; independent calibration, drift and reset; pilot separated from confirmatory sample; fixed stopping and full denominator; independent randomization/custody. A null/missing observation is distinct from a scheduled zero. Missing m outcomes adds m/n to two-sided score uncertainty. Independent session clusters replace pairs if independence cannot be justified. Establish instrument and calibration details with lab prior to actual OSF registration [8]. The packet's registration draft intentionally has missing site/config/certificates/registration/custody/raw data. It is not a registration receipt.

Seeded digital exercise: three scenarios of 56,515 pairs each, 169,545 scenario-pairs (two identical by construction), no real records. Null Y=-0.000177, interval [-0.030083,0.029729]; synthetic target Y=0.050677, interval [0.020771,0.080583]; synthetic unmatched noise yields EXACTLY the same raw sequence hash as target. Hence the statistical rule cannot distinguish the two without external calibration. Data integrity tests refuse malformed assignment/missing pair/duplicate slots, not claim authenticated lab data. Initial floating-point equality test failed then was fixed using tolerance; preserve both logs.

## 5. Conditional inversion and decision rules

If effect interval [L,U] simultaneously covers theta and positive exposures A in [A_l,A_u], q in [q_l,q_u] within [0,1], monotonicity yields lower 0 for L<=0 and $-\log(1-L/q_u)/A_u$ for 0<L<q_u. For 0<=U<q_l, finite upper $-\log(1-U/q_l)/A_l$; otherwise no finite upper justified. Proof: compare $L\le\theta\le q_u(1-e^{-\lambda A_u})$ and $q_l(1-e^{-\lambda A_l})\le\theta\le U$. If U<0 or L>=q_u>0 the finite nonnegative law is incompatible; q_u=0 and interval includes zero leaves all rates unidentified. Hypothetical U=0.015, q_l=0.55, q_u=0.70, A_l=0.8, A_u=1.2 gives upper 0.0345644 per exposure unit; not an empirical bound.

Register an independent laboratory's replication with separate calibration, operators, custody, site-specific q/A, and joint error allocation. For common lambda, intersection of two simultaneous intervals has coverage at least 1-alpha1-alpha2; disjoint intervals challenge the common model and assumptions. Only exclude model families whose *entire* calibrated prediction set lies outside the registered confidence set. Identical observable probability laws imply identical outcome-based decisions, so no universal ontological conclusion follows. GRW/CSL require actual parameter ranges, material mass-density calculation and control settings [9]. Full covariant physics and physical verification absent.

## 6. Formalization evidence and release structure

Exact finite/int common-denominator/logical results in `lean/SRCMVI.lean` (28 declarations) were compiled by Lean 4.19.0. Axiom audit lists only standard Lean axioms propext, Classical.choice, Quot.sound or no axioms; no sorry/admit or custom axioms. Real-valued logarithm, quantum density operators, physical calibration, stochastic concentration and statistical independence not kernel-formalized. Supporting mathematical statements are conditional, no empirical claim. Reproduce: `lean lean/SRCMVI.lean`; `python experiments/readiness.py`; `python -m unittest discover -s tests -v`. All evidence and exact sources in parent packet. Three companion papers in `modules/SRCM-51-54`, `modules/SRCM-55-57`, `modules/SRCM-58-60`, separately citable technical modules of the same research program rather than ten artificial duplicative papers.

## 7. Open problems and next decisive step

Secure a willing lab, independently validate raw coherence lower bound and nuisance precision in actual device, design matched physical interventions and reset, collect pilot without confirmatory reuse, preregister only after partner agreement and validated design. No physical experiment, empirical rate estimate, replication or proof that the multiverse cannot exist. A null or positive residual cannot establish ontology absent unique operational predictions. The program remains falsifiable only as a family of defined dynamical hypotheses.

## References

[1] Kwiat group, https://research.physics.illinois.edu/QI/photonics/; Herzog et al., PRL 75, 3034, https://doi.org/10.1103/PhysRevLett.75.3034.

[2] Kwiat et al., PRA 45, 7729, https://doi.org/10.1103/PhysRevA.45.7729.

[3] Tian Zhong, https://pme.uchicago.edu/directory/tian-zhong.

[4] Peter Maurer, https://pme.uchicago.edu/directory/peter-maurer.

[5] NIST, https://www.nist.gov/programs-projects/photonic-quantum-state-imaging-metrology.

[6] Bertocchi et al., Single-photon Sagnac interferometer, https://arxiv.org/abs/1312.7754.

[7] Englert, PRL 77, 2154, https://doi.org/10.1103/PhysRevLett.77.2154.

[8] OSF Registrations, https://help.osf.io/article/330-create-a-preregistration.

[9] Bassi et al., RMP 85, 471, https://doi.org/10.1103/RevModPhys.85.471.

[10] Hoeffding, JASA 58, 13-30, https://doi.org/10.1080/01621459.1963.10500830.

[11] Manoharan, SRCM-V, https://sci-layer.vercel.app/articles/single-reality-commit-model-v. Pinned predecessor research commit 1d285fc258d80b7be6801bd0255cc8e26f0f2de8.
