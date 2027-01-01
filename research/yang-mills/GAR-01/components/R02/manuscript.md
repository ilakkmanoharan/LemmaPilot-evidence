---
title: "A common-support thinned coupling of Wilson link conditionals"
author: "Ilakkuvaselvi Manoharan; AI-assisted mathematical draft"
date: "31 December 2026 | GAR-01.R02 | v0.1"
---
# Abstract
A rho-thinned common component supplies exact finite Wilson heat-bath marginals and a positive common joint density on a fixed marked sample space. The resulting pairwise likelihood envelope follows from two marginal envelopes. This is a specified coupling, not a statement about a pre-existing coupling.
# Exact pair law
For strictly positive normalized f,g on Haar H, choose 0<ρ<1, d=1−ρ, c=ρ min(f,g), a=1−∫c. The match-tag submeasure cH is supported on a common value; the residual-tag submeasure has product density (f−c)(g−c)/a. Its mass is a, so the whole law is normalized. Marginal f follows by integrating g−c (mass a), then adding c; similarly g. Both tags have positive densities relative to H and H⊗H. In the fixed common tree gauge this is measurable and equivariant under a shared frame change.
# Pairwise likelihood proof
Compare histories z,w, with M_f=∫f_z²/f_w and M_g=∫g_z²/g_w. Split on which denominator is smallest: min(f_z,g_z)²/min(f_w,g_w)≤f_z²/f_w+g_z²/g_w. Thus the match-tag term is at most ρ(M_f+M_g). On the residual tag, pointwise d f≤f−c≤f, d≤a≤1; the two residual products Q_z,Q_w satisfy Q_z≤(f_z⊗g_z)/d and Q_w≥d²(f_w⊗g_w). Integrating yields
$$1+χ²(K_z‖K_w)≤ρ(M_f+M_g)+d⁻⁴M_fM_g.$$
For the normalized failure law each density is between d times and d⁻¹ times its original marginal; hence its pair comparison is at most d⁻⁶ M_f M_g. This avoids the support zeros of maximal coupling. At f=g the residual probability is d>0. The natural cap-shell budget from RLB-01 applies to each appropriate marginal and can be multiplied over a bounded common-prefix scan. The actual all-prefix shell is open.
# Formalization
Four scalar candidates in the integrated Lean file certify the residual bounds, normalization, diagonal minimum ratio, and the off-diagonal square comparison. The integral comparison is analytic. Actual kernel receipts are recorded separately; no broader statement promoted.
# References
Wilson, Phys. Rev. D 10 (1974) 2445-2459; Kennedy and Pendleton, Phys. Lett. B 156 (1985) 393-399; RLB-01 #159; GAR-01 parent.
