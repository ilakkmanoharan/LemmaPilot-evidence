# Arithmetic progression rigidity for four expanding Collatz blocks

Ilakkuvaselvi Manoharan · ORCID 0009-0008-8073-5416

This isolated branch is a standalone Palomar candidate. It does not replace or modify the default branch of LemmaPilot-evidence.

- [Source preprint](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) ([version DOI](https://doi.org/10.5281/zenodo.25139713))
- [Existing Formal Papers PR #61](https://github.com/google-deepmind/formal-papers-2026/pull/61)
- Challenge.lean states four results separately from the proof.
- Solution.lean reproduces the already-public proved Lean module.
- Comparator configuration compares all five statement definitions as well as four theorem signatures, and permits only standard Lean axioms.
- The Challenge's deliberate `sorry` holes are not part of the Solution.

The progression-count formula, single-survivor question, and Collatz itself are not claimed proved. OpenAI Codex assisted the original development and the present package. The original Lean proof was checked in its Formal Papers environment; a separate Palomar verification of this new layout remains pending.

Reproduce with `lake exe cache get`, `lake build`, `ruby scripts/validate-formalization.rb`, and `bash scripts/verify-comparator.sh` on Linux. The latter invokes the toolchain's bundled independent proof checkers.

After the checks pass, submit the exact public commit at https://submit.palomar-registry.org/.
