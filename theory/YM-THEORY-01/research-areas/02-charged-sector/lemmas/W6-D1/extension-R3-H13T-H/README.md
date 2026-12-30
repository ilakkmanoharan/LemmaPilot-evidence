# W6-D1.R3.H13T-H — neutral bridge damping

Finite analytic improvement of H13T-F and H13T-D. Parent paper: manuscript.md / pdf/manuscript.pdf. R1 and R2 component papers are in companion/. The components are review-only; integrate once through the parent batch after the open predecessor #115 (which is based on #111) and genuine review/check gates.

Reproduce exact rational synthetic regression: python3 experiments/check.py, compare to evidence/check.json. Run exact pinned formal check from formal/: sha256sum -c SHA256SUMS; lake update; lake exe cache get; lake env lean BridgeBudget.lean. Existing public standard-runner audit succeeded: https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52697439641/job/163088517132. No need to rerun unchanged bytes. Three algebraic helpers only; actual full group/bridge and Haar proof not formalized.

The quantitative physical weak-coupling posterior bound, other reveal orders, and the continuum mass gap remain open. No official registered target or upstream receipt. See HYPOTHESES.md, VERIFICATION_MATRIX.md, PUBLICATION_RECEIPTS.md, BATCH_REGISTRATION.json and SHA256SUMS.
