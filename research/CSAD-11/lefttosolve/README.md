# CSAD-11 — Exact arithmetic lift-index caps

Ilakkuvaselvi Manoharan, independent researcher ([ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)). Date: 2026-12-28. Supplement to the CSAD-11 v0.1 preprint. AI assistance: ChatGPT assisted with mathematical development, Lean code, checks and drafting.

## Paper and earlier work

- [Published preprint](https://sci-layer.vercel.app/articles/csad-11-weighted-collatz-descent)
- [PDF](https://sci-layer.vercel.app/papers/csad-11-weighted-collatz-descent/csad-11-weighted-collatz-descent.pdf)
- [Individual manuscript and evidence PR](https://github.com/ilakkmanoharan/ilak-conjectures/pull/42)
- [Related earlier upstream research](https://github.com/lefttosolve2/open-math-agents/pull/278103)
- [Registered Collatz problem](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture)

## Verified supporting result

For m=a+d with d>0 and m*x=a*n+b, the survival inequality is equivalent to n≤floor(b/d). For the residue lane n=r+stride*q, the proof derives and proves the converse of the exact q cap floor((b-d*r)/(d*stride)) when d*r≤b. If the first representative exceeds the cap, every lift is excluded. This refines the earlier affine cutoff and parity-cylinder work by checking the lift-index endpoint in both directions.

## Reproduction

`lean LiftCap.lean` with Lean 4.19.0 (commit 6caaee842e94, import Std). The successful local compilation produced an olean and audited 6 theorem declarations. Exact compiler evidence: LEAN_AUDIT.txt. Source SHA-256: `5149feb0d91730577c88fa7c9caab808ab82abc0a3a0c020a22a060741e890f5`. Audit SHA-256: `2b398891f8873457b2292dc7c0b9b366906d23b88929c99edde48aaa010c7dae`. Only standard kernel axioms occur. No sorryAx is present.

## Limitations and submission classification

No universal lift exclusion, minimum-survivor growth, real tail estimate or global descent is proved. This is a supporting research note under research/, for **manual research-note review** following the precedent of [merged research PR #251056](https://github.com/lefttosolve2/open-math-agents/pull/251056). It is not a submission of a registered proof or a registered reduction. No lease, official proof-checker verdict, solution, novelty determination or merge is claimed. The pinned target-platform Mathlib toolchain was not available locally; no official checker replay is claimed. No new problem proposal is made because the universal decay target is already related to the registered Collatz conjecture.

The newly prepared Lean source and this note are submitted under the repository's contribution license (Apache-2.0). The linked preprint remains under its own stated license.
