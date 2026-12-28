---
title: "CSBAD-07C: Operational Workload, Covariant Stress-Energy and Gravitational Identifiability"
author: "Ilakkuvaselvi Manoharan, Independent Researcher"
date: "2026-12-27 | Version 1.0 | CSBAD-07C | ORCID 0009-0008-8073-5416"
---

# Abstract

A dimensionful computational workload is defined by counted operations per proper spacetime volume and calibrated energy per operation. A shift-symmetric scalar-field action supplies a mathematically consistent candidate stress-energy, with local conservation conditional on its field equation. We derive its equation of state and characteristic speed, a sector-exchange accounting identity, and a conditional no-distinction result when total stress-energy and initial/boundary data agree. A controlled differential source test is proposed. Fifteen supporting algebraic statements pass Lean 4.19.0 and 13,551 deterministic synthetic checks pass. No new gravitational interaction or independently validated workload-to-field calibration is established.

# 1. Questions and operational definitions

Q07C.1: Can a scalar measure of computational activity be defined without referring to a coordinate clock? Q07C.2: Can a covariant action for a candidate field yield separate local conservation? Q07C.3: Can the workload contribute independently of ordinary thermal, electrical, mechanical and rest-energy stresses? Q07C.4: What observation would exclude the conventional explanation?

Fix a physically specified operation class (for example a switching event measured with a hardware counter, after calibration), and a smooth timelike material four-velocity field. For a small comoving cell of proper three-volume V over proper duration dt, count N events; assign mean measured energy cost e per event (joules), with a specified apparatus, temperature and operation class. Define $W=e N/(V dt)$ in W/m^3. More invariantly use the locally averaged positive event measure on proper spacetime volume, multiplied by e; with physical time units this is power density. Different gate definitions, coarse-graining and calibration may produce different W; it is not a universal invariant operation count. A reversible logical operation need not dissipate the ideal Landauer erasure bound, and actual energy cost is measured not presumed. Bedrock invariance is supplied by a material rest frame/proper volume, not a preferred cosmic server clock.

W is a rate, not stored energy density. Introduce calibration time $t_0>0$ and conjecture $X=t_0 W$ in the timelike regime. The field X and W are independently defined: their equality is an empirical constitutive hypothesis H07C.1, not a consequence of general covariance. The coefficient beta has inverse-energy-density units. In formulas use c=1, metric signature (-,+,+,+), and field units chosen so X is energy density. No double counting: a candidate scalar sector either represents part of measured material stress or genuinely adds a sector with an independently tested exchange law.

# 2. Covariant action and on-shell conservation

On a smooth four-dimensional Lorentzian manifold with Levi-Civita connection, let phi be smooth, $X=-g^{ab}\partial_a\phi\partial_b\phi/2$, and $P(X)=X+\beta X^2$ for constant beta at least zero. The shift-symmetric matter action is

$$S_c=\int P(X)\sqrt{-g}\,d^4x.$$

Assume variations compactly supported, and sufficiently differentiable fields. Varying inverse metric uses $\delta X=-\partial_a\phi\partial_b\phi\,\delta g^{ab}/2$ and $\delta\sqrt{-g}=-\sqrt{-g}g_{ab}\delta g^{ab}/2$. Hence

$$T_{ab}=P_X\partial_a\phi\partial_b\phi+P g_{ab}.$$

Varying phi and integrating by parts gives the Euler-Lagrange equation $E=\nabla_a(P_X\nabla^a\phi)=0$. Taking the divergence of the displayed T gives an E times gradient term, a Hessian term and $P_X\partial_b X$. Since $\partial_b X=-\nabla^a\phi\nabla_b\nabla_a\phi$ and scalar Hessians commute, the last two terms cancel:

$$\nabla^a T_{ab}=E\,\partial_b\phi.$$

Thus the proposed tensor is separately conserved on shell. If a driven or dissipative material supplies $E=J$, its divergence is $J\partial_b\phi$. Consistency of Einstein equations requires the other sectors to carry the opposite divergence, so the total tensor is conserved. An arbitrary W imposed externally does not automatically obey this equation. This is an analytical identity for standard k-essence, not a Lean proof of differential geometry and not a new law of gravity. The Lean cancellation lemmas explicitly abstract the equal terms rather than assume that the Hessian identity was checked.

# 3. Timelike-fluid reduction and stability checks

Assume X positive. Normalize the timelike gradient to a unit velocity. The perfect-fluid representation has $p=P$, $\rho=2X P_X-P$, or

$$p=X+\beta X^2,\qquad \rho=X+3\beta X^2.$$

Algebra gives rho+p = 2X+4 beta X squared, trace -rho+3p=2X, and 0 <= p <= rho for X and beta nonnegative. Thus the dominant energy inequality holds in this perfect-fluid regime. The principal differential operator linearized about a smooth background is $P_X g^{ab}-P_{XX}\nabla^a\phi\nabla^b\phi$. In its rest frame the time coefficient has magnitude $P_X+2X P_{XX}$ and the spatial coefficient is $P_X$. Therefore the scalar mode speed is

$$c_s^2=\frac{1+2\beta X}{1+6\beta X}.$$

For y=beta X nonnegative, positive denominator, numerator no greater than denominator; three times numerator exceeds denominator by 2. Consequently one-third < $c_s^2$ <= 1 for finite y, strict upper inequality if y>0. These are local principal-symbol checks, not global nonlinear stability or a coupled existence proof. If beta=0, the ordinary canonical scalar is recovered. Exact rational synthetic tests verified the formula. Lean verifies cross-multiplied integer coefficient inequalities for scaled model values, not the PDE.

# 4. Workload exchange and a no-distinction reduction

In a finite proper-cell ledger, signed energy exchange q changes computational and material reservoirs from (a,b) to (a+q,b-q); the sum is unchanged, and successive exchanges add. The decomposition is nonunique when q is nonzero. This is an exact algebraic reduction with Lean verification. The corresponding smooth source exchange is $\nabla^a T^{c}_{ab}=Q_b$, $\nabla^a T^{m}_{ab}=-Q_b$. It is not inferred from the finite ledger; it follows from the stipulated covariant coupled equations.

Use the Einstein field equation with the total stress-energy and the same gravitational constants. If two descriptions give the same total stress field and identical compatible initial and boundary data in a regime where the classical Einstein-matter evolution is unique up to coordinate gauge, their predicted geometric observables agree. This is a conditional application of uniqueness, not a proof of well-posedness for this new model. No experiment can distinguish a mere relabeling of already measured source terms. Conversely, different stress-energy may create additional ordinary GR effects; changing the matter Lagrangian is not necessarily changing gravity.

In the weak-field stationary asymptotically flat approximation under linearized Einstein equations, the gravitational potential satisfies a Poisson equation sourced by energy density plus the spatial stress trace, divided by c squared. The difference of two compact, stationary configurations thus involves the difference of the **total** source, including confinement, heat flow and mechanical stresses. For a spherically symmetric weak-field exterior define delta M as the independently calibrated change of the total gravitational mass. Then

$$|\delta a|=G|\delta M|/r^2.$$

This is a conditional observable, not a prediction of independent computational mass. For example, a net 100 J added to an otherwise identical isolated stationary system corresponds to 1.11265e-15 kg of mass-energy and 7.42616e-24 m/s^2 at 0.1 m (G=6.67430e-11 SI); this is an illustrative mass-energy calculation, not a measured signal or a sensitivity claim. Since the scalar fluid pressure need not be negligible, integrating its energy density alone is not a valid field prediction without its support and other stresses.

# 5. Falsifiable protocol and identifiability

Define H0: after modeling conventional total stress-energy, the gravity residual is zero within calibrated uncertainty. H1: an independently specified coupling produces residual $\delta a=\kappa z$ where z is a predeclared, independently measured workload contrast after control of thermal and structural variables. If z nonzero and a calibrated bound on absolute residual is eta, the deterministic null region implies $|\kappa|\leq\eta/|z|$ under this response model. For multiple measurements use randomized workload schedules with fixed mass distribution, electrical and thermal controls, blinding, sham switching, and a preregistered regression of residual on z and measured covariates. Noncollinearity after adjusting for conventional sources is essential; otherwise kappa is not identifiable. Use independently calibrated sensor noise and report confidence intervals; no data or precision estimate is claimed here. A statistically robust nonzero residual would motivate checking ordinary systematics, not by itself establish a simulation or a new gravitational interaction.

H07C.1 (open): a universal operationally stable calibration between X and independently measured W exists and satisfies the Euler-Lagrange law. H07C.2 (open): a consistent coupled, dimensionful Einstein-material-scalar evolution has well-posedness, control of exchanges and neither double counting nor unmodeled heat. H07C.3 (open): a nonzero residual survives matched-total-source control and predicts reproducible departures from conventional matter and GR. A meaningful negative result can constrain a defined coupling, rather than prove an ontology.

# 6. Reproducibility and references

The 15 named Lean statements in `lean/CSBAD07C.lean` verify exact algebra, conservation accounting, nonidentifiability under relabeling, and a residual bound. The integer-scaled domain is a submodel, not a substitute for real differential geometry. 2,145 rational fluid checks and 2,145 rational sound checks plus 9,261 signed finite exchange checks passed. The analytic tensor variation, principal symbol and classical field-response statements are not formally verified. The tests use no physical apparatus or measured data.

1. J. Garriga and V. F. Mukhanov, Perturbations in k-inflation, Physics Letters B 458, 219-225 (1999), https://arxiv.org/abs/hep-th/9904176.
2. A. Berut et al., Experimental verification of Landauer's principle linking information and thermodynamics, Nature 483, 187-189 (2012), https://doi.org/10.1038/nature10872.
3. R. M. Wald, General Relativity, University of Chicago Press (1984), classical Einstein equations and stress-energy conservation.


# Provenance, license and reproducibility

Research program: CSBAD (Computational Spacetime and Biological Agent Dynamics). Ilakkuvaselvi Manoharan originated the conceptual questions and directed the research. ChatGPT GPT-6.2 performed substantial mathematical/model development, literature search, Lean implementation, synthetic testing and drafting of this sequel. No independent human derivations, laboratory results, expert review or originality of the standard background identities is asserted. Sole named author: Ilakkuvaselvi Manoharan, independent researcher, ORCID 0009-0008-8073-5416. Manuscript CC BY 4.0; no DOI assigned to this sequel at release. The preceding CSBAD-B is a distinct preprint at https://sci-layer.vercel.app/articles/csbad-b-causal-lattice-information-cuts-conservative-transport. Run `LEAN=/path/to/lean bash tests/verify.sh` from the packet root with Lean 4.19.0, Python 3 and standard libraries. See `evidence/FINAL_CHECKS.log`, `LEAN_AUDIT.md`, `REDUCTIONS.md`, and `SHA256SUMS`. The final audit and synthetic tests are not peer review or physical evidence. This is a research-stage benchmark, not a proof of simulation ontology.
