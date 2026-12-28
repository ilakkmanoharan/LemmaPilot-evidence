---
title: "CSAD-05: Exact parity cylinders and Hurwitz-zeta survivor mass"
author: "Ilakkuvaselvi Manoharan"
date: "2026-12-28 · v0.1"
geometry: margin=0.85in
fontsize: 11pt
---

Independent Researcher · ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

**Research draft / preprint. No proof of the Collatz conjecture is claimed.**

## Abstract

An exact finite-depth arithmetic decomposition expresses the weighted survivor mass as a sum of full or truncated Hurwitz zeta functions. A residue-lane recursion avoids assumptions about independence, and an independent direct simulator checks the decomposition on 3,999,980 seed-depth pairs.

## 1. Background and definitions

The shortcut map is $T(n)=n/2$ for even $n$, and $T(n)=(3n+1)/2$ for odd $n$. All inputs are positive integers. Let $d(n)=\inf\{j\ge1:T^j(n)<n\}$ for $n\ge2$, with infinity if the set is empty. Define $S_k=\{n\ge2:d(n)>k\}$ and $W_k(s)=\sum_{n\in S_k}n^{-s}$ for real $s>1$. The sets decrease, and $W_0(s)=\zeta(s)-1$ is finite. A nonempty persistent intersection is different from a nonempty finite-depth cylinder. Terras's parity classes as described by Lagarias provide the classical arithmetic background; Tao's almost-bounded-orbit theorem is a density result, not a universal descent theorem. The proposed December 25 BSD papers motivate comparing analytic quantities through cancellation; no elliptic-curve theorem is imported here.


## 2. Questions and exact arithmetic

**Q05.1:** Can all finite-depth surviving integers be partitioned without approximating parity by random bits? **Q05.2:** Can their weighted mass be evaluated by exact special-function identities?

For a parity word $e_0,\ldots,e_{k-1}\in\{0,1\}$, set $A_0=1$, $b_0=0$, $m_j=2^j$, and
$$A_{j+1}=3^{e_j}A_j,\quad b_{j+1}=3^{e_j}b_j+e_jm_j.$$
**Lemma 05.1.** For an integer realizing this word, $m_jT^j(n)=A_jn+b_j$. Proof: the case $j=0$ is immediate. Multiply the defining step by $2m_j$ and substitute the induction hypothesis.

**Lemma 05.2 (binary lift).** At depth $j$, represent the residue by $1\le r\le m_j$. The two lifts $r,r+m_j$ have opposite next parities: their $j$-th iterates differ by the odd integer $A_j$. By induction (starting with modulus 1), the length-$j$ parity words and residues are in bijection. This uses only affine arithmetic; parity alone does not ensure survival.

## 3. Theorem: exact zeta expression

For each word and its residue $r$, survival of a prefix $i$ is equivalent to $m_i n\le A_i n+b_i$. If $m_i\le A_i$, this is automatic. Otherwise it imposes $n\le\lfloor b_i/(m_i-A_i)\rfloor$. Take the minimum of all such caps, or infinity if none. The valid lane is precisely $n=r+mq\ge2$, $q\ge0$, subject to that cap $U$; let $q_0=0$ unless $r=1$, in which case $q_0=1$. If $U<r+mq_0$ the lane is empty. Otherwise with $Q=\lfloor(U-r)/m\rfloor$,
$$L_s(r,m,U)=m^{-s}[\zeta(s,q_0+r/m)-\zeta(s,Q+1+r/m)].$$
For infinite $U$ omit the second term. The proof is a termwise reindexing of absolutely convergent positive sums. Since distinct residues are disjoint, $W_k(s)=\sum_w L_s(r_w,2^k,U_w)$ exactly.

The algorithm splits parent lanes, computes next parity from the affine expression at each representative, applies the cap, and discards empty lanes. The original cap is inherited by both children. No independent randomness is assumed.

## 4. Checks and limitation

At depth 1 only odd integers above 1 survive: $W_1(2)=\pi^2/8-1$. At depth 2 survivors are $3\bmod4$: $W_2(2)=\zeta(2,3/4)/16$. Every such integer survives step 3, confirming $W_3=W_2$. The shared experiment validates the exact lane partition against an independent integer iterator. Kernel-checked supporting lemmas cover scaled survival and binary index splitting; the full zeta formula is analytic, not Lean-verified here.

**Open 05.A:** derive a uniform bound on the weighted zeta sum as depth grows; the identity itself does not supply decay.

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
