---
title: "CSBAD-03B: Exact Null-Lattice Causality and Quantitative Clock Approximation"
author: "Ilakkuvaselvi Manoharan, Independent Researcher"
date: "2026-12-27 | Version 1.0 | ORCID 0009-0008-8073-5416"
geometry: margin=0.85in
fontsize: 11pt
---

# Abstract

We recover the causal partial order of a prescribed 1+1-dimensional flat spacetime on a nonnegative null-coordinate lattice, establish a mesh-scale classification margin and derive a quantitative proper-time quadrature bound for independently specified positive clock rates. Nine elementary supporting statements are checked in Lean 4.19.0; the real-valued error estimates are analytical proofs, not Lean formalizations. The construction is a benchmark, not evidence that spacetime is a computer, or that gravitational time dilation is server latency.

# 1. Questions, definitions and assumptions

Q1: When does graph accessibility exactly reproduce a light cone? Q2: How robust is order under refinement and rounding? Q3: What accuracy is needed for independently measured clock ratios? Q4 (open): Can a local graph rule generate relativistic geometry without taking its target metric as input?

Let $u=t-x, v=t+x$ with units $c=1$, so the Minkowski interval is $ds^2=-du\,dv$. On the lattice $h\mathbb N^2$, store integer pairs $p=(i,j)$. Define $p\preceq q$ by $i\leq i',j\leq j'$. A directed edge increments exactly one coordinate by one. Reachability includes the empty path. Absolute time and position are $t=h(i+j)/2$, $x=h(j-i)/2$. These are coordinates in a chosen flat chart, not variables inferred from empirical data.

# 2. Tiny reductions and proofs

**R03B.01 (causal transitivity and antisymmetry).** Componentwise order is transitive and antisymmetric by the corresponding natural number order laws. Lean: `causal_trans`, `causal_antisymm`.

**R03B.02 (reach soundness).** Each directed edge increases one coordinate and preserves the other. Induction on the path proves endpoint coordinate inequalities. Lean: `reach_sound`.

**R03B.03 (constructive completeness).** For any $a,b\in\mathbb N$, first take $a$ horizontal then $b$ vertical steps. Induction gives reachability of $(i+a,j+b)$. If $p\preceq q$, choose $a=i'-i,b=j'-j$. Thus graph reachability is equivalent to causal order, including equality. Lean: `reach_offset`, `reach_complete`, `reach_iff`.

**R03B.04 (exact cone).** Write $D_t=\Delta i+\Delta j$, $D_x=\Delta j-\Delta i$. Then $-D_t\leq D_x\leq D_t$ is equivalent to $\Delta i,\Delta j\geq0$. Hence the graph order is precisely the future Minkowski cone at represented lattice events. Lean: `cone_iff` checks this signed integer identity. The physical coordinates include the factor $h/2$.

**R03B.05 (rounding robustness; analytical).** For real $u,v\geq0$, let $r_h(u)=h\lfloor u/h\rfloor$. Monotonicity preserves every weak coordinate comparison; each rounded difference differs from the real difference by less than $h$ because each individual rounding error lies in $[0,h)$. If at least one future-coordinate difference is $\leq-h$, then its rounded difference is strictly negative. Thus classification is exact for all causal pairs and all noncausal pairs with a violated coordinate separated by at least one mesh step. Noncausal pairs with a violation smaller than $h$ can collapse onto an apparent causal pair, e.g. two points with equal $v$ and $u_q<u_p$ in one cell. The estimate is a chart-specific stability theorem.

**R03B.06 (accumulated signed clock error).** For integer sample sequences $a,b$ and budgets $e$ satisfying $-e_k\leq a_k-b_k\leq e_k$, summing the bounds yields $-\sum e_k\leq\sum(a_k-b_k)\leq\sum e_k$ by induction. Block sums concatenate exactly. Lean: `cumulative_error`, `clock_concat`. No physical lapse is assumed from those integer values.

**R03B.07 (proper-time quadrature; analytical).** Let $f:[0,T]\to(0,\infty)$ be a Lipschitz clock rate of constant $L$, e.g. a stationary clock rate from an independently supplied metric along a timelike worldline. Set $h=T/N$; local samples satisfy $|\tilde f_i-f(ih)|\leq\epsilon_h$. Define $A_h=h\sum_{i=0}^{N-1}\tilde f_i$ and $A=\int_0^T f(s)ds$. Integrating $|f(s)-f(ih)|\leq L(s-ih)$ on each subinterval gives

$$|A_h-A|\leq LT h/2+T\epsilon_h.$$

Thus convergence holds as $h,\epsilon_h\to0$; rate $O(h)$ if $\epsilon_h=O(h)$. This proves a clock approximation given its rate, not an emergence law deriving the rate.

**R03B.08 (clock-ratio perturbation; analytical).** For another clock $B>0$ with estimate $B_h$ and absolute errors $E_A,E_B$, assume $E_B\leq B/2$. Then $B_h\geq B/2$, and

$$\left|A_h/B_h-A/B\right|\leq 2E_A/B+2|A|E_B/B^2.$$

Proof: write numerator $B(A_h-A)-A(B_h-B)$ over $BB_h$, apply triangle inequality and the lower bound. Clock-ratio predictions are robust only with a positive lower bound on the denominator. Near a horizon this bound may deteriorate, so no uniform horizon redshift claim follows.

# 3. Reproducibility and findings

`lean/CSBAD03B.lean` contains nine checked statements. The exact finite experiment enumerates 1,296 pairs in a 6 by 6 lattice and independently computes reachability by breadth-first search; all agree with both componentwise order and the cone. It also checks 2,916 integer tick-prefix inequalities. For $f(t)=1+t/2$, $T=1$, the exact integral is $5/4$; rational sampling at $N=8,16,32,64,128$ has error $1/(4N)$, precisely the bound above. Five quadrature runs: 4,217 total test cases/runs for this module, no observational data. Reproduce with `bash tests/verify.sh` using Lean 4.19.0 and Python 3 from the packet root. Historical failing builds and final checked axiom outputs are archived in `evidence/`.

# 4. Open hypotheses and falsification

H03B.1: Construct local metric-independent graph dynamics with a controlled continuum cone and clock law; identify an abstraction map, metric limits and separate measurable observables. H03B.2: Bound metric and clock discretization uniformly on compact regions away from coordinate singularities. H03B.3: Derive gravity-dependent redshift ratios without inserting the observed lapse directly. An externally specified static metric is only a calibration benchmark. A proposed alternative needs a quantitative prediction differing from standard relativity and an observational error model; if predictions disagree beyond uncertainty, reject the candidate.

# References and disclosure

MIT OpenCourseWare, *8.033 Introduction to Relativity and Spacetime Physics* (Fall 2024), lecture notes, sections on accelerated observers and null coordinates: <https://ocw.mit.edu/courses/8-033-introduction-to-relativity-and-spacetime-physics-fall-2024/>.

Prior CSBAD v1.0 (2026), DOI <https://doi.org/10.5281/zenodo.25704476>.

The research questions and conceptual motivation are by Ilakkuvaselvi Manoharan. ChatGPT assisted substantially with literature discovery, mathematical development, drafting, Lean and computational tests. No independent author-only derivations, empirical experiments, or external peer review are asserted. Draft research preprint; author-directed CC BY 4.0 preference, subject to venue eligibility. These elementary results are not claimed as new discoveries in relativity.
