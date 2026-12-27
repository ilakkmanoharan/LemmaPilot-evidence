# Lean verification — CCGV-11A

**VERIFIED: restricted exact integer support only.** Two supporting declarations in lean/Support.lean compiled and were axiom-audited with pinned Lean 4.33.1, compiler commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6. Both reports list only propext and Quot.sound. No sorry/admit/unjustified axiom in checked support. The continuum derivation, EYM equations and exponential identifiability are NOT kernel-verified.

- Source SHA-256: `82a09becf93bbff295f48e6b0920e528326dcc58a4b7b883606ec8920a97ef06`
- Checked Git commit: https://github.com/ilakkmanoharan/LemmaPilot/commit/a83beb4d78a3210d7e439576daf154d301307d64
- Action: https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/52186461030 (job 161375852287, conclusion success).
- Eight regression unit tests passed; the four synthetic experiment reruns passed. Exact filtered lines in evidence/lean-audit.log; full log available at the pinned job.
- Timestamp from CI: 2026-12-27T23:14 UTC.

The paper remains its frozen pre-CI v0.2 rendering; this audit is the authoritative verification update.
