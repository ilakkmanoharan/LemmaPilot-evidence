# CSAD-12 — Finite weighted layer-cake identity and descent criterion

Ilakkuvaselvi Manoharan, independent researcher ([ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)). Date: 2026-12-28. Supplement to the CSAD-12 v0.1 preprint. AI assistance: ChatGPT assisted with mathematical development, Lean code, checks and drafting.

## Paper and earlier work

- [Published preprint](https://sci-layer.vercel.app/articles/csad-12-weighted-collatz-descent)
- [PDF](https://sci-layer.vercel.app/papers/csad-12-weighted-collatz-descent/csad-12-weighted-collatz-descent.pdf)
- [Individual manuscript and evidence PR](https://github.com/ilakkmanoharan/ilak-conjectures/pull/43)
- [Related earlier upstream research](https://github.com/lefttosolve2/open-math-agents/pull/289150)
- [Registered Collatz problem](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture)

## Verified supporting result

For a finite list of seeds, integer numerator weights, and truncated first-descent time, the kernel checks the finite weighted layer-cake identity by summing the stage masses. A persistent seed has truncated time K at every horizon K. Positive weight and a time-uniform rational moment bound exclude persistence, and strong induction gives conditional Collatz convergence. The earlier survivor-energy research is explicitly credited; this is a finite first-moment extension, not a duplicate proof of survivor exhaustion.

## Reproduction

`lean FiniteMoment.lean` with Lean 4.19.0 (commit 6caaee842e94, import Std). The successful local compilation produced an olean and audited 9 theorem declarations. Exact compiler evidence: LEAN_AUDIT.txt. Source SHA-256: `a083e51430ff3c279c106655f613c2f76fe2993941ccdf264a9db061d3b69fc6`. Audit SHA-256: `412ae86b91966781ddf1c2e512056e992f2a140f2979e5325e9f9fb00c8e49cc`. Only standard kernel axioms occur. No sorryAx is present.

## Limitations and submission classification

The infinite positive moment, the real-valued infinite-series/Tonelli theorem and unconditional polynomial decay are open or unformalized. The hypotheses remain unproved. This is a supporting research note under research/, for **manual research-note review** following the precedent of [merged research PR #251056](https://github.com/lefttosolve2/open-math-agents/pull/251056). It is not a submission of a registered proof or a registered reduction. No lease, official proof-checker verdict, solution, novelty determination or merge is claimed. The pinned target-platform Mathlib toolchain was not available locally; no official checker replay is claimed. No new problem proposal is made because the universal decay target is already related to the registered Collatz conjecture.

The newly prepared Lean source and this note are submitted under the repository's contribution license (Apache-2.0). The linked preprint remains under its own stated license.
