---
title: "CSAD-16: Dyadic weighted survivor-tail decay and the finite-prefix bottleneck"
author: "Ilakkuvaselvi Manoharan"
date: "2026-12-28 | v0.1"
geometry: margin=0.85in
fontsize: 11pt
---

Independent Researcher | ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

**AI-assisted research preprint. No proof of the unrestricted Collatz conjecture is claimed.**

## Abstract

We assemble the deterministic parity-count bound into a dyadic weighted tail estimate. After a finite prefix of seeds has been certified to descend, the entire surviving mass is bounded by an explicit geometric expression, valid unconditionally for that finite prefix and horizon. The missing bound is a horizon-uniform relation between the cleared prefix and time. Lean checks the finite summation certificates; the analytic shell bound is an ordinary mathematical proof.

## 1. Background and notation

Let $T(n)=n/2$ for even positive integers and $T(n)=(3n+1)/2$ for odd positive integers. Define the first descent $d(n)=\inf\{j\ge1:T^j(n)<n\}$ for $n\ge2$, with $d(n)=\infty$ if there is no such time. Write $S_k=\{n\ge2:d(n)>k\}$ and $W_k(s)=\sum_{n\in S_k}n^{-s}$ for real $s>1$. All orbit statements concern this shortcut map, not an unaccelerated step count. The sets decrease in $k$. By strong induction, first descent for every $n\ge2$ implies eventual arrival at 1; the converse is immediate. The classical parity-residue framework is due to Terras and is surveyed by Lagarias. Tao's logarithmic-density theorem establishes almost-bounded orbit minima for almost all integers, not universal convergence. We do not claim novelty for standard parity/counting or summation identities.

## 2. Research questions

**Q16.1.** How much does the arithmetic parity count improve the infinite mass estimate beyond a bare integral tail? **Q16.2.** Precisely what time-uniform small-seed condition would make this quantitative?

For integers $j\ge2$, define the dyadic shell $I_j=[2^j,2^{j+1})\cap\mathbb{N}$. Put $m_j=\lfloor\min(j,k)/7\rfloor$, $\rho=823543/884736$. If $m_j=0$, use the trivial all-seed bound.

**Theorem 16.1 (deterministic shell count).** Every survivor at time $k$ in $I_j$ survives its first $7m_j$ steps. Every seed in $I_j$ is at least 4, and the shell length $2^j$ is a multiple of $2^{7m_j}$. The proof of CSAD-14 is included here in brief: for surviving inputs $x\ge4$, even steps obey $8T(x)=4x$ and odd steps obey $8T(x)\le13x$, yielding $2^{7m}4^o\le13^o$; $13^4<2^74^4$ forces $o>4m$. Weighted count with factor 3 for an even input and 4 for an odd input gives total $7^{7m}$; each admissible word has weight at least $3^{3m}4^{4m}$. Each word labels one residue by the parity-lift induction. Hence
$$|I_j\cap S_k|\le2^j\rho^{m_j}.$$
No independence assumption or asymptotic density interchange enters this inequality.

**Theorem 16.2 (weighted dyadic tail).** For $L\ge2$ and real $s>1$,
$$\sum_{n\ge2^L:n\in S_k}n^{-s}
\le\frac{2^{-(s-1)L}}{1-2^{-(s-1)}}\,
\rho^{\lfloor\min(L,k)/7\rfloor}.$$
Proof: each surviving element of shell $j$ contributes at most $2^{-sj}$. The preceding count bounds the shell by $2^{-(s-1)j}\rho^{m_j}$. Since $m_j\ge\lfloor\min(L,k)/7\rfloor$, summing a geometric series proves the claim. For $s=2$, this upper bound is $2^{1-L}\rho^{\lfloor\min(L,k)/7\rfloor}$.

**Corollary 16.3 (finite-prefix certificate).** Let $D_L=\max_{2\le n<2^L}d(n)$, taking infinity if any time is infinite. Whenever $D_L\le k$, the low prefix contributes zero; the same bound then applies to the full $W_k(s)$. Finite verification of $D_L\le k$ certifies a bound on the entire infinite mass at that horizon, not merely on a sample. It does not establish $D_L<\infty$ for every $L$.

## 3. Quantitative conjecture and barrier

**Open 16.A (effective prefix clearance).** Are there $C,a>0$ such that $D_L\le C2^{aL}$ for all $L\ge2$? If true, taking $L=\lfloor a^{-1}\log_2(k/C)\rfloor$ for sufficiently large $k$ in Corollary 16.3 yields polynomial decay (at least exponent $1/a$ for $s=2$, with an extra positive exponent from $\rho$). In particular $W_k(2)\to0$ and universal Collatz convergence follows by positivity and strong induction. We have not proved this clearance hypothesis. A weaker hypothesis $D_L<\infty$ for each $L$ is already equivalent to Collatz. Exponential parity-density estimates do not prove either hypothesis: a fixed small surviving atom could have arbitrarily low residue density yet a positive fixed weight.

## 4. Formal support

Six Lean statements check that a finite weighted sum is bounded by a count times the largest summand, that a cleared prefix has zero contribution, that every included positive atom lower-bounds total mass, and that the rational tilt is strictly contracting. These finite certificates can be used with common-denominator integer weights. The infinite dyadic series and the mapping from parity words to residue shells are analytical proofs, not Lean-verified claims. The open effective-clearance hypothesis and universal Collatz remain unproved.

## Reproducibility and verification

The independent integer simulator certifies first descent for 262,142 seeds 2 through 2^18-1, with a 1024-step cap. It checks 15 complete-shell inequalities. At cutoff 128 the clearance horizon is 59; at cutoff 1024 it is 81; at cutoff 16384 it is 105. The exact rational bound for each tested cutoff is archived. These are finite calculations, not a proof of the effective prefix-clearance conjecture.

Run `python3 experiments/experiment.py` and compare the JSON with `evidence/results.json`. Run `python3 tests/regression.py` for the deterministic exact-output regression check. Compile `lean/DyadicDecay.lean` with Lean 4.19.0 (commit 6caaee842e94, import Std) and compare the `#print axioms` output to `evidence/lean-final.log`. 6 declarations passed the local compiler/kernel with no sorryAx; the only dependencies reported are standard Lean axioms propext and Quot.sound (or no axioms). The source SHA-256, timestamp, and compiler status are in the log. Failed intermediate attempts are preserved and not evidence of successful verification. Infinite real-analysis and the complete Collatz conjecture are not kernel-verified. No external checker acceptance, independent novelty claim or peer review is represented.

## References

1. R. Terras, *A stopping time problem on the positive integers*, Acta Arithmetica 30 (1976), 241–252.
2. J.C. Lagarias, *The 3x+1 problem and its generalizations*, American Mathematical Monthly 92 (1985), 3–23. [Survey](https://web.williams.edu/Mathematics/sjmiller/public_html/372Fa15/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf).
3. T. Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Forum of Mathematics, Pi 10 (2022), e12. [DOI](https://doi.org/10.1017/fmp.2022.8).
4. Ilakkuvaselvi Manoharan, earlier CSAD preprints: [CSAD-05](https://sci-layer.vercel.app/articles/csad-05-weighted-collatz-descent), [CSAD-08](https://sci-layer.vercel.app/articles/csad-08-weighted-collatz-descent), [CSAD-11](https://sci-layer.vercel.app/articles/csad-11-weighted-collatz-descent), [CSAD-12](https://sci-layer.vercel.app/articles/csad-12-weighted-collatz-descent). Supporting upstream notes: [393495](https://github.com/lefttosolve2/open-math-agents/pull/393495), [393496](https://github.com/lefttosolve2/open-math-agents/pull/393496), [393498](https://github.com/lefttosolve2/open-math-agents/pull/393498), [393499](https://github.com/lefttosolve2/open-math-agents/pull/393499).
5. Companion CSAD-13–16, v0.1, 2026-12-28. CSAD-14 is a mathematical dependency of CSAD-16, but neither requires acceptance of earlier PRs to read or reproduce.

## Publication metadata and AI disclosure

Research ID CSAD-16, version 0.1, 2026-12-28. Author attribution reflects the research owner's direction; ChatGPT substantially assisted research derivation, writing, Lean proof construction, programming and tests. Independent human author review and originality review have not been asserted. Proposed publication license CC BY 4.0 for the manuscript; code supplied under Apache-2.0 for eligible contributions. No DOI assigned at manuscript creation. The research is an exploration of standard arithmetic and analytical tools, not an established novel theorem claim.
