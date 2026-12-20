# Supporting arithmetic for the Hilbert Collatz-type map

Ilakkuvaselvi Manoharan · ORCID 0009-0008-8073-5416

This isolated branch is a standalone Palomar candidate for the supporting arithmetic only. It does not change the default branch or the other Palomar packages.

- [Source preprint v1](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)
- [Pinned public Lean port](https://github.com/ilakkmanoharan/formal-papers-2026/blob/b33e89ea4171ef520d28eb32b3bd4dd1a773b608/other/manoharan-hilbert-affine-rigidity/Papers/manoharan_hilbert_affine_rigidity/HilbertArithmetic.lean)
- Challenge.lean states six exact arithmetic results and contains intentional theorem placeholders.
- Solution.lean reproduces the public Lean port.
- Comparator compares the six theorem statements; no paper-local definitions occur in their statement types.

This package does not claim to prove the full Hilbert cycle-entry conjecture or the infinite-orbit and subset-sum deductions of the source paper. It proves explicit finite and conditional statements, including gap divisibility and a finite seed bound. OpenAI Codex assisted with development and packaging.

Reproduce with `lake exe cache get`, `lake build`, `ruby scripts/validate-formalization.rb`, and `bash scripts/verify-comparator.sh`. Submit only after the full preflight and independent kernels pass.
