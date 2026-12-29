# W6-D1.R3.H8.R1.H1 verification record

Conditional analytic H1 paper source SHA256 6b1e93c17cd40b604496e9a4b9acfffcebe65ce967274aa71f023ad37b5ab194; PDF 492d2f89f252862ad9f2943ef6fc9d1c559f697735b586b12480e8d4e811d4da. Depends on R1 and H7 common-prefix mixture inequality; same finite signed nondegenerate SU(2) independent links, beta in [0,1/18). Exact whole-field/distance result is analytic only; no official target or full theorem Lean source.

| Declaration | Scope and assumptions | Exact status |
|---|---|---|
| WilsonScreen.affected_square_le | real m,d, 0 <= m <= d; m² <= dm | candidate; unexecuted |
| WilsonScreen.observed_cost_le | Finset, assumed pointwise cost envelope | candidate; unexecuted |

Both exact formal/ScreenBudget.lean SHA256 2c845a4e3c2b68c89c0bc2e82c8bc019b2eaac97c433b7b368cea98c1d8a58bf; Lean v4.19.0, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. No axiom output. Reproduction: from packet root, lake update; lake exe cache get; lake env lean formal/ScreenBudget.lean. No trusted installed runner in this run; no paid dispatch. Exact source commit is H1 component head in integration registration. Synthetic experiment: python experiments/binary_screen.py; 384 observed, 3968 conditional, 64 full and 384 distance floating-point assertions passed (4800 total, 1024 states per law); SHA256 evidence f553e73fb557b0dfe2a1bbed1c1eabf7df5da5d7aadf64a60e457513ad5270b0. Binary analogue, not SU(2) kernel or experiment.
