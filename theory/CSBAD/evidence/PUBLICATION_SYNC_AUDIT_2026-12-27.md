# CSBAD publication synchronization audit — 2026-12-27

Scope: publication receipts only; not a new theorem verification or independent scientific peer review.

## Public venue verification
- alphaXiv v1 live preprint: https://www.alphaxiv.org/abs/2612.computational-spacetime-biological-dynamics
- SciLayer live preprint: https://sci-layer.vercel.app/articles/computational-spacetime-biological-dynamics
- SciLayer deployment source commit: `7782c5c5deacfe771b41fea1ea0aa7973b06b2ed`, canonical PDF and ZIP blob matching checked. Live links observed.
- ORCID public work listing: https://orcid.org/0009-0008-8073-5416
- Google Scholar entry read back: https://scholar.google.com/citations?user=15tm5G8AAAAJ . Email verification warning present; no indexing asserted.
- Zenodo publication pending human-conducted research eligibility documentation. No DOI registered.
- Other venue statuses: see the canonical register.

## Receipt synchronization
All six applicable primary repository register files read back from exact updated commit SHA; content and blob matches passed. Public repositories:
- ilak-conjectures: source commit `48bec09990935d199592a38e53834bcc54e7ab8c`, register blob `36ac28ca882485dc764714162e08c63bc386147c`; exact-content read-back PASS.
- lemmalib: source commit `9acbf2f15ea0609c685117616d0e05821c2fea96`, register blob `36ac28ca882485dc764714162e08c63bc386147c`; exact-content read-back PASS.
- LemmaPilot-evidence: source commit `30f44d5248779c2a0f6505b8a2ec2e7002be18e3`, register blob `36ac28ca882485dc764714162e08c63bc386147c`; exact-content read-back PASS.
Three restricted archive repositories also passed exact read-back; private provenance is not publicized.

All three backup repositories returned the exact register blobs when fetched using their corresponding new source commit hashes. Result: 3/3 exact commit and blob matches. No forced mirror writes required.

## PR and CI
- https://github.com/ilakkmanoharan/lemmalib/pull/35: updated body read back, open draft, not merged; new receipt head `9acbf2f15ea0609c685117616d0e05821c2fea96`.
- Restricted mathematics-physics PR: updated body read back, open draft, not merged.
- GitHub Actions pull-request workflow lookup on both new heads returned no runs. Hosted CI not established. The existing local verification results and timestamps are preserved in the immutable CSBAD v1.0 packet.
- No upstream accepted or merged contribution claimed.
