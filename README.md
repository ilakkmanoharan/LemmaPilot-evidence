# An Odd-Density Criterion for Collatz Convergence

Ilakkuvaselvi Manoharan · ORCID 0009-0008-8073-5416

This isolated branch is a standalone Palomar candidate. It does not change the default branch or the previously checked four-block package.

- [Source preprint v1](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence)
- [Pinned public Lean port](https://github.com/ilakkmanoharan/formal-papers-2026/blob/6660bed29885fac8fb03e5a9e1c2366d053a890c/other/manoharan-collatz-tail-density/Papers/manoharan_collatz_tail_density/TailDensity.lean)
- Challenge.lean states five results independently and contains intentional theorem placeholders.
- Solution.lean reproduces the public port with no proof placeholders.
- Comparator compares the five statement definitions and the five theorem signatures, allowing only the standard Lean axioms.

The main theorem is an equivalence between reaching 1 and the exact integer rational-margin predicate below 17/27. It does not establish the predicate for every seed, and does not prove the general Collatz conjecture. The real liminf equivalence is a paper-level interpretation rather than an additional compared theorem. The residual inequality is conditional. OpenAI Codex assisted the original development and this port.

Reproduce with `lake exe cache get`, `lake build`, `ruby scripts/validate-formalization.rb`, and `bash scripts/verify-comparator.sh` on Linux. The full official preflight and independent kernels must pass before requesting registration.
