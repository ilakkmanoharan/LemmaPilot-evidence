# Computational Spacetime and Biological Agent Dynamics
Author: Ilakkuvaselvi Manoharan, Independent Researcher
ORCID: https://orcid.org/0009-0008-8073-5416
Research ID: CSBAD | Version: 1.0 | Date: 2026-12-27
Status: Public-authorized research program; 16 scoped Lean theorems, 8 open model-building hypotheses.

## Abstract
This program studies eight separable analogies between biological organization, information processing, causal geometry, barrier transmission, local conservation and inner speech. We supply 16 exact supporting statements checked using Lean 4.19.0 and 6,351 finite regression cases. These are elementary, explicitly scoped formal results and counterexamples, not proof of a simulated physical universe, an afterlife, black-hole garbage collection, quantum macroscopic traversal, antigravity, or an external origin of thoughts. Each standalone subpaper includes mathematical definitions, reductions, proofs, an open hypothesis, counterexamples, reproducibility and references.

## Foundational questions and physical boundaries
The owner's questions compare the biological heartbeat and breathing with distributed liveness and power supply, black-hole time dilation with server clocks, horizons with information boundaries, death with material transformation, tunneling with barrier traversal, gravity with mass-energy and emergent geometry, and inner speech with internal language processing. The engineering analogies are research prompts rather than established physical explanations. The original linked videos were not accessible and no claims are attributed to them.

The simplified aerobic respiration reaction is glucose plus six O2 yielding six CO2, six H2O, usable energy and heat. Heartbeats circulate blood, and physiological viability is not equivalent to a single observed heartbeat. Living organisms already consist of quantum matter; decomposition can return material to environmental cycles. Preservation of particles does not imply personal identity or consciousness survives.

For a stationary supported clock outside a nonrotating uncharged black hole, the time-rate factor is sqrt(1-r_s/r), with r_s=2GM/c² and r>r_s. Gravitational time dilation is not evidence of server lag. Black holes absorb causal trajectories crossing the horizon, not all unused matter. Hawking radiation and the information problem motivate separate physical inquiry. General relativity relates spacetime curvature to stress-energy, not just rest mass. Magnetic levitation, acoustic forces, thrust and free fall counteract or alter experienced weight without switching gravity off.

## Eight modular research papers

## CSBAD-01: Biological Agent Liveness
Observation ambiguity and decoder sufficiency. R01.1: If two states x,y have equal observations but different viability labels, no function classify:O→Bool agrees with live at all states. Proof: equality of observations implies equality of classifier outputs by congruence; exact classification then gives equal labels, contradiction. R01.2: If a decoder recovers each state from its observation, define classify(o)=live(decode(o)); the left-inverse identity proves correctness.

Open: H01-A: For an experimentally specified physiological state space, a multimodal observation map with explicit time windows could provide rigorously bounded classification error. State distribution, noise and clinical definitions must be specified. A separate empirical validation is required.

Regression: 16 cases. See modules/CSBAD-01/manuscript.md and Research_Paper.pdf.

## CSBAD-02: Identity Under Material Replacement
Organizational equivalence versus inventory. R02.1: If x~y and y~z, then x~z, by transitivity of equality of labels. R02.2: In S=Nat×Bool choose x=(1,false) and y=(1,true). Their first projections agree while their second projections differ. Thus equality of inventory projection alone does not entail equality of a separate organization projection.

Open: H02-A: Define experimentally defensible organizational observables and dynamics with continuity under replacement; establish when the chosen relation is a bisimulation. No inference about personal survival is licensed.

Regression: 27 cases. See modules/CSBAD-02/manuscript.md and Research_Paper.pdf.

## CSBAD-03: Distributed Clocks and Spacetime Geometry
Positive causal ticks and clock comparison. R03.1: If a(n)>0 at every n, then C_a(n+1)>C_a(n), by addition of a positive natural. R03.2: If a(n)≤b(n) for all n, then C_a(n)≤C_b(n) for all n. Induct on n: zero is equal; use the induction hypothesis and the pointwise inequality with monotonicity of addition.

Open: H03-A: Construct a locally determined causal event graph and a refinement sequence whose independent clock ratios, redshift and causal observables converge to those of a specified relativistic metric. Prove convergence without encoding the desired observables as inputs.

Regression: 216 cases. See modules/CSBAD-03/manuscript.md and Research_Paper.pdf.

## CSBAD-04: Black Hole Information Boundaries
Forward-closed directed regions. R04.1: Every path starting inside terminates inside. Proof by path induction: the empty path has the same endpoint; for an appended edge, apply the closure premise to the induction hypothesis. R04.2: If x is inside and y outside, a path from x to y contradicts R04.1. Hence no path exists.

Open: H04-A: Derive an appropriate forward-closed causal region from a convergent discretization of a known spacetime and show convergence of its boundary to the relevant continuum horizon; separately investigate information accessibility in quantum models.

Regression: 2688 cases. See modules/CSBAD-04/manuscript.md and Research_Paper.pdf.

## CSBAD-05: Information Preservation Under Disintegration
Exact recovery and collision obstruction. R05.1: Exact recovery entails injectivity of encode. If encode(x)=encode(y), apply decode to both sides and use the two left-inverse identities to get x=y. R05.2: For distinct x,y with equal encodings the existence of any exact universal decoder contradicts R05.1.

Open: H05-A: Specify a coarse-graining, noise model and distortion metric for an open physical system; bound the best attainable reconstruction error. Do not interpret an abstract decoder as restoration of consciousness.

Regression: 72 cases. See modules/CSBAD-05/manuscript.md and Research_Paper.pdf.

## CSBAD-06: Quantum Barrier Traversal
A discrete attenuation surrogate. R06.1: For b≥1, b^n≤b^(n+1), using b^(n+1)=b^n*b and multiplication monotonicity. R06.2: For d>0 and b≥2, d<d*b because d*b≥2d>d. The reciprocal proxy therefore cannot increase and strictly decreases for b≥2 (the checked Lean claims are the denominator inequalities only).

Open: H06-A: Compare the surrogate, exact barrier scattering and multi-channel models over a specified parameter regime, derive a quantitative approximation error and distinguish experimental predictions from the surrogate. No known technology enables intact humans or solids to phase through walls.

Regression: 63 cases. See modules/CSBAD-06/manuscript.md and Research_Paper.pdf.

## CSBAD-07: Emergent Gravitational Geometry
Local flux cancellation as a discrete consistency condition. R07.1: (a-f)+(b+f)=a+b by cancellation. R07.2: (a-f)+(b+f-g)+(c+g)=a+b+c by cancellation of both internal edge transfers. Lean checks exact integer identities, not curvature, stress-energy conservation in a manifold, or a gravitational force.

Open: H07-A: Construct a locally conservative graph scheme with controlled continuum metric limit, compatible stress-energy and geometric identities, plus consistency, stability and convergence estimates reproducing independently specified Einstein observables.

Regression: 3125 cases. See modules/CSBAD-07/manuscript.md and Research_Paper.pdf.

## CSBAD-08: Internal Language Generation
Gated outputs and non-identifiability. R08.1: For any x,y, output(false,x)=output(false,y)=none, by definition. R08.2: If output(true,x)=output(true,y), then some(x)=some(y); constructor injectivity gives x=y.

Open: H08-A: Connect latent speech representations to independently collected neural and behavioral measurements, test gated-output predictions against plausible competing models and characterize uncertainty.

Regression: 144 cases. See modules/CSBAD-08/manuscript.md and Research_Paper.pdf.

## Verification method and limitations
Run bash tests/verify.sh from the research root with Lean 4.19.0. The compiler verified all 8 files and printed the axioms of each theorem. The final audit found no sorryAx or custom axioms. The only reported axioms are standard propext and Quot.sound on some statements. An initial clock proof failed, was corrected and is preserved as a historical log. There is no Lean proof of the eight open physical hypotheses, independent expert review, or observed empirical validation. The finite regression counts concern defined abstract models.

## References
The individual modules contain references relevant to their backgrounds. Source material: NASA Black Holes (https://science.nasa.gov/universe/black-holes/), Einstein Online (https://www.einstein-online.info/en/explandict/gravitation/), DOE Electrons (https://www.energy.gov/science/doe-explainselectrons), OpenStax Biology, and the peer-reviewed inner-speech review at https://pmc.ncbi.nlm.nih.gov/articles/PMC4538954/.

## AI assistance, authorship and publication metadata
Conceptual research questions and program by Ilakkuvaselvi Manoharan. AI assistance in mathematical exploration, drafting, formalization, and test implementation; no claim of author-only independent review. Public distribution authorized for this program; individual venue review, eligibility, publication and DOI status must be recorded separately. License preference: CC BY 4.0 for eligible manuscripts. Recommended next decisive work: CSBAD-03, CSBAD-04 and CSBAD-07; derive a rigorous graph-to-continuum relativistic model with independent observable comparisons.
