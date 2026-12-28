---
title: "CSAD-12: Quantitative weighted descent: moment and hazard criteria"
author: "Ilakkuvaselvi Manoharan"
date: "2026-12-28 · v0.1"
geometry: margin=0.85in
fontsize: 11pt
---

Independent Researcher · ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

**Research draft / preprint. No proof of the Collatz conjecture is claimed.**

## Abstract

The universal Collatz conjecture is equivalent to vanishing weighted first-descent survivor mass. A quantitative polynomial estimate is sufficient but not established. We give a hazard criterion and a moment formulation that isolates a genuinely stronger analytic objective.

## 1. Background and definitions

The shortcut map is $T(n)=n/2$ for even $n$, and $T(n)=(3n+1)/2$ for odd $n$. All inputs are positive integers. Let $d(n)=\inf\{j\ge1:T^j(n)<n\}$ for $n\ge2$, with infinity if the set is empty. Define $S_k=\{n\ge2:d(n)>k\}$ and $W_k(s)=\sum_{n\in S_k}n^{-s}$ for real $s>1$. The sets decrease, and $W_0(s)=\zeta(s)-1$ is finite. A nonempty persistent intersection is different from a nonempty finite-depth cylinder. Terras's parity classes as described by Lagarias provide the classical arithmetic background; Tao's almost-bounded-orbit theorem is a density result, not a universal descent theorem. The proposed December 25 BSD papers motivate comparing analytic quantities through cancellation; no elliptic-curve theorem is imported here.


## 2. Main equivalence and quantitative conjecture

**Q12.1:** Is weighted extinction logically equivalent to Collatz? **Q12.2:** What sufficient estimates would be genuinely decisive?

**Theorem 12.1.** For any real $s>1$, $\lim_k W_k(s)=0$ iff every $n\ge2$ has finite first descent iff universal Collatz convergence holds. Proof: dominated convergence applied to the indicator of the decreasing sets gives $\lim W_k=\sum_{d(n)=\infty}n^{-s}$. Every summand is strictly positive. If every integer descends, strong induction on the initial integer concatenates the finite descent with the smaller integer's trajectory to 1. Conversely a trajectory reaching 1 descends from every starting integer greater than 1. The strong induction, positivity of trajectories and persistent-survivor equivalence have been checked in Lean. The real-series step is an analytical proof.

**Conjecture 12.A (open).** There exist real $C,\eta>0$ with $W_k(2)\le C/k^\eta$ for all integers $k\ge1$. This implies theorem 12.1's vanishing condition. It is stronger than the conjecture itself as a proposed quantitative estimate; its converse has not been shown.

## 3. Moment bridge

Define $d(n)^p=\infty$ when $d(n)=\infty$. For $p>0$, $d(n)^p=\sum_{k=0}^{d(n)-1}((k+1)^p-k^p)$ by telescoping (also valid in the extended positive sense). Tonelli gives
$$\sum_{n\ge2}\frac{d(n)^p}{n^2}=\sum_{k\ge0}((k+1)^p-k^p)W_k(2).$$
A finite moment yields $W_k(2)\le k^{-p}\sum n^{-2}d(n)^p$ for $k\ge1$ by positivity. Conversely a polynomial bound of exponent $\eta$ implies every positive moment $p<\eta$ is finite: the increments are $O_p((k+1)^{p-1})$ and the resulting series converges. Thus existence of a positive moment and existence of polynomial weighted decay are equivalent. No finite moment is established here.

## 4. Cumulative hazard bridge and next research

Let $h_k=1-W_{k+1}/W_k\in[0,1)$. Exact telescoping gives $\log(W_0/W_K)=\sum_{k<K}-\log(1-h_k)$. A bound $\sum_{k<K}h_k\ge c\log K-B$ with $c>0$ would imply $W_K\le W_0 e^B K^{-c}$. The converse with $h_k$ replaced by $-\log(1-h_k)$ follows directly from polynomial decay. Individual hazard can vanish (e.g. $W_2=W_3$), so a one-step uniform strict contraction is false. The proposed next target is a multiscale cumulative arithmetic hazard estimate or positive first-descent moment, using the exact caps and weighted lane decomposition; average/random parity is not a proof.

**Open 12.A:** prove any positive moment unconditionally, or any unconditional $W_k\to0$. This remains the universal bottleneck. Experiments only certify finite-depth positive mass intervals.

## Reproducibility and formal audit

Run `python3 experiments/lanes.py 20 200000` from the research directory. JSON records integer-scaled bounds, not floating point certificates. The independent direct iterator and exact parity lanes agreed on 3,999,980 seed-depth membership comparisons. Selected observed results:

- Depth 1: 1 lanes, minimum 3, certified interval [0.233698050136, 0.233700550149] (display rounded; exact integer bounds in evidence/results.json).
- Depth 2: 1 lanes, minimum 3, certified interval [0.158866227986, 0.158867477992] (display rounded; exact integer bounds in evidence/results.json).
- Depth 3: 2 lanes, minimum 3, certified interval [0.158866227986, 0.158867478004] (display rounded; exact integer bounds in evidence/results.json).
- Depth 7: 13 lanes, minimum 27, certified interval [0.00537734396449, 0.0053778519427] (display rounded; exact integer bounds in evidence/results.json).
- Depth 12: 226 lanes, minimum 27, certified interval [0.00409794128158, 0.00409821989369] (display rounded; exact integer bounds in evidence/results.json).
- Depth 16: 2,114 lanes, minimum 27, certified interval [0.00388455198653, 0.00388473123603] (display rounded; exact integer bounds in evidence/results.json).
- Depth 20: 27,328 lanes, minimum 27, certified interval [0.0038486717198, 0.00384882685568] (display rounded; exact integer bounds in evidence/results.json).

Run `lean lean/CSAD.lean` with Lean 4.19.0 (commit 6caaee842e94). Twelve supporting declarations were compiled without errors and audited; only standard Lean axioms propext, Classical.choice and Quot.sound occur. The first failed compilation and corrected final log are retained; the real-analysis identities remain mathematical proofs, not formalized in this release. Exact artifact checksums are in SHA256SUMS.

## References

1. J. C. Lagarias, *The 3x + 1 Problem and Its Generalizations*, American Mathematical Monthly 92 (1985), 3–23. https://web.williams.edu/Mathematics/sjmiller/public_html/372Fa15/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf
2. T. Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Forum of Mathematics, Pi 10 (2022), e12. https://doi.org/10.1017/fmp.2022.8
3. OpenAI, *The strong Birch and Swinnerton-Dyer conjecture for elliptic curves over Q*, proposed preprint (25 December 2026). https://github.com/openai/math (inspiration only; claims under scrutiny).
4. Companion CSAD-05, CSAD-08, CSAD-11 and CSAD-12 v0.1, same research release. Exact source and evidence in the owner's research repositories.

## Disclosure and publication metadata

Author attribution reflects the research owner's direction. AI assisted substantially with mathematical derivations, writing, code, Lean proof construction and experiments. Independent human author review, independent novelty review, and venue attestations are not represented as complete. Proposed manuscript license: CC BY 4.0 subject to applicable venue and rights. No DOI assigned at manuscript creation.
