# W6-D1.R3.H5.R1 — component verification matrix

- Canonical scientific ID: W6-D1.R3.H5.R1.
- Exact statement: For normalized bounded-support exponential family F(a)=log ∫exp(a·x)dσ(x), D(p_a∥p_b)=F(b)−F(a)−∇F(a)·(b−a) ≤ (||b−a||²/2) M when ∇²F along a+t(b−a) has operator norm ≤M.
- Proof status: Analytic conditional reduction; no Lean declaration for Bregman remainder.
- Dependencies and open obligations: W6-D1.R3.H5.R1.H1: 0⪯∇²F(a)⪯min(1/4,1/||a||) I for normalized Haar SU(2) on S³, interpreting 1/4 at zero. H1 is an open formal proof obligation on this branch; no verified result.
- Original immutable paper commit: afb4f9136b8d118921e19eb6009a23d7a6d66c7e; original component PR https://github.com/ilakkmanoharan/YangMillsResearch/pull/60.
- Source: `companion/reduction-local.md`, SHA-256 `447dd5677c4040136b3757f37719ce0bcb0733563eb16e75fd4e07c7a3c670cb`.
- PDF: `pdf/reduction-local.pdf`, SHA-256 `35c2fc2adbca535c1de5b1203f069634fb8e3141d9adec92287e0504ae5d7e13`.
- Intended compiler: Lean 4.19.0 / Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Kernel not run; axiom verdict unobserved; no checker timestamp or receipt. No trusted included compiler or allowance available in this session. Full candidate source and tests are in the integration batch.
- Review scope: mathematical analytic candidate only; no independent peer review; physical Wilson uniform assumptions and continuum mass gap remain OPEN. No official exact target or receipt.
