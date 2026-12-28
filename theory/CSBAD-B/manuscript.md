---
title: "CSBAD-B: Causal Lattice Geometry, Information Cuts, and Conservative Continuum Transport"
author: "Ilakkuvaselvi Manoharan, Independent Researcher"
date: "2026-12-27 | Version 1.0 | ORCID 0009-0008-8073-5416"
geometry: margin=0.85in
fontsize: 11pt
---

# Abstract

The sequel to Computational Spacetime and Biological Agent Dynamics develops three linked units: exact null-lattice reachability and proper-time approximation (CSBAD-03B), forward-closed information boundaries and recovery obstruction (CSBAD-04B), and an arbitrary finite conservative edge ledger, a continuum advection estimate and a covariant source candidate (CSBAD-07B). 28 supporting statements were compiled and axiom-audited in Lean 4.19.0; 84,381 synthetic regression cases and benchmark runs passed. Analytic continuum and tensor identities are presented with proof but are not kernel-formalized. The computational interpretation of the physical universe and new gravity remain open conjectural research questions.

# 1. Program and proof dependency graph

The author's original conceptual motivation compares distributed clocks, computational information boundaries, and computation with gravitational effects. An engineering analogy does not identify a physical mechanism. We therefore first calibrate exact mathematics against known models.

- 03B: define the null-coordinate lattice; prove order properties, path soundness and completeness, cone equivalence, and signed clock accumulation. Analytically establish mesh rounding, quadrature, and ratio error.
- 04B: reuse the reachability theorem; prove closure, no escape, entry, boundary bracket, coarse collision and incomplete recovery. Construct a reversible full-state counterexample and analytically bound finite observed information.
- 07B: define finite signed edges and a pairing; prove constructive weak update, linearity, sequential composition, total and regional balance. Prove a real-valued continuum transport estimate and derive the covariant scalar stress-energy divergence identity.

The three standalone papers in `modules/CSBAD-03B`, `modules/CSBAD-04B` and `modules/CSBAD-07B` contain the detailed assumptions, proofs, counterexamples, citations, experimental methods and open conjectures. The parent summarizes them, not three additional independent discoveries.

# 2. Exact causal benchmark and clock bound

On $h\mathbb N^2$ with null coordinates $u=t-x,v=t+x$ ($c=1$), each directed edge increases one coordinate by $h$. For $p=(i,j),q=(i',j')$, a path exists if and only if $i\leq i'$ and $j\leq j'$. Soundness follows by path induction; completeness takes $i'-i$ and $j'-j$ unit increments. These inequalities are equivalent to $-D_t\leq D_x\leq D_t$ where $D_t=(i'-i)+(j'-j),D_x=(j'-j)-(i'-i)$. This is the exact causal cone of a prescribed flat chart at represented events.

Coordinatewise floor snapping preserves causal comparisons and preserves noncausal comparisons when a violated coordinate differs by at least $h$. Each snapped difference changes by less than $h$. For an independently specified positive $L$-Lipschitz worldline rate $f$, $T=Nh$, sampled to error at most $\epsilon_h$, $A_h=h\sum_i\tilde f_i$ approximates $A=\int_0^T f(s)ds$ with

$$|A_h-A|\leq LT h/2+T\epsilon_h.$$

Integrate $L(s-ih)$ on each cell and sum sample errors. For a second clock $B>0$ with $E_B\leq B/2$, simple common-denominator subtraction gives $|A_h/B_h-A/B|\leq2E_A/B+2|A|E_B/B^2$. A near-zero rate undermines uniform bounds. These results derive no gravity-dependent lapse from graph dynamics.

# 3. Horizon cut and information accessibility

For supplied cutoff $k$, the region $i\geq k$ is forward closed by causal order, so it has no outgoing graph reachability to $i<k$. From $i\leq k$, reach $(k,j)$ at fixed $j$. For a real threshold $\theta$ and mesh $h>0$, $k=\lfloor\theta/h\rfloor$ gives $0\leq\theta-kh<h$, a planar null-cut approximation in chart coordinates, not an actual global black-hole horizon theorem.

If $E:S\to A$ has $E(x)=E(y)$ with $x\neq y$, subsequent deterministic $P$ preserves equality and exact decoding after $P\circ E$ is impossible by applying the decoder to the equal images. A reversible Boolean swap with constant observation demonstrates that access loss need not be physical deletion. Causality, Shannon coarse-graining and quantum unitarity are distinct issues.

# 4. Exact conservation and continuum benchmark

For finite signed ledger $Q$ and directed edges $(s,t,F)$, add $-F$ at each source and $+F$ at each target. The exact weak identity is

$$\langle Q',\phi\rangle-\langle Q,\phi\rangle=
\sum_{(s,t,F)} F(\phi(t)-\phi(s)).$$

It holds by expansion and list induction. Constant test weights yield total conservation; region indicators yield signed boundary flux. Tests and transfers compose linearly. No assumption of positivity or physical energy is implicit.

For $c>0$ and $0<\lambda\leq1$, the periodic upwind recurrence $u_j^{n+1}=(1-\lambda)u_j^n+\lambda u_{j-1}^n$ preserves cyclic total and positivity and is stable in sup norm. For $g\in C^2$, $h=1/M$, $t=n\lambda h/c$, iterate the recurrence to obtain the binomial expectation $u_j^n=\mathbb E g(jh-hK)$, $K\sim\mathrm{Binomial}(n,\lambda)$. Taylor expansion cancels the centered first moment; the second moment yields

$$\max_j|u_j^n-g(jh-ct)|\leq\tfrac12\|g''\|_\infty cth(1-\lambda).$$

This is a rigorous scalar transport continuum benchmark, not an Einstein-equation discretization.

# 5. Candidate source and precise remaining conjecture

For a smooth real scalar on a Lorentzian manifold, the action with kinetic term and potential $V$ yields the standard tensor

$$T_{\mu\nu}=\nabla_\mu\varphi\nabla_\nu\varphi-
g_{\mu\nu}(\tfrac12\nabla^\alpha\varphi\nabla_\alpha\varphi+V(\varphi)).$$

Metric compatibility and commuting scalar Hessian derivatives give $\nabla^\mu T_{\mu\nu}=(\Box_g\varphi-V')\nabla_\nu\varphi$, zero on the scalar equation of motion. Bianchi compatibility is necessary but not sufficient for coupled Einstein solutions. The original physical conjecture has not been proved: define a measurable computational field and a justified covariant action, derive a controlled graph-to-continuum Einstein-matter limit, and demonstrate observable differences from conventional matter with calibrated uncertainty. Without these steps, the scalar field is only a standard mathematical candidate.

# 6. Verification, results and next steps

Lean counts: 03B nine, 04B eight, 07B eleven. Actual compiler version 4.19.0 (commit 6caaee842e94). Ordinary Lean axioms reported on some statements: propext, Classical.choice, Quot.sound. No sorryAx or custom axiom in checked final statements. The final checks, prior failed attempts, exact sources, and regression script are preserved. The 84,381 cases/runs consist of 4,217 clock/causal cases, 9,284 information-boundary cases, and 70,880 ledger/transport cases. Synthetic experiments are not empirical validation. Upwind max error decreases from 0.219454 (20 cells) to 0.015303 (320); all five runs meet the analytical bound and preserve mass to machine precision. Real-valued and geometric results need a future mathlib formalization; hosted CI and independent peer review are not assumed.

Reproduce with Lean 4.19.0 and Python 3: `bash tests/verify.sh`. Original CSBAD v1.0 is preserved at <https://doi.org/10.5281/zenodo.25704476>. New packet: version 1.0, independent of the prior DOI.

# References and disclosure

MIT OpenCourseWare, *8.033 Introduction to Relativity and Spacetime Physics* (2024): <https://ocw.mit.edu/courses/8-033-introduction-to-relativity-and-spacetime-physics-fall-2024/>.

R. J. LeVeque, *Finite Volume Methods for Hyperbolic Problems* (2002), Ch. 4: <https://doi.org/10.1017/CBO9780511791253.005>.

Y. Choquet-Bruhat, *Introduction to General Relativity, Black Holes, and Cosmology*: <https://academic.oup.com/book/56195/chapter/443486967>.

Author-origin questions, program and publication direction: Ilakkuvaselvi Manoharan. Extensive ChatGPT assistance in research development, mathematics, literature discovery, Lean code, tests and drafting. The exact extent of independent human validation is not established. No external peer review. These known mathematical methods and elementary consequences are not claimed as novel discoveries. Draft preprint, CC BY 4.0 preference subject to destination policy. 
