---
title: "CSAD-17: Uniform arithmetic prefix clearance via finite-window trichotomy"
author: "Ilakkuvaselvi Manoharan"
date: "2026-12-28 | v0.1"
geometry: margin=0.85in
fontsize: 11pt
colorlinks: true
linkcolor: blue
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{3em}
---

Independent Researcher | ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

**AI-assisted research preprint. Restricted unconditional results and a conditional reduction; universal Collatz and the requested polynomial bound remain open.**

## Abstract

We study the maximum first-descent time $D_L$ among integers $2\le n<2^L$ under the shortcut Collatz map. A finite-window trichotomy reduces polynomial prefix clearance to exclusion of large upward excursions and repeated states on a surviving prefix. A repeated state after a surviving segment forces permanent non-descent. We also derive an exact all-odd seed lower bound and a formally checked executable clearance predicate. The Lean 4.19.0 kernel verifies 21 declarations, including the exact value $D_5=59$. Independent integer experiments certify $D_{20}=183$ for 1,048,574 seeds. No uniform upper bound is claimed.

## 1. Definitions and background

Let $T(n)=n/2$ for even positive integers and $T(n)=(3n+1)/2$ for odd positive integers. Write $x_j(n)=T^j(n)$, with $x_0(n)=n$. Define

$$
d(n)=\inf\{j\ge1:x_j(n)<n\},\qquad D_L=\max_{2\le n<2^L}d(n)
$$

for $L\ge2$, using infinity for the empty descent set. The survivor condition $S(n,K)$ is $x_j(n)\ge n$ for all $0\le j\le K$. Its negation is a finite clearance certificate. The conjecture of Terras about first descent and the classical stopping-time density results concern these shortcut steps (not unaccelerated steps). Terras and Everett established density-one finite descent; Tao's result concerns almost all orbits in logarithmic density. These results do not exclude a single persistent seed. No novelty is claimed for classical counting or parity identities.

**Q17.1.** Can a finite-window obstruction replace the unbounded search over all seeds? **Q17.2.** What unconditional lower bound does the all-odd seed supply? **Q17.3.** Can the finite clearance checks be made executable and kernel-auditable?

**Conjecture 17.A (effective prefix clearance, open).** There exist constants $C,a>0$ for which $D_L\le C2^{aL}$ for every $L\ge2$. It suffices to use positive integer $C,a$ by rounding upward. Even the weaker assertion that every $D_L$ is finite is equivalent to the Collatz conjecture, by strong induction.

## 2. R1: Repetition and permanent non-descent

**R1.H1 (proved).** If $S(n,j)$ and $x_i(n)=x_j(n)$ for $0\le i<j$, then $x_k(n)\ge n$ for every $k\ge0$.

Proof: the iterate composition identity is $x_{a+b}(n)=T^b(x_a(n))$. For $k\le j$ the conclusion is the survival hypothesis. For $k>j$, the repetition gives $x_k=x_{i+k-j}$, whose index is smaller than $k$. Strong induction proves the result. This also shows that a repetition entirely before first descent is impossible for a seed with finite first-descent time. Lean: `repeat_persists`.

## 3. R2: Finite arithmetic window trichotomy

**R2.H1 (proved).** If $x_0,\ldots,x_K$ are distinct integers in the half-open interval $[n,n+B)$, then $K+1\le B$.

Proof: subtract $n$ to inject these $K+1$ entries into the $B$ integers $0,\ldots,B-1$. The Lean proof counts a nonduplicated list contained in an arbitrary finite list by removing one matching entry at a time. Lean: `nodup_subset_length`, `interval_injective_bound`.

**R2.H2 (proved).** For every natural $n,B$, at least one holds:

1. A descent occurs by time $B$.
2. There is some $j\le B$ with $x_j(n)\ge n+B$.
3. There are $i<j\le B$ with $x_i(n)=x_j(n)$.

Indeed, if neither (1) nor (2) holds, all $B+1$ orbit values lie in an interval of cardinality $B$, so (3) holds. When (1) fails, (3) is a permanent obstruction by R1.H1. These alternatives are not asserted to be mutually exclusive. Lean: `finite_window_trichotomy`.

## 4. R3: Conditional polynomial clearance

Fix positive integers $C,a$ and set $B_L=C2^{aL}$. For each $2\le n<2^L$ suppose the prefix survives through $B_L$. Two sufficient obligations are:

- **R3.H1 (open):** each $x_j(n)<n+B_L$ for $j\le B_L$ (no escape in the surviving prefix).
- **R3.H2 (open):** all $x_j(n)$ for $0\le j\le B_L$ are distinct (no cycle on the surviving prefix).

**R3.H3 (proved conditional implication).** If both obligations hold uniformly, then $D_L\le B_L$.

Proof: any surviving prefix would contain $B_L+1$ distinct integers in an interval of width $B_L$, contradicting R2.H1. Lean: `conditional_prefix_bound`. Neither antecedent is discharged. A stronger sufficient version of R3.H1 bounds all pre-descent excursions by a polynomial in the seed. Neither a finite maximum on tested seeds nor a parity-density estimate implies that stronger statement.

**R3.H4 (proved).** Universal finite descent implies eventual arrival at 1. For $n>1$, choose a strictly smaller positive iterate and apply strong induction, then concatenate. Conversely, arrival at 1 implies descent. Lean: `descent_implies_collatz`.

**Connection to CSAD-16.** Its weighted survivor-mass estimate gives, when $D_L\le k$,

$$
W_k(2)\le 2^{1-L}\rho^{\lfloor\min(L,k)/7\rfloor},\qquad
\rho=823543/884736<1.
$$

If 17.A holds, choose $L=\lfloor a^{-1}\log_2(k/C)\rfloor$ for large $k$. The estimate implies $W_k(2)=O(k^{-\beta})$ with $\beta=(1+\log_2(1/\rho)/7)/a>0$. Because every fixed persistent seed would contribute a fixed positive term, this excludes persistence. This analytic consequence is conditional, and the stronger effective hypothesis already implies Collatz directly. It supplies a quantitative weighted route but does not constitute an independent proof of 17.A.

## 5. R4: An unconditional worst-prefix lower bound

**R4.H1 (proved).** For positive integer $m$, $T(2m-1)=3m-1$. Induction using iterate composition yields
$$
T^k(2^k m-1)=3^k m-1.
$$
For $n_L=2^L-1$, the first $L$ steps have $x_j=3^j2^{L-j}-1\ge n_L$ for $j\le L$. Lean: `odd_step`, `odd_prefix`, `odd_seed_survives`.

**R4.H2 (proved).** Every step satisfies $x\le2T(x)$, whence $x_L\le2^r x_{L+r}$. For any $h\ge0$ with
$$
2^h(2^L-1)\le3^L-1,
$$
the seed $n_L$ survives through time $L+h$. For all $r\le h$, multiply the seed by $2^r$ and compare with $x_L$; monotonicity gives $n_L\le x_{L+r}$. Lean: `half_bound`, `fall_bound`, `odd_seed_extended_survival`.

Take $h=\lfloor L\log_2(3/2)\rfloor$. Then $2^h2^L\le3^L$, yielding the stronger first-descent lower bound
$$
D_L\ge \lfloor L\log_2 3\rfloor+1 \qquad (L\ge2).
$$
The logarithmic corollary is ordinary mathematical reasoning; its exact integer premise and survival conclusion are Lean checked. This rules out a uniform constant stopping-time bound. It does not contradict exponential-in-$L$ clearance and is not claimed to improve the known record-stopping-time literature.

## 6. R5: Executable finite certificates and experiments

**R5.H1 (proved).** Define a Boolean `clearB n K` using `List.any` over $0,\dots,K$ testing $x_j(n)<n$. Define `prefixB N K` by `List.all` for $0\le n<N$, ignoring 0 and 1. Lean proves each Boolean true iff the corresponding quantified clearance proposition holds. The plain kernel `decide` tactic (not `native_decide`) verifies clearance of every $2\le n<32$ by time 59 and non-clearance of 27 by time 58: hence $D_5=59$ exactly.

The Python experiment uses exact arbitrary-precision integers, visits every seed $2\le n<2^{20}$, detects repeats on surviving prefixes, and stops on first descent (cap 4096 steps). No seed timed out or repeated before descent. The computed prefix maxima and attained witnesses include:

| $L$ | $D_L$ | First seed attaining $D_L$ |
|---:|---:|---:|
| 5 | 59 | 27 |
| 15 | 105 | 10087 |
| 16 | 135 | 35655 |
| 18 | 135 | 35655 |
| 19 | 173 | 381727 |
| 20 | 183 | 1027431 |

The maximum pre-descent width $\max(x_j-n)$ over all tested seeds was 45,118,535,393 (seed 1,042,431). Thus small clearance times can coexist with much larger excursions. This motivates careful separation of the width and time conjectures. The tested prefix certifies the CSAD-16 full infinite weighted mass bound at horizon 183 only. It cannot establish a bound for all $L$.

## 7. Reproducibility, verification and limitations

Run `python3 experiments/experiment.py`, compare its output with `evidence/results.json`, and execute `python3 tests/regression.py` to replay all finite seeds and every record witness. Compile `lean/PrefixClearance.lean` with Lean 4.19.0 (commit 6caaee842e94, import Std). The final compiler exit was zero; all 21 audited declarations depend only on permitted standard kernel axioms or none; no sorryAx. The audit preserves source SHA-256 and UTC verification time. Failed intermediate compilation is archived separately, not used as evidence. The real logarithms and infinite mass argument are analytical consequences, not Lean formalized. No official checker verdict, novelty claim, or peer-reviewed acceptance is implied.

**Next objective CSAD-18:** attack polynomial escape exclusion for genuinely long surviving prefixes with a scale-sensitive arithmetic excursion estimate, while separately excluding repeated survivor states. A useful intermediate target is a bound on the number of distinct states visited before a first excursion beyond $n+B_L$; state precisely what is uniform over $L$. The universal conjecture and the two decisive hypotheses remain open.

## References

1. R. Terras, *A stopping time problem on the positive integers*, Acta Arithmetica 30 (1976), 241--252.
2. J.C. Lagarias, *The 3x+1 problem and its generalizations*, American Mathematical Monthly 92 (1985), 3--23. [Survey](https://web.williams.edu/Mathematics/sjmiller/public_html/310Fa25/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf).
3. T. Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Forum of Mathematics, Pi 10 (2022), e12. [DOI](https://doi.org/10.1017/fmp.2022.8).
4. I. Manoharan, [CSAD-16: Dyadic weighted survivor-tail decay](https://sci-layer.vercel.app/articles/csad-16-dyadic-survivor-decay), v0.1; supporting [upstream PR 393805](https://github.com/lefttosolve2/open-math-agents/pull/393805).

## Publication metadata and AI assistance

Research ID CSAD-17, version 0.1, 2026-12-28. Ilakkuvaselvi Manoharan, Independent Researcher, ORCID 0009-0008-8073-5416. ChatGPT substantially assisted derivation, writing, Lean construction, code and validation at the author's direction. Independent human review and novelty review are not asserted. Manuscript proposed CC BY 4.0; new supporting code proposed Apache-2.0. No DOI was assigned at draft creation.
