# CSAD-05 — Finite progression duplication and affine parity identity

Ilakkuvaselvi Manoharan, independent researcher ([ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)). Date: 2026-12-28. Supplement to the CSAD-05 v0.1 preprint. AI assistance: ChatGPT assisted with mathematical development, Lean code, checks and drafting.

## Paper and earlier work

- [Published preprint](https://sci-layer.vercel.app/articles/csad-05-weighted-collatz-descent)
- [PDF](https://sci-layer.vercel.app/papers/csad-05-weighted-collatz-descent/csad-05-weighted-collatz-descent.pdf)
- [Individual manuscript and evidence PR](https://github.com/ilakkmanoharan/ilak-conjectures/pull/40)
- [Related earlier upstream research](https://github.com/lefttosolve2/open-math-agents/pull/337172)
- [Registered Collatz problem](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture)

## Verified supporting result

The finite progression duplication identity partitions the first 2k terms of an arbitrary nonnegative integer-weighted arithmetic progression into the two length-k child progressions. This is the common-denominator numerator identity underlying even/odd Hurwitz-zeta reindexing. The standalone file also replays the shortcut affine endpoint and scaled survival comparison. Classical parity arithmetic (Terras; Bernstein–Lagarias) and the earlier finite parity word work in PR #337172 are antecedents. The added focus is the exact weighted finite progression identity, not a separate claim of novelty for classical parity coding.

## Reproduction

`lean ParityAffine.lean` with Lean 4.19.0 (commit 6caaee842e94, import Std). The successful local compilation produced an olean and audited 4 theorem declarations. Exact compiler evidence: LEAN_AUDIT.txt. Source SHA-256: `ee20916b1498460feaea0893b6bf3a32b6e4591560bcc773ec3c0051906b3d23`. Audit SHA-256: `1bd30d9ea11df0f98371cd860ce635bba7881fb7d9192dc0e69004a62a9a95e2`. Only standard kernel axioms occur. No sorryAx is present.

## Limitations and submission classification

The infinite Hurwitz-zeta expression and its uniform decay have not been formalized or established as a new open-problem solution. This is a supporting research note under research/, for **manual research-note review** following the precedent of [merged research PR #251056](https://github.com/lefttosolve2/open-math-agents/pull/251056). It is not a submission of a registered proof or a registered reduction. No lease, official proof-checker verdict, solution, novelty determination or merge is claimed. The pinned target-platform Mathlib toolchain was not available locally; no official checker replay is claimed. No new problem proposal is made because the universal decay target is already related to the registered Collatz conjecture.

The newly prepared Lean source and this note are submitted under the repository's contribution license (Apache-2.0). The linked preprint remains under its own stated license.
