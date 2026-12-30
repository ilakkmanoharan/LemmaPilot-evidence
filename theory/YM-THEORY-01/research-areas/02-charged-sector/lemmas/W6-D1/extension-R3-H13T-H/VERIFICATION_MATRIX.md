# H13T-H exact verification matrix

Source formal/BridgeBudget.lean, SHA256 a33acf9b1521925cabef0103dfeb00472bda565d28e8d1ee1d1e481a89cb98dd; audit commit d96bfe9917301865a7cf40483d36ce02352f5a66, Lean 4.19.0 (6caaee842e94), Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, actual public exact audit job https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52697439641/job/163088517132. Actual allowed axioms for each scoped declaration are propext, Classical.choice, Quot.sound. All three checks passed, no sorry/admit. receipt evidence/KERNEL_RECEIPT.json.

| ID | Precise scope / declaration | Status |
|---|---|---|
| R1.H1 | Kχ,m=Kχ,1^{*m}; analytic symmetry/projection integral | full Lean open; no axiom verdict for whole claim |
| R1.H2 | (K+1)|a-b|≤(K-1)(a+b) from paired comparisons; WilsonBridge.pair_contrast_scaled | scoped exact algebraic pass |
| R1.H2 | |xy|≤(cd)(uv) from |x|≤cu, |y|≤dv, c,u≥0; WilsonBridge.product_majorant | scoped exact algebraic pass |
| R1.H2 | bridge product/tail, actual integration and uniform physical estimates | analytic finite reduction; full Lean/physical open |
| R2.H1 | (1-theta)|n|≤eta*d under numerator/denominator premises; WilsonBridge.prefix_contrast_scaled | scoped exact algebraic pass |
| R2.H1 | Fourier inversion, prefix conditioning and cutoff-uniform bounds | full Lean open |
| R2.H2 | fair conditional inverse moment/log width and rank-one result; prior H13T-F scalar helper accepted at job 163060698831 | analytic from premises; full Lean open |

Synthetic exact regression: 24 rational kernels; 4032 character entries, 3168 bridge and tail comparisons, 3168 posterior prefix checks, 7 sharp powers. Not Haar/physical experiment. Full theorem and continuum not verified. Exact files, hashes and reproduction in packet and receipt.
