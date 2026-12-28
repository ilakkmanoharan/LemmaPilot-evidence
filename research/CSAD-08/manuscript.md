---
title: "CSAD-08: Positive mass cancellation and Abel-renewal identities"
author: "Ilakkuvaselvi Manoharan"
date: "2026-12-28 · v0.1"
geometry: margin=0.85in
fontsize: 11pt
---

Independent Researcher · ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

**Research draft / preprint. No proof of the Collatz conjecture is claimed.**

## Abstract

Cylinder splitting yields a positive cancellation identity, exact telescoping mass loss, and a normalized survival product. The Abel transform recovers persistent mass without assuming an analytic Taylor expansion. This is a dynamical analogue, not an application, of BSD twist cancellation.

## 1. Background and definitions

The shortcut map is $T(n)=n/2$ for even $n$, and $T(n)=(3n+1)/2$ for odd $n$. All inputs are positive integers. Let $d(n)=\inf\{j\ge1:T^j(n)<n\}$ for $n\ge2$, with infinity if the set is empty. Define $S_k=\{n\ge2:d(n)>k\}$ and $W_k(s)=\sum_{n\in S_k}n^{-s}$ for real $s>1$. The sets decrease, and $W_0(s)=\zeta(s)-1$ is finite. A nonempty persistent intersection is different from a nonempty finite-depth cylinder. Terras's parity classes as described by Lagarias provide the classical arithmetic background; Tao's almost-bounded-orbit theorem is a density result, not a universal descent theorem. The proposed December 25 BSD papers motivate comparing analytic quantities through cancellation; no elliptic-curve theorem is imported here.


## 2. Questions and cancellation theorem

**Q08.1:** Can sibling lanes cancel their common parent contribution exactly? **Q08.2:** Does a normalization leave a positive invariant capable of detecting even one persistent integer?

Let a lane $L$ be a parent survivor residue of modulus $m$ with cap $U$. Partition its index $q$ into even and odd, hence residues $r,r+m$ of modulus $2m$. These disjoint lanes carry the whole parent mass. If $E_0,E_1$ are the portions removed by the next prefix cap, the two surviving children $C_0,C_1$ satisfy
$$L_s(C_0)+L_s(C_1)=L_s(L)-L_s(E_0)-L_s(E_1).$$
Proof: split each nonnegative absolutely summable term by parity; removing a cap removes exactly the indicated suffix, including endpoints. The ordinary duplication formula for untruncated Hurwitz zeta sums is the same reindexing. Truncated intervals must be split before cancellation, not assigned the same endpoint blindly.

Summing over parents gives $W_k-W_{k+1}=\sum_{d(n)=k+1}n^{-s}$. Set $h_k=(W_k-W_{k+1})/W_k$. The denominator is nonzero: for each $k\ge1$, $2^k-1$ (or a larger representative for $k=1$) has $k$ odd steps and survives. Then
$$W_K=W_0\prod_{k=0}^{K-1}(1-h_k).$$
The telescoping identity is exact; $0\le h_k<1$. The product tends to zero iff $\sum h_k=\infty$: one direction follows from $1-u\le e^{-u}$; for the other, if the sum converges then eventually $u\le1/2$ and $-\log(1-u)\le2u$.

## 3. Abel normalization

For $0<z<1$, put $G_s(z)=(1-z)\sum_{k\ge0}W_k(s)z^k$. Tonelli's theorem identifies it with $\sum_{n\ge2}n^{-s}(1-z^{d(n)})$, where $z^\infty=0$. Dominated convergence gives its boundary value $\sum_{d(n)=\infty}n^{-s}$. If persistent mass vanishes and $\sum n^{-s}d(n)<\infty$, dividing by $1-z$ yields that first moment by monotone convergence. Without moment finiteness there may be no finite derivative. No claimed L-function functional equation is used.

## 4. Twists and obstruction

Define $A_j=\sum_{n\in S_k}n^{-s}\exp(2\pi i j n/q)$. Finite Fourier orthogonality reconstructs the mass of each residue by $q^{-1}\sum_j A_j\exp(-2\pi i j r/q)$. Proof: sum the finite geometric progression over $j$ and interchange with the absolutely convergent series. Signed cancellation is not sufficient for universal convergence: a mass on two opposite residues can have a zero signed twist despite both positive masses. At depths 2 and 3 the actual survivor sets are equal, so $h_2=0$; a uniform strictly positive one-step removal condition is false. A lower bound on cumulative hazard is the real goal.

**Open 08.A:** prove a divergent cumulative hazard by native arithmetic; no independence or uniform one-step gap is assumed. The binary disjointness and descent reduction are kernel checked, but the analytic transforms are not.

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
