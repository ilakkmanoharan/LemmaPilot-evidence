# H13T-H R2: Rank-sensitive posterior prefix odds from character bridges

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416 | 30 December 2026 UTC

AI-assisted finite analytic research; v0.1; CC BY 4.0 manuscript. No independent review or full Wilson formalization.

## Abstract

Given the actual neutral-fiber orbit decomposition in H13T-F and the character bridge majorants in R1, we sharpen the residual conditional budget by using only characters supported on revealed bits, instead of bounding all orbit ratios. This is an exact finite reduction, not a proof of cutoff-uniform bounds.

## R2.H1: conditional Fourier cancellation

For G=(Z/2)^r let χ_s(t)=(−1)^(s·t). At the fixed neutral fiber B=(x,y*) of H13T-F, positivity gives π_g(t|B)=k_m(x,R_(g+t)y*)/Σ_h k_m(x,R_h y*). Character inversion rewrites this as 2^(−r) Σ_s χ_s(g+t)u_s, where u_s=K_s,m/K0,m and u_0=1. R1 supplies absolute bounds b_s on u_s; no extra independence is assumed.

Reveal j−1 bits w. The two positive extension masses a,b have total a+b=2^(−(j−1))Σ_s χ_s(g+w)u_s over support in [j−1] (embed w with zeros elsewhere). Their difference is the same prefactor times the sum over support in [j] with j in the support. The cancellation follows because summing over any unrestricted bit sends its nontrivial sign to zero. Let A_j sum b_s over nonzero support in [j−1], C_j sum b_s over the second set. Hence a+b≥2^(−(j−1))(1−A_j), |a−b|≤2^(−(j−1)) C_j. The relative imbalance D_j≤C_j/(1−A_j) for A_j<1. In particular no character involving an unrevealed suffix enters either sum.

## R2.H2: exact residual cost and sharp binary case

Under M the next bit is fair, and the likelihood increments are 2a/(a+b), 2b/(a+b), i.e. 1±D_j in some order. The log-width is log((1+D_j)/(1−D_j)). Averaging the inverse increments then subtracting one gives (1/2)[1/(1+D_j)+1/(1−D_j)]−1=D_j²/(1−D_j²). The map D↦D²/(1−D²) is increasing on [0,1), so bounds d_j<1 control the conditional inverse moment and log-width. H13T-F's iteration with conditional Hoeffding gives log inverse p-moment ≤p(p+1)/8 Σ_j log²((1+d_j)/(1−d_j)) under deterministic width bounds.

If all |u_s| for s≠0 are at most δ, there are 2^(j−1)−1 nontrivial previous-prefix characters and 2^(j−1) next-bit characters. Thus D_j≤2^(j−1)δ/[1−(2^(j−1)−1)δ] when the denominator is positive. For rank one D=|u_1|≤ρ^m by R1, and the inverse excess is at most ρ^(2m)/(1−ρ^(2m)). One-state binary convolution with weights (K/(1+K),1/(1+K)) has Fourier mode ρ, exactly attaining ρ^m. This demonstrates sharpness in general finite equivariant kernels, not a Wilson counterexample.

## Verification and limitations

The file experiments/check.py exercises exact rational reversible finite kernels and every prefix, including explicit neutral bridge path sums. See evidence/check.json. The cross-multiplied algebraic helper WilsonBridge.prefix_contrast_scaled appears in formal/BridgeBudget.lean; the exact declaration passed audit https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52697439641/job/163088517132 (Lean 4.19.0, pinned Mathlib, only propext, Classical.choice, Quot.sound). It does not prove inversion, full disintegration, or the conditional moment theorem. The rank-sensitive bound reduces the physical problem to mode-specific neutral bridge damping; actual uniform control in cubic weak coupling or in different charged-reveal orders is open. No official target or publication acceptance is asserted.

## References

I. Manoharan, H13T-F https://github.com/ilakkmanoharan/YangMillsResearch/pull/111 and H13T-D https://github.com/ilakkmanoharan/YangMillsResearch/pull/105 (owner research dependencies). W. Hoeffding, Probability inequalities for sums of bounded random variables, JASA 58 (1963), 13–30, doi:10.1080/01621459.1963.10500830.


Related distinct preceding batch: H13T-G, https://github.com/ilakkmanoharan/YangMillsResearch/pull/115; current R1/R2 bridge route does not rely on the circle theorem.

Review component: https://github.com/ilakkmanoharan/YangMillsResearch/pull/117 . Integrate once via H13T-H parent (see its BATCH_REGISTRATION.json).
