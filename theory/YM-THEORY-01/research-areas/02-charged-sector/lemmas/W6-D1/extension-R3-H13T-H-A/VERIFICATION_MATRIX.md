# Exact status matrix
| ID | Full analytic status | Lean declaration(s) | Exact verification |
|---|---|---|---|
| R1.H1 | Finite analytic under stationary Wilson and flat twist assumptions | WilsonSeparatedResponse.response_square, response_sum | Passed scoped algebra only |
| R2.H1 | Finite analytic for 18 beta<1 | WilsonSeparatedResponse.row_majorant | Passed scoped row arithmetic only |
| R2.H2 | Strong-coupling restricted; physical running-coupling bound OPEN | None for physical estimate | Not proved/formalized |
| R3.H1 | Conditional on independent uniform W6-E1 and overlap | WilsonSeparatedResponse.overlap_gap_mono | Passed scoped scalar monotonicity only |
Audit job: https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52701337249/job/163101224553 . Exact four declarations; only standard axioms. See evidence/KERNEL_RECEIPT.json.
