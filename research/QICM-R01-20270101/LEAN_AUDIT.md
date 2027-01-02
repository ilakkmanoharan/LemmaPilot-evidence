# Exact verification

- Lean: 4.33.1 (819816b2e0a3bf405af45ae5c7af2491d8f5bee6).
- Mathlib: tag v4.33.1, commit 0df444a360eaa60ab8c11dca51a86af692955474.
- Actual command: in pinned Mathlib checkout, `lake env lean /path/to/CoherenceComplex.lean`.
- Exit 0 and all six `#print axioms` outputs in LeanAudit.log. Dependencies limited to propext, Classical.choice, Quot.sound. No sorryAx/admit/custom axioms.
- Exact scope: finite algebra/complex-coordinate/moment statements only. See HYPOTHESES.md; no end-to-end trace norm formalization, Wilson-transport or continuum claim.

Reproduction: obtain Lean and Mathlib pins from their official repositories, fetch matching Mathlib caches or build included dependencies, then run the command and compare SHA256SUMS and axiom output. This used an interactive local runner, not a scheduled writer and not private paid CI.

## Subsequent verification attempt — 2027-01-01 CST
Two existing GitHub Codespaces were attempted, including the alternate BSD Lean verification workspace. Both failed to start the VS Code remote server due to low disk space; no terminal or new Lean run was obtained. The exact Lean and PDF bytes are unchanged from the successful local interactive verification. Do not describe this as a fresh Codespaces verification.
