---
title: "CSAD-13: Infinite weighted survivor-mass identity with telescoping tail certificates"
author: "Ilakkuvaselvi Manoharan"
date: "2026-12-28 | v0.1"
geometry: margin=0.85in
fontsize: 11pt
---

Independent Researcher | ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

**AI-assisted research preprint. No proof of the unrestricted Collatz conjecture is claimed.**

## Abstract

We introduce the rational probability weights $v_n=1/[n(n-1)]$, which telescope exactly. The weighted mass and first moment have two-sided finite-cutoff error bounds; no limiting interchange requires a conjectural orbit assumption. Finite natural-number tail-budget lemmas are Lean checked. Time-uniform boundedness of the full first moment, and universal extinction, remain open.

## 1. Background and notation

Let $T(n)=n/2$ for even positive integers and $T(n)=(3n+1)/2$ for odd positive integers. Define the first descent $d(n)=\inf\{j\ge1:T^j(n)<n\}$ for $n\ge2$, with $d(n)=\infty$ if there is no such time. Write $S_k=\{n\ge2:d(n)>k\}$ and $W_k(s)=\sum_{n\in S_k}n^{-s}$ for real $s>1$. All orbit statements concern this shortcut map, not an unaccelerated step count. The sets decrease in $k$. By strong induction, first descent for every $n\ge2$ implies eventual arrival at 1; the converse is immediate. The classical parity-residue framework is due to Terras and is surveyed by Lagarias. Tao's logarithmic-density theorem establishes almost-bounded orbit minima for almost all integers, not universal convergence. We do not claim novelty for standard parity/counting or summation identities.

## 2. Research questions and theorems

**Q13.1.** Can the infinite positive moment be approximated with a fully explicit, time-uniform mass-tail certificate? **Q13.2.** What does the resulting limit actually imply, without silently interchanging the two cutoffs?

**Theorem 13.1 (telescoping probability weights).** For $n\ge2$, put $v_n=(n-1)^{-1}-n^{-1}$. Then $\sum_{n=2}^{N}v_n=1-1/N$, $\sum_{n>N}v_n=1/N$, and $n^{-2}\le v_n\le 2n^{-2}$. Proof: the partial sum telescopes, and $n/(n-1)\in[1,2]$. Hence $V_k=\sum_{n\in S_k}v_n$ and $W_k(2)$ satisfy $W_k(2)\le V_k\le2W_k(2)$. The same identity applies to every subset of the tail, making the remainder bound independent of parity and horizon.

**Theorem 13.2 (rectangular finite certificate).** For integers $K,N\ge1$, $N\ge2$, set
$$A_{N,K}=\sum_{n=2}^N v_n\min(d(n),K),\qquad V_{k,N}=\sum_{2\le n\le N:d(n)>k}v_n.$$
Then $A_{N,K}=\sum_{k=0}^{K-1}V_{k,N}$ and
$$0\le V_k-V_{k,N}\le1/N,\qquad
0\le\sum_{k<K}V_k-A_{N,K}\le K/N.$$
Proof: every finite or infinite $d$ has $\min(d,K)=\sum_{k<K}1_{d>k}$. Swap the two finite sums. The omitted terms have total weight $\le1/N$ at each stage. This is an exact error certificate even when persistent seeds exist.

**Theorem 13.3 (infinite identity and obstruction).** By monotone convergence of nonnegative series,
$$\sum_{n\ge2}v_n d(n)=\sum_{k\ge0}V_k\in[0,\infty].$$
Here $v_n d(n)=\infty$ if $d(n)=\infty$. Indeed both sides are suprema of rectangular partial sums. If one persistent seed exists, its term alone forces divergence. The reverse inference is invalid: even a family of finite positive stopping times can yield a divergent weighted moment (for example abstract times $d(n)=n^2$, not actual Collatz times). Thus first-moment finiteness is a sufficient, potentially stronger target. A bound $V_k\to0$ alone would also suffice by positivity and strong induction.

**Corollary 13.4.** For any $\eta>0$, choosing $N\ge K^{1+\eta}$ makes the rectangular truncation error at most $K^{-\eta}$; this is a numerical discretization statement only, not an estimate of $A_{N,K}$ itself.

## 3. Formal support and limitations

The generic finite tail-budget theorem considers natural weights $w$ and budget $b$ with $w(n)+b(n+1)\le b(n)$. Induction gives $\sum_{i<k}w(a+i)+b(a+k)\le b(a)$; equality holds for exact budgets. It also proves masked tails, monotonicity and splitting. Exact rational weights on any finite interval can be cleared to a common denominator. These are the five audited Lean declarations; the infinite real series, rational embedding and monotone convergence above are manuscript arguments, not fully formalized. CSAD-12 previously proved finite layer cake; the new module is the exact telescoping tail budget, uniform rectangular truncation control and explicit probability normalization.

**Open 13.A.** Prove a bound on $A_{N,K}$ uniform in both parameters, or establish weighted extinction by other arithmetic means. Finite-cutoff convergence for fixed $K$ does not supply it.

## Reproducibility and verification

Four exact rational rectangle checks at horizon 80 and cutoffs 16, 64, 256, 1024 verify the identity. At cutoff 1024, the certified omitted mass is 1/1024 and the omitted truncated moment is at most 80/1024. Exact numerators and denominators are archived; decimal display is not a proof.

Run `python3 experiments/experiment.py` and compare the JSON with `evidence/results.json`. Run `python3 tests/regression.py` for the deterministic exact-output regression check. Compile `lean/WeightedTail.lean` with Lean 4.19.0 (commit 6caaee842e94, import Std) and compare the `#print axioms` output to `evidence/lean-final.log`. 5 declarations passed the local compiler/kernel with no sorryAx; the only dependencies reported are standard Lean axioms propext and Quot.sound (or no axioms). The source SHA-256, timestamp, and compiler status are in the log. Failed intermediate attempts are preserved and not evidence of successful verification. Infinite real-analysis and the complete Collatz conjecture are not kernel-verified. No external checker acceptance, independent novelty claim or peer review is represented.

## References

1. R. Terras, *A stopping time problem on the positive integers*, Acta Arithmetica 30 (1976), 241–252.
2. J.C. Lagarias, *The 3x+1 problem and its generalizations*, American Mathematical Monthly 92 (1985), 3–23. [Survey](https://web.williams.edu/Mathematics/sjmiller/public_html/372Fa15/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf).
3. T. Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Forum of Mathematics, Pi 10 (2022), e12. [DOI](https://doi.org/10.1017/fmp.2022.8).
4. Ilakkuvaselvi Manoharan, earlier CSAD preprints: [CSAD-05](https://sci-layer.vercel.app/articles/csad-05-weighted-collatz-descent), [CSAD-08](https://sci-layer.vercel.app/articles/csad-08-weighted-collatz-descent), [CSAD-11](https://sci-layer.vercel.app/articles/csad-11-weighted-collatz-descent), [CSAD-12](https://sci-layer.vercel.app/articles/csad-12-weighted-collatz-descent). Supporting upstream notes: [393495](https://github.com/lefttosolve2/open-math-agents/pull/393495), [393496](https://github.com/lefttosolve2/open-math-agents/pull/393496), [393498](https://github.com/lefttosolve2/open-math-agents/pull/393498), [393499](https://github.com/lefttosolve2/open-math-agents/pull/393499).
5. Companion CSAD-13–16, v0.1, 2026-12-28. CSAD-14 is a mathematical dependency of CSAD-16, but neither requires acceptance of earlier PRs to read or reproduce.

## Publication metadata and AI disclosure

Research ID CSAD-13, version 0.1, 2026-12-28. Author attribution reflects the research owner's direction; ChatGPT substantially assisted research derivation, writing, Lean proof construction, programming and tests. Independent human author review and originality review have not been asserted. Proposed publication license CC BY 4.0 for the manuscript; code supplied under Apache-2.0 for eligible contributions. No DOI assigned at manuscript creation. The research is an exploration of standard arithmetic and analytical tools, not an established novel theorem claim.
