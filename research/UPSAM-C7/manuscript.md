# UPSAM-C7 — Consistency of a record-indexed dephasing law
Research note • 2026-12-29 • Ilakkuvaselvi Manoharan's UPSAM research program; AI-assisted derivation. Working manuscript, not a claim of priority or experimental validation.

## Abstract and question
Can an interaction-dependent rule preserve quantum normalization, complete positivity, composition and remote marginal invariance while making an independently testable prediction? We construct a finite-dimensional dephasing family indexed by a dimensionless, locally prescribed exposure g ≥ 0. The family is a standard quantum channel; only the proposed physical exposure law is a hypothesis. A fit alone cannot distinguish new physics from ordinary noise.

## Definitions and C7-R1 (normalization and instruments)
Let a path qubit A have computational basis |0>, |1>, Z=diag(1,-1). For t in [0,1] define D_t(rho) = ((1+t)/2) rho + ((1-t)/2) Z rho Z. For any finite-dimensional ancilla B, the extension is D_t ⊗ id_B. Its Kraus operators are sqrt((1+t)/2) I and sqrt((1-t)/2) Z. Both weights are nonnegative and sum to 1. For any positive X on A⊗B and any vector v, each conjugation has nonnegative quadratic form; their weighted sum is positive, proving complete positivity. Sum K_j* K_j = I proves trace preservation by cyclicity. This is an analytical proof over genuine complex matrices, not yet a kernel-verified proof of the operator theorem.
For a projective measurement {P_j} with orthogonal projectors summing to I, I_j(rho)=P_j rho P_j is CP and trace-nonincreasing on positive rho since 0≤P_j≤I. Sum I_j is CPTP; p_j=Tr I_j(rho) and conditional normalized states exist for p_j>0. This is a first C4.1 reduction, not the full quantum instrument formalization. General Kraus instruments satisfy sum_{j,k} K_jk* K_jk=I; the same proof applies.

## C7-R2 (composition and remote marginal)
In block matrix form indexed by A, D_t maps [[X,Y],[W,V]] to [[X,tY],[tW,V]]. Thus D_s D_t=D_st, D_1=id, D_0 erases path coherence. Tr_A (D_t⊗id)(rho)=X+V=Tr_A rho, including entangled inputs. For any measurement on B its unconditioned Born probabilities are unchanged, even if a local experimenter chooses a different t. Conditioning on a local outcome is not covered by this no-signalling assertion; communicating that outcome requires a classical channel. This establishes operational bipartite no-signalling, not Lorentz covariance of an arbitrary space-time model.

## C7-R3 (candidate physical law and prediction)
Hypothesis C7-R3.H1 (open, empirical): a predefined local record-exposure setting g controls an additional dephasing factor t(g)=exp(-γg), γ≥0. Then t(g+h)=t(g)t(h); γ=0 is its null. A phase shifter diag(1,exp(iφ)) followed by an X basis measurement on D_t(|+><+|) has probabilities p_±(φ,g)=(1±exp(-γg) cosφ)/2. The visibility V(g)=exp(-γg) in the ideal apparatus. If baseline visibility V_base(g)>0 is independently calibrated, the predicted extra ratio V_obs(g)/V_base(g)=exp(-γg). Log ratio differences across randomized settings g1,g2 estimate -γ(g2-g1). Without independent calibration independent of the outcome sample, unknown standard dephasing can absorb γ exactly. Thus this is a candidate operational test, not a proven modification of the Born rule or evidence of new physics. Model g must be physically defined and calibrated; it cannot be arbitrary after data inspection.

## C7-R4 (calibration and statistical control; open)
Define the null interval B_cal(g) from independent, blinded calibration of source coherence, phase jitter, path marker overlap, ordinary dephasing, detector response, loss and background. Use randomized g and four phases 0, π/2, π, 3π/2; retain all heralds (plus, minus, none, double). Pre-register the visibility estimator, handling of missing events, simultaneous uncertainty intervals, adjustment for nuisance parameters and rejection threshold. The signed all-herald score is in [-1,1], giving an auditable bounded-variable confidence procedure. Reject the calibrated null only if uncertainty intervals separate, and repeat on independent apparatus. No actual photon observations, calibrated bound, sample collection or empirical result exists in this note. The earlier 203,008 figure is a planned precision estimate, not collected data. Even a rejection requires exclusion of ordinary apparatus mechanisms.

## Modular claims and evidence
- R1.H1: normalized nonnegative weights, CP/TP — analytical channel proof; Lean integer weight identity candidate.
- R1.H2: projective instrument normalization — analytical complex proof, general Lean formalization open.
- R2.H1: semigroup composition — analytical block proof; exact rational synthetic checks.
- R2.H2: remote marginal invariance — analytical block proof; exact rational complex checks; Lean fixed-point marginal candidate.
- R3.H1: exposure law — open empirical physical conjecture.
- R3.H2: conditional phase prediction — analytical under stated model, not experimental.
- R4.H1: real independent apparatus calibration — blocked on actual data.
- R4.H2: discrimination from ordinary dephasing — open; identifiability limitation explicitly established.
See papers/ for individual companion statements, experiments/ for exact reproducibility and lean/ for candidates. No component is called Lean-verified until actual kernel logs and axiom audit are recorded.

## References and relation to prior work
IBM Quantum Learning, Channel representations, https://quantum.cloud.ibm.com/learning/en/courses/general-formulation-of-quantum-information/quantum-channels/representations-of-channels — conventional Kraus representation and completeness.
B. G. Englert, Fringe Visibility and Which-Way Information: An Inequality, Phys. Rev. Lett. 77, 2154–2157 (1996), https://doi.org/10.1103/PhysRevLett.77.2154 — complementarity background.
UPSAM-C4 finite certificates and experimental protocol: https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/pull/1 .
