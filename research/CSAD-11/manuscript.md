---
title: "CSAD-11: Arithmetic lift caps and certified survivor-tail bounds"
author: "Ilakkuvaselvi Manoharan"
date: "2026-12-28 · v0.1"
geometry: margin=0.85in
fontsize: 11pt
---

Independent Researcher · ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

**Research draft / preprint. No proof of the Collatz conjecture is claimed.**

## Abstract

A prefix with decreasing affine coefficient bounds every surviving lift by an explicit cap. Integral comparisons produce certified tail intervals. These identify the precise obstruction to assuming finite residue density implies elimination of every integer.

## 1. Background and definitions

The shortcut map is $T(n)=n/2$ for even $n$, and $T(n)=(3n+1)/2$ for odd $n$. All inputs are positive integers. Let $d(n)=\inf\{j\ge1:T^j(n)<n\}$ for $n\ge2$, with infinity if the set is empty. Define $S_k=\{n\ge2:d(n)>k\}$ and $W_k(s)=\sum_{n\in S_k}n^{-s}$ for real $s>1$. The sets decrease, and $W_0(s)=\zeta(s)-1$ is finite. A nonempty persistent intersection is different from a nonempty finite-depth cylinder. Terras's parity classes as described by Lagarias provide the classical arithmetic background; Tao's almost-bounded-orbit theorem is a density result, not a universal descent theorem. The proposed December 25 BSD papers motivate comparing analytic quantities through cancellation; no elliptic-curve theorem is imported here.


## 2. Arithmetic-lift theorem

**Q11.1:** When can a whole lifted residue family be excluded? **Q11.2:** How can finite checks control the infinite weighted tail without mistaking density for pointwise extinction?

At depth $k$ let $T^k(n)=(A_kn+b_k)/m_k$ with $m_k=2^k$, $A_k=3^{o_k}$. For each earlier prefix $j$, if $m_j>A_j$ and $n$ has not descended, then $(m_j-A_j)n\le b_j$. This follows by multiplying $n\le T^j(n)$ by the positive modulus. In a lane $r+mq$ with least allowed positive representative $r_*=r+mq_0\ge2$, the cap $U$ excludes all lifts if $r_*>U$. Otherwise the index range ends at $\lfloor(U-r)/m\rfloor$. The lane criterion and cap inequality have matching Lean supporting lemmas on naturals.

**Corollary.** If a prefix has $A_j<m_j$ and $b_j<(m_j-A_j)r_*$, then the entire lane is excluded. If no prefix has negative coefficient drift, the cap test imposes no upper bound. This is a finite, exact arithmetic exclusion test, not universal lift exclusion.

## 3. Infinite-tail certificate

For real $s>1$, integer cutoff $N\ge2$ and $x$ the first allowed representative greater than $N$, monotonicity of $u^{-s}$ yields
$$\sum_{t\ge0}(x+mt)^{-s}\le x^{-s}+\frac{x^{1-s}}{m(s-1)}.$$
Proof: the first term is explicit, and the remaining terms are bounded by the integral from zero to infinity of $(x+mt)^{-s}$. If the actual cap is below $x$, the tail is zero. The coarser global tail bound is $N^{1-s}/(s-1)$. For $s=2$ both use only rational arithmetic. Compute lower bounds by flooring each scaled summand, upper bounds by adding one unit per floor and ceiling tail terms separately. Thus finite enumeration can certify intervals for the infinite series at each finite depth; floating-point convergence is not the certificate.

## 4. Obstacle and experiment

For $k\ge2$, $n=2^k-1$ has $T^j(n)=3^j2^{k-j}-1\ge n$ for $j\le k$ by direct induction; all intermediate inputs before step $k$ are odd. This gives arbitrarily long survival, but the witness changes with depth. The seed 27 itself remains a survivor through depth 20 and first descends after 59 shortcut steps; the finite result does not establish a persistent seed. Large-modulus residue density may decrease while a particular small seed stays.

For $M_k=\min S_k$, $M_k^{-2}\le W_k(2)\le1/(M_k-1)$ follows from the minimum term and the integral bound for the full integer tail. An unconditional lower bound $M_k\to\infty$ is exactly the missing arithmetic condition.

**Open 11.A:** prove that every fixed least representative either eventually crosses a coefficient cap or descends by exact prefix arithmetic. No proof of exhaustive lift exclusion is claimed.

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
