# CSAD-08 — Finite positive mass cancellation and cumulative loss

Ilakkuvaselvi Manoharan, independent researcher ([ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)). Date: 2026-12-28. Supplement to the CSAD-08 v0.1 preprint. AI assistance: ChatGPT assisted with mathematical development, Lean code, checks and drafting.

## Paper and earlier work

- [Published preprint](https://sci-layer.vercel.app/articles/csad-08-weighted-collatz-descent)
- [PDF](https://sci-layer.vercel.app/papers/csad-08-weighted-collatz-descent/csad-08-weighted-collatz-descent.pdf)
- [Individual manuscript and evidence PR](https://github.com/ilakkmanoharan/ilak-conjectures/pull/41)
- [Related earlier upstream research](https://github.com/lefttosolve2/open-math-agents/pull/289150)
- [Registered Collatz problem](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture)

## Verified supporting result

For arbitrary finite lists, nonnegative integer weights and Boolean nested predicates, the file proves parent mass equals surviving mass plus exactly removed mass, and telescopes this equality over arbitrary depth. Common-denominator numerators specialize to the exact finite rational weighted survivor comparison. This is an exact finite identity without probabilistic parity assumptions. Earlier survivor-energy work informs the present note; the new focus is positive removal and telescoping rather than finite survivor exhaustion.

## Reproduction

`lean FiniteMass.lean` with Lean 4.19.0 (commit 6caaee842e94, import Std). The successful local compilation produced an olean and audited 2 theorem declarations. Exact compiler evidence: LEAN_AUDIT.txt. Source SHA-256: `058755aa8a93dc33797812d48bbdb7d9d84128fab475bd3d15d6b9d0754f3eef`. Audit SHA-256: `58f238900f753546a0fb16d129e62e801ba7c147bcea9ac19ec3a5cbf3ba204b`. Only standard kernel axioms occur. No sorryAx is present.

## Limitations and submission classification

Abel boundary identities, infinite hazard products and divergent cumulative hazard remain outside the verified source. One-step strict contraction is not claimed. This is a supporting research note under research/, for **manual research-note review** following the precedent of [merged research PR #251056](https://github.com/lefttosolve2/open-math-agents/pull/251056). It is not a submission of a registered proof or a registered reduction. No lease, official proof-checker verdict, solution, novelty determination or merge is claimed. The pinned target-platform Mathlib toolchain was not available locally; no official checker replay is claimed. No new problem proposal is made because the universal decay target is already related to the registered Collatz conjecture.

The newly prepared Lean source and this note are submitted under the repository's contribution license (Apache-2.0). The linked preprint remains under its own stated license.
