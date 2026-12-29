# Stable scientific identity and dependency graph

- **W6-D1.R3.H5.R1**: if the largest eigenvalue of log-normalizer Hessian is bounded along the entire straight parameter segment, the exact Bregman remainder gives the integral curvature entropy bound. General analytic reduction, depending on the finite exponential-family setup.
- **W6-D1.R3.H5.R1.H1**: for normalized Haar SU(2) exponential family, the Hessian is PSD with operator bound min(1/4,1/|a|), interpreted as 1/4 at zero; the global KL coefficient 1/8 is sharp. Analytic proof in companion/curvature.md, no full Lean encoding/check.
- **W6-D1.R3.H5.R2**: under R1.H1, signed three-link staples give local good/bad cost with segment condition G; norm difference is at most beta times S, the sum of signed staple distances. Analytic proof, conditional on fixed-rest kernel definition.
- **W6-D1.R3.H5.R2.H1**: for finite common identical-history paths with actual fixed-rest conditional factors, shared physical endpoint map, initial and residual KL, positive beta and c, endpoint KL is at most I+R+beta/(2c) E sum S_j^2 1_G + beta^2 k^2/2 sum P(G_j^c). If J<=B/ell, S<=C ell on G, sum P(G^c)<=K/beta^2, the step budget <= BC^2 ell beta/(2c)+k^2 K/2. Analytic conditional implication; actual physical assumptions OPEN.

No hypothesis is labeled kernel-verified. R1.H1 has an analytic proof, not a full Lean proof. R2.H1 is conditional, not a physical uniform estimate or mass-gap proof.
