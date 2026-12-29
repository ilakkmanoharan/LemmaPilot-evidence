# W6-D1.R3.H6.R1.H1 per-hypothesis verification

Statement: for fixed direction normalized Haar SU(2) conditional and r>0, 0 <= psi''(r) <= min(1,15/(4 r²)); for positive r,s the radial Bregman cost <= min((s-r)²/2,(15/4)(s/r-1-log(s/r))). At zero radii use the uniform quadratic bound.
Dependencies: sphere-coordinate law, Gamma(shape 3/2,rate r), bounded coordinate differentiation; H4 #59 and H5 #64. Analytic proof in radial.md. No Lean kernel verification of this exact statement.
Supporting candidate WilsonAdaptiveRadial.adaptive_radial: combines two assumed upper bounds; not a proof of Haar/Gamma. WilsonAdaptiveRadial.adaptive_total: conditional addition, not physical path KL. Both UNEXECUTED; no axiom result. Pinned Lean v4.19.0/Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; reproduce using commands in evidence/CHECKER_STATUS.md.
Synthetic local execution: 3 passed, 15 radii, 225 ordered pairs on exact source bytes; immutable source commit a411cac9a836db9cf4f12b8fc2651a675873af01 contains those bytes (tests were executed locally, not a hosted check). Actual physical hypotheses OPEN.

Exact SHA256:
- `companion/radial.md`: `0ee03f89998c99c0a80e0a4e3c1619edfb6697f48fd2058a85b4d03a6fa43923`
- `pdf/radial.pdf`: `d6cd62a1f1086c936ae22941fb9747868e5fee2514ba0daf46e403ea50a4765f`
- `formal/RadiusBudget.lean`: `8eebb64af1c0a85dc1a8cb13b89c215ea3bcf80e4ccd630840c0ea9bc75db583`
- `formal/lakefile.toml`: `946b19de4ae8d04d7cd496c14a1d1bab87ef64d16b82fc448b0f8fa900dce51f`
- `formal/lean-toolchain`: `55e97be96000b5e9e290c9e74482e5e317861499a5540353ce845471bded8cea`
- `experiments/radial.py`: `123cc6e8a8a19688475a8fa9845dce20f4c266ab898445c2e4b98d97b68babb7`
- `tests/test_radial.py`: `61645bdf36f014e6d0252339fa4de7e3914a7190a1c89bc548c9b451ae8c17a1`
- `evidence/synthetic.json`: `f7c358f8ab6120237e0e978383e9e5392886bb61c2b97161b56caac3ea5dcb1f`
- `evidence/CHECKER_STATUS.md`: `8bc7a886be9e6224b89c534421e2978719f08d4926f3a4e5ead2c7b06ed9df42`
