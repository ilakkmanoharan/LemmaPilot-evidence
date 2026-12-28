---
title: "CSBAD-07B: Conservative Edge Ledgers, a Continuum Transport Bound, and a Covariant Source Candidate"
author: "Ilakkuvaselvi Manoharan, Independent Researcher"
date: "2026-12-27 | Version 1.0 | ORCID 0009-0008-8073-5416"
geometry: margin=0.85in
fontsize: 11pt
---

# Abstract

We prove exact weak conservation and regional balance for arbitrary finite signed edge ledgers, give a constructive ledger realization, and derive a quantitative continuum transport benchmark. A smooth covariant scalar-field stress tensor supplies a mathematically consistent candidate source only under explicit dynamical assumptions. Eleven Lean-checked finite algebraic statements support the discrete part; the real analysis and tensor divergence identities are analytical, not Lean formalizations. The physical connection between computational workload and stress-energy remains open.

# 1. Questions and definitions

Q1: Can arbitrary graph-local transfers be exactly conservative? Q2: Can the discrete law converge quantitatively to a continuum PDE in a controlled regime? Q3: What covariant dynamics can supply a divergence-free stress tensor? Q4 (open): Is there an operationally measurable computational quantity yielding new physical gravitational predictions?

Let $V$ be any vertex type, $Q$ a finite signed atomic ledger $[(v,q)]$ with $q\in\mathbb Z$, and $E$ a finite ordered list of directed edges $(s,t,F)$ with signed integer flux. For test weights $\phi:V\to\mathbb Z$, define the pairing $\langle Q,\phi\rangle=\sum_{(v,q)\in Q}q\phi(v)$. Repeated vertices are allowed. Applying an edge creates signed contributions $-F$ at $s$ and $+F$ at $t$. These represent transferred charge in chosen units, not automatically positive energy.

# 2. Finite graph reductions and proofs

**R07B.01 (constructive discrete weak update).** For a list of transfers, let $Q'$ add all signed endpoint contributions. Define

$$W_E(\phi)=\sum_{(s,t,F)\in E} F(\phi(t)-\phi(s)).$$

Expansion of each endpoint pairing yields $\langle Q',\phi\rangle-\langle Q,\phi\rangle=W_E(\phi)$; induction on the finite list proves the identity without requiring any restriction on vertex type, self-loops or repeated edges. Lean: `ledger_update`, `ledger_is_weak_update`.

**R07B.02 (linearity and sequential composition).** Distributivity gives $W_E(\phi+\psi)=W_E(\phi)+W_E(\psi)$, and concatenation adds work: $W_{E\mathbin{++}F}=W_E+W_F$. Thus two successive weak updates form one concatenated weak update by adding the two pairing differences. Lean: `work_add`, `work_append`, `compose_update`.

**R07B.03 (global conservation).** A constant weight has zero difference on every edge; hence $W_E(c)=0$ and the total signed charge (weight 1) is unchanged. Lean: `work_const`, `total_conserved`, `ledger_total_conserved`.

**R07B.04 (regional balance / discrete Gauss identity).** For a Boolean membership map of a region $A$, use the 0-1 indicator $\phi=1_A$. Edges with both endpoints in the same region contribute zero; an entering edge contributes $F$ and a leaving edge $-F$. Thus the pairing change equals signed boundary flux, exactly, for an arbitrary region and edge list. Lean: `discrete_gauss`, `region_balance`. A reversed edge with the same signed flux cancels its partner: `reverse_pair_cancels`.

**Counterexample:** Global conservation alone does not imply nonnegative local charge: a transfer of two units out of a vertex holding one unit produces $-1$ there. Nor does it imply a physical stress tensor, locality in spacetime, or gravitational dynamics.

# 3. Quantitative continuum model (analytical)

**R07B.05 (conservative upwind scheme).** On a periodic unit interval take mesh $h=1/M$, time step $\Delta t=\lambda h/c$ with $c>0$ and $0\leq\lambda\leq1$. For differentiable periodic initial data $g$, define samples $u_j^0=g(jh)$ and

$$u_j^{n+1}=u_j^n-\lambda(u_j^n-u_{j-1}^n).$$

The cyclic sum is conserved by telescoping; all updates are convex combinations, so positivity from nonnegative data and $\ell^\infty$ stability follow. This is the standard upwind discretization of $\partial_tu+c\partial_xu=0$. Its flux form shows the discrete ledger abstraction; real-valued dynamics are not represented as integer values in the theorem.

**R07B.06 (explicit convergence estimate).** Assume $g\in C^2(\mathbb R/\mathbb Z)$. Let $K\sim\mathrm{Binomial}(n,\lambda)$. Iterating the recurrence (or induction using an independent Bernoulli increment) gives $u_j^n=\mathbb E[g(jh-hK)]$. The exact solution at $t=n\Delta t$ is $g(jh-hn\lambda)$. Taylor expand around $jh-hn\lambda$ on the periodic lift; the linear term has zero expectation. The remainder is bounded by

$$\max_j |u_j^n-g(jh-hn\lambda)|\leq
\tfrac12\|g''\|_\infty\,h^2 n\lambda(1-\lambda)
=\tfrac12\|g''\|_\infty\,cth(1-\lambda).$$

For $\lambda=0$ use the zero-time-step stationary scheme; for positive $\lambda$ the displayed equality holds. The right side is $O(h)$ for fixed physical time. At $\lambda=1$ the shift is exact at grid points. Uniform convergence of the piecewise constant spatial reconstruction follows as well by adding the interpolation bound $\|g'\|_\infty h$ away from the choice of endpoint; periodicity eliminates endpoints. This rigorous analytical benchmark is not a general nonlinear conservation law convergence theorem or proof of an emergent spacetime limit.

# 4. Covariant source candidate (analytical)

**R07B.07 (scalar-field conservation).** On a smooth Lorentzian manifold with metric signature $(-,+,+,+)$ and Levi-Civita connection, let $\varphi$ be a smooth real scalar, with potential $V(\varphi)$ and action

$$S_\varphi=-\int (\tfrac12 g^{\alpha\beta}\nabla_\alpha\varphi\nabla_\beta\varphi+V(\varphi))\sqrt{|g|}\,d^4x.$$

With compactly supported variations, integration by parts gives Euler-Lagrange equation $\Box_g\varphi-V'(\varphi)=0$. Metric variation defines

$$T_{\mu\nu}=\nabla_\mu\varphi\nabla_\nu\varphi-
g_{\mu\nu}(\tfrac12\nabla^\alpha\varphi\nabla_\alpha\varphi+V(\varphi)).$$

Using the product rule, metric compatibility and equality of second derivatives of a scalar, the mixed terms cancel:

$$\nabla^\mu T_{\mu\nu}=(\Box_g\varphi-V'(\varphi))\nabla_\nu\varphi.$$

Consequently the stress tensor is conserved on solutions of the Euler-Lagrange equation. This standard identity is a concrete, conditional candidate if a computational observable can be independently derived as a physical scalar field with the stated action; no such identification has been established. An arbitrary count of operations cannot be substituted for $\varphi$ without a physical unit, dynamics and measurement map.

**R07B.08 (necessary Einstein consistency).** The contracted Bianchi identity $\nabla^\mu G_{\mu\nu}=0$ and metric compatibility make $\nabla^\mu T_{\mu\nu}=0$ necessary for a source of Einstein's equation with constant cosmological constant and coupling. Conservation alone is insufficient for existence, causal stability, or observational identification: even $T_{\mu\nu}=\rho g_{\mu\nu}$ for constant $\rho$ is divergence-free independent of workload. Coupled existence and observable predictions require additional equations and admissible data. No Lean verification of tensor calculus is claimed here.

# 5. Reproducibility and results

Eleven Lean statements checked, including arbitrary list ledger realization and boundary flux identity. 54,675 weighted-ledger cases and 16,200 region-balance cases passed, using three vertices, two signed transfers and all specified test weights/indicator sets. For the periodic test $g(x)=1+\sin(2\pi x)$, $c=1$, $\lambda=1/2$, $T=1/2$, five resolution runs produced max errors:

| Grid cells | Max error | Analytical bound |
|---:|---:|---:|
| 20 | 0.219454 | 0.246740 |
| 40 | 0.116176 | 0.123370 |
| 80 | 0.059836 | 0.061685 |
| 160 | 0.030374 | 0.030843 |
| 320 | 0.015303 | 0.015421 |

Mass deviation was at most $1.12\times10^{-16}$ in floating arithmetic. The experiment uses synthetic initial data, not laboratory or astrophysical observations. All 70,880 module cases/runs passed. Reproduce: `bash tests/verify.sh` from packet root, Lean 4.19.0 and Python 3. See `evidence/FINAL_CHECKS.log`.

# 6. Open hypotheses and decisive next actions

H07B.1: Identify a dimensionful, measurable computational observable independent of conventional stress-energy, specify a covariant action and justify its physical coupling without double-counting existing energy. H07B.2: Give convergence and stability estimates for a tensor-valued, causal graph-to-continuum scheme compatible with geometric identities; an upwind scalar benchmark is only a first dependency. H07B.3: Prove coupled well-posedness and predict an observable that separates the proposed model from standard GR with conventional matter, under calibrated uncertainties. A conserved current or tensor alone is not evidence of new gravity. Empirical agreement with an already assumed metric cannot validate an extra computational source. Design a blinded test only after a specific alternative is defined.

# References and disclosure

R. J. LeVeque, *Finite Volume Methods for Hyperbolic Problems* (Cambridge University Press, 2002), Chapter 4, DOI <https://doi.org/10.1017/CBO9780511791253.005>.

Y. Choquet-Bruhat, *Introduction to General Relativity, Black Holes, and Cosmology*, Oxford University Press, section on Einstein equations and contracted Bianchi identities: <https://academic.oup.com/book/56195/chapter/443486967>.

Prior CSBAD v1.0, DOI <https://doi.org/10.5281/zenodo.25704476>.

Conceptual questions and project design by Ilakkuvaselvi Manoharan; ChatGPT assisted substantially in mathematical exploration, references, drafting, Lean formalization and synthetic tests. No independent author-only derivation, validation or external peer review is asserted. Draft preprint; CC BY 4.0 preference if eligible. Standard numerical methods and scalar-field identities are not claimed as novel discoveries.
