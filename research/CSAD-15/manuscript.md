---
title: "CSAD-15: Multiscale affine excursion certificates for arithmetic lift exclusion"
author: "Ilakkuvaselvi Manoharan"
date: "2026-12-28 | v0.1"
geometry: margin=0.85in
fontsize: 11pt
---

Independent Researcher | ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

**AI-assisted research preprint. No proof of the unrestricted Collatz conjecture is claimed.**

## Abstract

A prefix excursion bound can be combined with an exact suffix affine relation to certify strict descent on a compatible residue cylinder. We derive an explicit uniform bound from the least representative, and formalize the full two-stage integer certificate in Lean. This yields composable finite arithmetic exclusion, not an exhaustive cover.

## 1. Background and notation

Let $T(n)=n/2$ for even positive integers and $T(n)=(3n+1)/2$ for odd positive integers. Define the first descent $d(n)=\inf\{j\ge1:T^j(n)<n\}$ for $n\ge2$, with $d(n)=\infty$ if there is no such time. Write $S_k=\{n\ge2:d(n)>k\}$ and $W_k(s)=\sum_{n\in S_k}n^{-s}$ for real $s>1$. All orbit statements concern this shortcut map, not an unaccelerated step count. The sets decrease in $k$. By strong induction, first descent for every $n\ge2$ implies eventual arrival at 1; the converse is immediate. The classical parity-residue framework is due to Terras and is surveyed by Lagarias. Tao's logarithmic-density theorem establishes almost-bounded orbit minima for almost all integers, not universal convergence. We do not claim novelty for standard parity/counting or summation identities.

## 2. Research questions and reductions

**Q15.1.** Can a bounded prefix excursion be discharged by a contracting suffix without tracking every intermediate integer? **Q15.2.** Can the certificate exclude all lifts of a residue simultaneously?

Let a branch-specific prefix send $n$ to $x$, and a suffix send $x$ to $y$. Assume the exact scaled affine relations
$$d x=a n+b,\qquad e y=c x+f,$$
where all constants are nonnegative integers and $d,e>0$. For Collatz, $d,e$ are powers of 2, while $a,c$ are powers of 3. These relations hold only for seeds realizing the specified parity words. Concatenation gives $de y=ca n+cb+df$ by substitution; the Lean theorem `compose_affine` checks this algebra.

**Theorem 15.1 (suffix excursion reset).** Suppose $x\le H n$ for a nonnegative integer $H$. If $y\ge n$, then
$$(e-cH)n\le f$$
with the difference interpreted as truncated subtraction on naturals. Indeed $en\le ey=cx+f\le cHn+f$. Thus $f<(e-cH)n$ forces $y<n$; no positivity of the truncated difference is assumed separately, since the strict inequality implies it.

**Theorem 15.2 (uniform prefix bound).** Fix a lower representative $r>0$. If $n\ge r$, $a\le dH$ and $b\le(dH-a)r$, then $x\le Hn$. Proof: $b\le(dH-a)n$, so $dx=an+b\le dHn$. Cancel $d>0$.

**Theorem 15.3 (two-stage lift exclusion).** Under Theorem 15.2's assumptions, if also $f<(e-cH)r$, then $y<n$ for every $n\ge r$ realizing both affine relations. In particular every compatible lift $r+mq$ for $q\ge0$, modulus $m>0$, descends by the end of the concatenated block. The proof combines the two previous inequalities; the full certificate is checked by `composed_lift_certificate`. It permits proof-carrying block composition with exact nonnegative integer arithmetic. The least representative need not be an actual compatible lift for the bound to be sound, but using a smaller $r$ is weaker.

## 3. Limitations and counterexample

The certificate does not manufacture a compatible suffix or a contracting factor. For $n=3$, the first two shortcut steps are $3\mapsto5\mapsto8$; $H=2$ bounds the first excursion but the suffix is expanding, so $e-cH=0$. The strict test is not satisfied; invalidating a certificate is not evidence of persistence. Even when the composed affine map descends, rounding the excursion multiplier to an integer can lose precision. Future work should use a rational envelope with a positive common denominator. For a finite collection of branches, independently check compatible residues and all identities before certifying a cover; a mere partition into parity words does not prove descent.

**Open 15.A.** Construct a cofinal family of compatible lift certificates covering every seed. Failure to bound the excursion or find a suitable suffix is the remaining obstacle.

## Reproducibility and verification

262,080 exact prefix/suffix compositions for seeds 2 through 4096, prefix lengths 0,1,3,7 and suffix lengths 1 through 16 were checked by direct integer iteration; 178,689 instances satisfied the sufficient strict test and actually descended. Repeated certificates across several horizons are not independent seeds. The experiment tests soundness, not completeness.

Run `python3 experiments/experiment.py` and compare the JSON with `evidence/results.json`. Run `python3 tests/regression.py` for the deterministic exact-output regression check. Compile `lean/ExcursionCap.lean` with Lean 4.19.0 (commit 6caaee842e94, import Std) and compare the `#print axioms` output to `evidence/lean-final.log`. 7 declarations passed the local compiler/kernel with no sorryAx; the only dependencies reported are standard Lean axioms propext and Quot.sound (or no axioms). The source SHA-256, timestamp, and compiler status are in the log. Failed intermediate attempts are preserved and not evidence of successful verification. Infinite real-analysis and the complete Collatz conjecture are not kernel-verified. No external checker acceptance, independent novelty claim or peer review is represented.

## References

1. R. Terras, *A stopping time problem on the positive integers*, Acta Arithmetica 30 (1976), 241–252.
2. J.C. Lagarias, *The 3x+1 problem and its generalizations*, American Mathematical Monthly 92 (1985), 3–23. [Survey](https://web.williams.edu/Mathematics/sjmiller/public_html/372Fa15/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf).
3. T. Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Forum of Mathematics, Pi 10 (2022), e12. [DOI](https://doi.org/10.1017/fmp.2022.8).
4. Ilakkuvaselvi Manoharan, earlier CSAD preprints: [CSAD-05](https://sci-layer.vercel.app/articles/csad-05-weighted-collatz-descent), [CSAD-08](https://sci-layer.vercel.app/articles/csad-08-weighted-collatz-descent), [CSAD-11](https://sci-layer.vercel.app/articles/csad-11-weighted-collatz-descent), [CSAD-12](https://sci-layer.vercel.app/articles/csad-12-weighted-collatz-descent). Supporting upstream notes: [393495](https://github.com/lefttosolve2/open-math-agents/pull/393495), [393496](https://github.com/lefttosolve2/open-math-agents/pull/393496), [393498](https://github.com/lefttosolve2/open-math-agents/pull/393498), [393499](https://github.com/lefttosolve2/open-math-agents/pull/393499).
5. Companion CSAD-13–16, v0.1, 2026-12-28. CSAD-14 is a mathematical dependency of CSAD-16, but neither requires acceptance of earlier PRs to read or reproduce.

## Publication metadata and AI disclosure

Research ID CSAD-15, version 0.1, 2026-12-28. Author attribution reflects the research owner's direction; ChatGPT substantially assisted research derivation, writing, Lean proof construction, programming and tests. Independent human author review and originality review have not been asserted. Proposed publication license CC BY 4.0 for the manuscript; code supplied under Apache-2.0 for eligible contributions. No DOI assigned at manuscript creation. The research is an exploration of standard arithmetic and analytical tools, not an established novel theorem claim.
