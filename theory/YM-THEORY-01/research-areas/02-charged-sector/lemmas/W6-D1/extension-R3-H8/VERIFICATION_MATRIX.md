# W6-D1.R3.H8 verification matrix

This batch is conditional analytic, not a formal proof or official checker verdict. Source/PDF hashes in MANIFEST.json and packet SHA256SUMS; exact predecessor and component heads in BATCH_REGISTRATION.json.

| Claim/declaration | Dependencies and statement | Evidence/status |
|---|---|---|
| W6-D1.R3.H8.R1 | H7, shared finite signed Wilson specification, nondegenerate links, 0 <= beta < 1/18; finite-time mismatch supersolution | companion/coupling-VERIFICATION.md; analytic, no kernel |
| W6-D1.R3.H8.R1.H1 | R1 + H7, Haar tilt Hessian <= I, entropy chain + data processing; observed marginal KL <= 12 beta sum_A d_i, full/graph-distance bounds | companion/entropy-VERIFICATION.md; conditional analytic, full formalization open |
| WilsonScreen.affected_square_le | real m,d; 0 <= m <= d; m² <= dm | scalar candidate, unexecuted |
| WilsonScreen.observed_cost_le | Finset, pointwise inequality; sum cost bound | scalar candidate, unexecuted |

Formal source SHA256 2c845a4e3c2b68c89c0bc2e82c8bc019b2eaac97c433b7b368cea98c1d8a58bf. Pinned Lean/Mathlib and exact reproduction in evidence/CHECKER_STATUS.md. Axiom verdict unobserved; neither candidate constitutes H1. Synthetic result (4800 finite binary-analogue inequalities passed; 64 configurations, 1024 states per paired law; numerical tolerance 2e-12): evidence/binary_screen.json. Not physical data or proof of continuum scaling.
