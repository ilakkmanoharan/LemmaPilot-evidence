# Lean verification

- Exact executable: Lean 4.19.0, release commit 6caaee842e94, x86_64 Linux.
- Run: lean lean/SRCM.lean; all 19 theorem declarations compiled, with explicit #print axioms for each.
- Allowed dependencies observed: propext, Quot.sound; remaining declarations report no axioms. No custom axioms, sorry/admit, or native_decide in the Lean file.
- Initial run succeeded with one unused-variable warning; corrected fair binary weight definition and reran cleanly. See evidence/lean-first-run.txt and evidence/lean-axioms.txt.
- Analytical entropy formula, quantum channel trace identities, and statistical bound are documented separately as analytical results, not formalized as full real or complex operator theories.
- Tests: one Python regression test exercises 1839 exact finite cases. No measurement data. No independent human review.
- Source and log checksums: SHA256SUMS. GitHub commit linkage belongs to the publication receipts; do not fabricate commit IDs or CI status.
