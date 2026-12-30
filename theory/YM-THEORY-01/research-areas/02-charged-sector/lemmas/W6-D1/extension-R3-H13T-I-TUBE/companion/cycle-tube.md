# H13T-I-TUBE.R01.H01 — Gauge-fixed cycle tube and its exact Haar volume

Ilakkuvaselvi Manoharan • independent researcher, Naperville, Illinois, USA • ORCID 0009-0008-8073-5416
30 December 2026 | v0.1 | AI-assisted mathematical derivation and writing; independent human review not recorded.

## Abstract

We replace the all-link ball of H13T-I by a gauge-invariant tube defined on the cycle coordinates of a spanning-tree gauge. The tube has exact fixed-axis product Haar thickness of codimension two per cycle rather than codimension three per link. We also show why leaving two independent untwisted cycle holonomies entirely uncontrolled cannot guarantee this small tube.

## 1. Gauge and twist coordinates

Let Γ be the connected periodic spatial graph, with n vertices and E positively oriented links. Choose a rooted spanning tree T, and put r = E − n + 1. Each field can be uniquely transformed to tree links equal to identity with root gauge fixed. In this gauge the r remaining SU(2) variables q_j are based fundamental-cycle holonomies. The unused gauge coordinates and the r cycle variables have product normalized Haar distribution: successively change variables from tree edge variables to site transports, preserving Haar at each step, then multiply remaining edge variables on the left and right by these transports. Residual global conjugation acts simultaneously on all q_j.

A flat center twist s has signs ε_j ∈ {−1,+1} on the fundamental cycles; absorb its tree signs by a rooted center gauge transformation. Choose s with χ(s) = −1. For fixed imaginary unit quaternion k, conjugation C by k fixes the real and k coordinates of q = a+bi+cj+dk and negates its i,j coordinates.

## 2. R01.H01: cycle defect and volume

Define d_j(q) = ‖q_j − ε_j C(q_j)‖op. For ε_j = +1, d_j = 2√(b_j²+c_j²); for ε_j = −1, d_j = 2√(a_j²+d_j²). Subtract quaternion coordinates and use that the operator norm of a quaternion matrix equals its Euclidean norm. The gauge-invariant tube U_B consists of fields for which some global imaginary unit axis gives Σ_j d_j ≤ 2B. Existence of an axis is invariant under residual conjugation. It is a closed measurable event by compactness of the sphere of axes. For 0 < B ≤ 1 it contains the event Σ_j d_j(k)/2 ≤ B for the chosen fixed axis.

For normalized Haar quaternion (uniform on S³), the sum of squares of either coordinate pair is uniform on [0,1]. Use q = Z/‖Z‖ with four independent standard normal coordinates: the two squared pair lengths are independent exponential random variables with the same scale, and their ratio to their sum is uniform by the change of variables to total and ratio. Thus x_j=d_j(k)/2 has density 2x on [0,1], independently over r. Integrating the product density over the simplex Σ x_j ≤ B gives exactly

Haar(fixed-axis event) = 2ʳ B^(2r)/(2r)!.

Inductively integrate 2x times the formula for r−1 over [0,B]; the integral of x(B−x)^(2r−2) is B^(2r)/[(2r−1)(2r)]. This gives the formula, which is a lower bound, not equality, for the existential-axis tube. No physical typicality claim follows.

## 3. Local cylinder obstruction

If two independent untwisted (ε=+1) cycle coordinates are unconstrained, set their holonomies to i and j. For arbitrary imaginary unit axis u = (u₁,u₂,u₃), the two squared defects are 4(1−u₁²) and 4(1−u₂²), summing to at least 4 because u₁²+u₂²+u₃²=1. Nonnegative defects thus have sum at least 2. Such a field is outside U_B for every B<1; other independent residual coordinates can retain any prescribed cylinder values. This rules out that restricted kind of deterministic local cylinder implication; it does not disprove probabilistic localization under a correlated Gibbs law or other good-step events.

## 4. Verification and limitations

The exact finite quaternion formulas and two-axis squared obstruction have scoped Lean proofs in the separate P01 review component and integration packet at formal/CycleTube.lean; exact public audit job 163114880605 (run 52705509429). The SU(2) Haar integration, graph and gauge arguments are analytic and unformalized. Deterministic experiments/check.py is supplied in the R02 companion / integration packet; it checks rational formulas and simplex induction, not gauge-field data. This review-only R01 component contains the relevant editable manuscript and PDF; no broader Lean or physical claim.

Related work: H13T-I, YangMillsResearch PR 124, and H13T-H, PR 118, are the program predecessors. Standard maximal-tree gauge and Haar invariance are background, not novel independent results. The combined tube bound and cylinder limitation here are a finite-cutoff extension; novelty beyond this program has not been independently established.
