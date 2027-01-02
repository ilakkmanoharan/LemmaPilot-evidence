---
title: "CSAD-14: Uniform arithmetic odd-count bounds and exact tilted parity counts"
author: "Ilakkuvaselvi Manoharan"
date: "2026-12-28 | v0.1"
geometry: margin=0.85in
fontsize: 11pt
---

Independent Researcher | ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

**AI-assisted research preprint. No proof of the unrestricted Collatz conjecture is claimed.**

## Abstract

The additive $+1$ in an odd shortcut Collatz step is bounded deterministically on surviving trajectories with seed at least four. Every surviving $7m$-step prefix has strictly more than $4m$ odd steps. A rational tilted parity-word count gives a bound of $(823543/884736)^m$ on the proportion of admissible residue classes. The main trajectory inequality, threshold and finite weighted count have been kernel checked. This is a restricted stopping-time estimate, not universal descent.

## 1. Background and notation

Let $T(n)=n/2$ for even positive integers and $T(n)=(3n+1)/2$ for odd positive integers. Define the first descent $d(n)=\inf\{j\ge1:T^j(n)<n\}$ for $n\ge2$, with $d(n)=\infty$ if there is no such time. Write $S_k=\{n\ge2:d(n)>k\}$ and $W_k(s)=\sum_{n\in S_k}n^{-s}$ for real $s>1$. All orbit statements concern this shortcut map, not an unaccelerated step count. The sets decrease in $k$. By strong induction, first descent for every $n\ge2$ implies eventual arrival at 1; the converse is immediate. The classical parity-residue framework is due to Terras and is surveyed by Lagarias. Tao's logarithmic-density theorem establishes almost-bounded orbit minima for almost all integers, not universal convergence. We do not claim novelty for standard parity/counting or summation identities.

## 2. Research questions

**Q14.1.** Can an arithmetic correction to the random-parity heuristic be bounded without independence assumptions? **Q14.2.** Can the admissible parity class count be bounded by an exact rational constant?

**Theorem 14.1 (multiplicative drift).** Suppose $n\ge4$ and $T^j(n)\ge n$ for $0\le j\le k$. Let $o$ be the number of odd inputs among the first $k$ steps. For every even input $x$, $8T(x)=4x$; for every odd $x\ge n\ge4$, $8T(x)=12x+4\le13x$. Multiplying the successive inequalities yields
$$8^k T^k(n)\le4^{k-o}13^o n.$$
Since $T^k(n)\ge n>0$, cancellation gives $2^k4^o\le13^o$. The proof is integer arithmetic and is checked in Lean through the scaled odd requirement (the product form is represented recursively).

**Theorem 14.2 (seven-step block threshold).** For $m\ge1$, survival through $k=7m$ implies $o>4m$. Otherwise $o\le4m$, so by multiplying the scaled inequality by $4^{4m-o}$ and using $4^{4m-o}\le13^{4m-o}$, one obtains $2^{7m}4^{4m}\le13^{4m}$. But $13^4=28561<32768=2^74^4$; raising to the positive power $m$ contradicts this. The entire threshold argument is Lean checked. No assumption about a typical parity word appears.

**Theorem 14.3 (tilted word count).** Let $C_m$ be the number of binary words of length $7m$ with $o>4m$ ones. Assign each word the positive weight $3^{7m-o}4^o$. Their total weight is $7^{7m}$ by multiplication of $(3+4)$ at every position (also checked in Lean by recursion). Each admitted word weighs at least $3^{3m}4^{4m}$ because the weight increases with odd count. Hence
$$C_m\le\frac{7^{7m}}{3^{3m}4^{4m}},\qquad
\frac{C_m}{2^{7m}}\le\rho^m,\quad
\rho=\frac{823543}{884736}<1.$$
The threshold count inequality on lists of integer weights and the strict constant are Lean checked; identification of list weights with odd counts and parity residues is proved in the manuscript.

**Lemma 14.4 (complete residue blocks).** Each length-$k$ parity word corresponds to one residue modulo $2^k$. Proof by induction: within a class at depth $j$, the two lifts separated by $2^j$ have iterates differing by the odd multiplier $3^{o_j}$, hence opposite next parities. The correspondence is bijective. For a complete block of $2^{7m}$ consecutive seeds all at least 4, at most $C_m$ can survive $7m$. For a block of length a multiple of $2^{7m}$, the same proportion bound follows by partition.

## 3. Counterexample to an overinterpretation

A class of vanishing fraction can still contain a fixed integer: for example $\{n:n\equiv27\pmod {2^k}\}$ has vanishing fraction while containing 27 at all depths. These are abstract residue sets, not actual claims about 27, which descends. A small admissible count is not a proof against pointwise persistence. The threshold is deliberately conservative; stronger classical stopping-time density estimates exist. No new best-known rate is claimed.

**Open 14.A.** Obtain arithmetic exclusion for the exceptional residue paths, beyond the density bound. In particular, turn the bound for complete residue blocks into information about every individual fixed seed; CSAD-15 and 16 isolate this issue.

## Reproducibility and verification

131,056 seed-horizon checks over seeds 4 through 32767 at horizons 7, 14, 21 and 28 verify the necessary threshold; exact binomial admissible counts are compared with the rational tilt. At k=7 the word count is 29/128, while the loose rational upper bound is approximately 0.931. The discrepancy reflects the deliberately conservative exponential estimate.

Run `python3 experiments/experiment.py` and compare the JSON with `evidence/results.json`. Run `python3 tests/regression.py` for the deterministic exact-output regression check. Compile `lean/ArithmeticDrift.lean` with Lean 4.19.0 (commit 6caaee842e94, import Std) and compare the `#print axioms` output to `evidence/lean-final.log`. 15 declarations passed the local compiler/kernel with no sorryAx; the only dependencies reported are standard Lean axioms propext and Quot.sound (or no axioms). The source SHA-256, timestamp, and compiler status are in the log. Failed intermediate attempts are preserved and not evidence of successful verification. Infinite real-analysis and the complete Collatz conjecture are not kernel-verified. No external checker acceptance, independent novelty claim or peer review is represented.

## References

1. R. Terras, *A stopping time problem on the positive integers*, Acta Arithmetica 30 (1976), 241–252.
2. J.C. Lagarias, *The 3x+1 problem and its generalizations*, American Mathematical Monthly 92 (1985), 3–23. [Survey](https://web.williams.edu/Mathematics/sjmiller/public_html/372Fa15/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf).
3. T. Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Forum of Mathematics, Pi 10 (2022), e12. [DOI](https://doi.org/10.1017/fmp.2022.8).
4. Ilakkuvaselvi Manoharan, earlier CSAD preprints: [CSAD-05](https://sci-layer.vercel.app/articles/csad-05-weighted-collatz-descent), [CSAD-08](https://sci-layer.vercel.app/articles/csad-08-weighted-collatz-descent), [CSAD-11](https://sci-layer.vercel.app/articles/csad-11-weighted-collatz-descent), [CSAD-12](https://sci-layer.vercel.app/articles/csad-12-weighted-collatz-descent). Supporting upstream notes: [393495](https://github.com/lefttosolve2/open-math-agents/pull/393495), [393496](https://github.com/lefttosolve2/open-math-agents/pull/393496), [393498](https://github.com/lefttosolve2/open-math-agents/pull/393498), [393499](https://github.com/lefttosolve2/open-math-agents/pull/393499).
5. Companion CSAD-13–16, v0.1, 2026-12-28. CSAD-14 is a mathematical dependency of CSAD-16, but neither requires acceptance of earlier PRs to read or reproduce.

## Publication metadata and AI disclosure

Research ID CSAD-14, version 0.1, 2026-12-28. Author attribution reflects the research owner's direction; ChatGPT substantially assisted research derivation, writing, Lean proof construction, programming and tests. Independent human author review and originality review have not been asserted. Proposed publication license CC BY 4.0 for the manuscript; code supplied under Apache-2.0 for eligible contributions. No DOI assigned at manuscript creation. The research is an exploration of standard arithmetic and analytical tools, not an established novel theorem claim.
