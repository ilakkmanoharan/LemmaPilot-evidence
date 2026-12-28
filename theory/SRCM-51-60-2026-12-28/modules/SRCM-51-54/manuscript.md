# SRCM-51-54: Laboratory Feasibility, Coherence Headroom and Independent Calibration

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416 | 2026-12-28 | v1.0

**Status:** prospective AI-assisted methods preprint; no participating laboratory, physical pilot, measured SRCM visibility or calibration certificate. The author originated the record-centered research hypothesis and directed this investigation; ChatGPT extensively assisted mathematical development, coding, Lean, literature review and drafting. No peer review or author-specific personal review asserted. CC BY 4.0 intended where authorized.

## Abstract

We reduce feasibility of the Single-Reality Commit Model (SRCM) test to positive *unconditional* conventional coherence headroom, independently bounded arm-specific differences, and a physically specified record/sham intervention. A reported 99.2% net single-photon Sagnac visibility is a benchmark from independent literature, not measured in this protocol. A 5-percentage-point extra score deficit with a 0.5-point calibration bound demands 56,515 independent confirmatory pairs under a conservative concentration design; naive independent contrast calibration may require more than one million pairs. This is a feasibility and resource gate, not an experiment result.

## 51. Candidate laboratory and qualification

RQ51: Which laboratory can implement a reversible path-marker sequence, a specified test record channel, all-output herald scoring, and independent calibration? The University of Illinois Kwiat group reports optical quantum resources, tomography and memory; Kwiat coauthored quantum erasure demonstrations [1,2,6]. UChicago Zhong's photonics/material-memory work is a candidate complement [7]. Maurer group's spin and sensing work might support a material marker [8]. NIST's photonic quantum metrology project describes single-photon interference and phase analysis [9], making a possible metrology consultation. None is a participating institution, confirmed available, or shown to meet the numerical requirements.

Qualification requires a named willing investigator; facility authorization and laser-safety review; heralded source and two detector acquisition; path/marker control including attempted recovery; calibration methods, staff time, cost and instrument specifications; data-rights/independence agreement. Ask for a feasibility discussion, not a commitment to the theory. No budget is assumed. An independent engineer/physicist reviews the conventional model; a second laboratory is recruited only after protocol fidelity can be specified.

## 52. Raw endpoint and headroom lemma

Let scheduled herald output $X$ be +1, -1 or 0 (no usable output, including predefined ambiguous clicks). For a simple balanced, unbiased readout model, $P_+=(\eta/2)(1+V\cos\phi)$ and $P_-=(\eta/2)(1-V\cos\phi)$, with $P_0=1-\eta$, where $\eta$ is the unconditional usable-output probability. Thus $E[X]=\eta V\cos\phi$. This illustrative formula requires equal detection bias correction, fixed phase, validated herald and loss model; actual unequal efficiencies or accidental backgrounds require independent channel calibration. Observed raw score is always $(C_+-C_-)/N$, not $(C_+-C_-)/(C_++C_-)$.

The test uses standard record-arm headroom $q_R\in[0,1]$ (the predicted positive in-phase raw coherence contribution). The SRCM phenomenology is additional deficit $\theta=q_R(1-e^{-\lambda A})$, $\lambda\ge 0$, exposure $A>0$ operationally specified. Since $0\le 1-e^{-\lambda A}<1$ for finite rate, $0\le\theta< q_R$ for $q_R>0$. If $q_R=0$, all rates predict zero deficit. If $q_R\le\theta_*$, no finite rate reaches a positive target $\theta_*$. For robust detectability the target must exceed $2B$ (see companion paper) and be strictly below the independently lower-bounded headroom. Use conservative $q_{\min}>\theta_*$; stronger design margin $q_{\min}>\theta_*+2B$ is optional.

Bertocchi et al. [3] reported net visibility up to 0.992 +/- 0.004 in a fiber single-photon Sagnac interferometer. It does not establish raw record-arm visibility, matched controls or calibration. If, hypothetically, $\eta=0.65$, $V=0.992$, phase zero and bias negligible, $q_R=0.6448$, and $\lambda A=-\log(1-0.05/0.6448)=0.080715$. Independent literature visibility is not SRCM data. A persistent orthogonal which-path copy yields zero conventional headroom regardless of the high visibility of an untouched interferometer.

## 53. Independent error certificate

Freeze the conventional contrast $D_0$ using interventions and sensor data disjoint from the confirmatory contrast. For each arm $a$ consider predicted density operators or instrument outcome probabilities $\widehat\rho_a$ after loss/readout. If $\|\rho_a-\widehat\rho_a\|_1\le b_a$ and $\|M\|_\infty\le 1$, trace duality bounds a score discrepancy by $b_a$. The triangle inequality bounds contrast error by $b_S+b_R$. Equivalently, for count-level distribution errors $\sum_x|p_a(x)-\hat p_a(x)|\le b_a$, $|\sum_x x(p_a-\hat p_a)|\le b_a$. These are sufficient bounds, not claims that incomplete tomography measures an inaccessible environment.

Proposed budget 0.005 = channel/leakage 0.002 + phase/timing 0.0015 + detector/loss 0.0015. Each interval must cover transfer/drift inside the actual confirmatory window; simultaneous failure <= 0.025 using a Bonferroni split. Calibration must use negative control sequences where the specified new trigger is absent, independently characterized device noise, and independently validated transfer assumptions. Estimating the unknown record-specific loss on the target arm and calling it conventional calibration is circular. Unbounded record-dependent conventional noise makes the proposed new mechanism unidentifiable.

For a width-4 independent paired contrast, Hoeffding yields radius $r=\sqrt{8\log(2/\alpha)/m}$. A single 0.005 radius at alpha 0.025 takes 1,402,249 independent calibration pairs. Separate component halfwidths of 0.002 and 0.0015 at alpha 0.025/3 each take 10,961,278 and 19,486,717 pairs respectively, **illustrative conservative sample costs**, not a required implementation or measured performance. Physical instrument tolerances, validated tighter variance bounds, and cluster design may reduce cost; they must be prespecified and justified. A small pilot cannot certify such precision by counting alone.

## 54. Matched channels and the record-definition problem

Prepare path superposition and coherently couple to a marker. Define the trigger by a physical operation and time/exposure: e.g., marker bit written into specified recoverable degrees of freedom for dwell T, not 'seen' or 'consciousness.' Run a matched control with identical duration, control resources and selected noise measurements but no proposed trigger. In both conditions reverse all accessible marker interactions, record all heralds, recombine, and score. Include no-marker, coherent marker+inverse, deliberately persistent copied record (positive ordinary dephasing control), and matched sham. Measure record fidelity before erasure on an independent diagnostic ensemble; do not condition primary results on it.

For a pure two-path joint state $\psi=(|0\rangle|E_0\rangle+|1\rangle|E_1\rangle)/\sqrt{2}$ the reduced off-diagonal is $\langle E_1,E_0\rangle/2$. Englert's duality [4] constrains path visibility and distinguishability. An exported orthogonal record untouched by recovery removes the interference in standard quantum mechanics. Conditional sorting can display fringes without restoring unconditional coherence [1,2]. A truly reversible transient marker may fail the user's original 'irreversible record' definition; explicitly test only a stated transient trigger until a physical objective collapse law connects it to durable records.

For two slots with potential sham and record scores $s_j,r_j$, fair order gives twice expected contrast $(s_1-r_2)+(s_2-r_1)=(s_1-r_1)+(s_2-r_2)$. A carryover term $c$ in slot-2 sham instead adds $c$ to this expression. Reset and drift therefore require prospective tests; fair randomization alone is not a cure.

Ordinary random phase flips with $p=(1-e^{-\lambda A})/2$ cause the same coherence attenuation as the phenomenological law. This exact counterexample makes independent nuisance restrictions essential. A successful fit alone does not distinguish ontologies.

## Verification and reproduction

Supporting Lean declarations in shared `lean/SRCMVI.lean`: ready_partner, calibration_required, absence_blocks, raw_score, max_effect, inadequate_headroom, positive_headroom_margin, calibration_sum, margin_stable, confounding_identity, order_balance, carryover_bias, phase_flip_identity. They certify finite integer numerator relations and logic only, not Hilbert-space dynamics, Hoeffding theorem, independence or a physical record law. The displayed analytic arguments are conventional algebra/standard cited results under explicit hypotheses. Run Lean 4.19.0 and Python 3: `lean lean/SRCMVI.lean`, `python experiments/readiness.py`, `python -m unittest discover -s tests -v`. Shared logs and manifest in parent packet. No physical results.

## Open conjectures and next step

H51: a laboratory agrees to a qualified feasible implementation. H52: positive recoverable raw score headroom survives independently calibrated record protocol. H53: calibration bound below 0.005 with validated transfer. H54: matched physical intervention and reset, and a non-circular operational trigger. If headroom or calibration fails, redesign or report infeasibility, do not interpret a null result.

## References

[1] Herzog, Kwiat, Weinfurter & Zeilinger, Complementarity and the Quantum Eraser, Phys Rev Lett 75, 3034 (1995), https://doi.org/10.1103/PhysRevLett.75.3034.

[2] Kwiat, Steinberg & Chiao, Observation of a quantum eraser, Phys Rev A 45, 7729 (1992), https://doi.org/10.1103/PhysRevA.45.7729.

[3] Bertocchi et al., Single-photon Sagnac interferometer, https://arxiv.org/abs/1312.7754.

[4] Englert, Fringe Visibility and Which-Way Information: An Inequality, Phys Rev Lett 77, 2154 (1996), https://doi.org/10.1103/PhysRevLett.77.2154.

[5] Manoharan, SRCM-V (2026), https://sci-layer.vercel.app/articles/single-reality-commit-model-v.

[6] Kwiat Group, https://research.physics.illinois.edu/QI/photonics/; faculty https://physics.illinois.edu/people/directory/profile/kwiat.

[7] Zhong, faculty research, https://pme.uchicago.edu/directory/tian-zhong.

[8] Maurer, faculty research, https://pme.uchicago.edu/directory/peter-maurer.

[9] NIST, photonic quantum state imaging metrology, https://www.nist.gov/programs-projects/photonic-quantum-state-imaging-metrology.
