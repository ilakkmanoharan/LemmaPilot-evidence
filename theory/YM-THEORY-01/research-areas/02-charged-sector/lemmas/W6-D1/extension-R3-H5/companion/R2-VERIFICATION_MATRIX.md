# W6-D1.R3.H5.R2 — component verification matrix

- Canonical scientific ID: W6-D1.R3.H5.R2.
- Exact statement: For fixed-rest signed SU(2) staples v_i,w_i∈S³, S=Σ||v_i−w_i||≤2k; parameter mismatch ||βΣ(v_i−w_i)||≤βS. For segment radius ≥cβ, β,c>0, D(p_a∥p_b)≤β S²/(2c); otherwise ≤β²S²/8.
- Proof status: Analytic conditional fixed-rest reduction. Candidate `WilsonCurvatureBudget.bad_staple_cost` encodes only the scalar global bound assuming S≤2k and nonnegativity; unexecuted.
- Dependencies and open obligations: Depends on R1.H1. Model signed quaternion geometry and actual full-complement Wilson heat-bath kernels in Lean; physical path factorization remains open.
- Original immutable paper commit: f03ad95d07952ae6d0bedbd9ba562554e75b9782; original component PR https://github.com/ilakkmanoharan/YangMillsResearch/pull/62.
- Source: `companion/reduction-staple.md`, SHA-256 `ee5198f577e326179e60f1b58a9111d038d1fc2144ea1c94331e3e994c7ca780`.
- PDF: `pdf/reduction-staple.pdf`, SHA-256 `59520e4e2f089dfcb8a8becd079a59bd7b6d18827c4bcfa9020cd67b5f6312d6`.
- Intended compiler: Lean 4.19.0 / Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Kernel not run; axiom verdict unobserved; no checker timestamp or receipt. No trusted included compiler or allowance available in this session. Full candidate source and tests are in the integration batch.
- Review scope: mathematical analytic candidate only; no independent peer review; physical Wilson uniform assumptions and continuum mass gap remain OPEN. No official exact target or receipt.
