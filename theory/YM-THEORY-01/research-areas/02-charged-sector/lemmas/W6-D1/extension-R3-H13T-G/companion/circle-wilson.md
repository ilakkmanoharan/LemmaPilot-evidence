---
title: "Actual SU(2) Wilson posterior screening on a spatial circle"
author: "Ilakkuvaselvi Manoharan — Independent researcher; ORCID 0009-0008-8073-5416; AI-assisted research"
---

## R3.H1 (G2). Actual lower-dimensional Wilson model

Consider a finite periodic one-dimensional spatial lattice with N>=1 independent SU(2) spatial links on a circle, b>=1 time steps and beta>=0. There are no spatial plaquettes, and every temporal plaquette is weighted by exp(beta Re Tr(U)/2). This is the genuine 1+1 dimensional Wilson gauge transfer model, NOT the interacting three-dimensional spatial lattice. The spatial gauge quotient is the conjugacy class of the total holonomy x_1 ... x_N. Haar product measure projects to Haar class measure.

Let f_beta(z)=exp(beta Re Tr(z)/2)/Z_beta on SU(2). Integrating the temporal site links is exactly product central convolution followed by spatial gauge averaging: for a gauge-invariant test function, changing y by the temporal-link gauge transformation absorbs every temporal site link into the Haar spatial integration. Hence the transfer maps constants to constants after scalar normalization Z_beta^N, and the positive stationary ground state is constant. The one-step quotient transition has the following exact character eigenfunctions. For each irreducible representation indexed by n>=0 (dimension n+1), Schur's lemma gives integral D_n(z) f_beta(z) dz = lambda_n I. Taking traces and the Haar class angle theta with density (2/pi) sin squared theta gives

$$\lambda_n=\frac{1}{n+1}\int\chi_n(z) f_\beta(z)\,dz=\frac{I_{n+1}(\beta)}{I_1(\beta)}.$$

Here chi_n(theta)=sin((n+1)theta)/sin theta, and I_n is the modified Bessel function of the first kind. The equality follows from the cosine integral for integer I_n and the recurrence I_n-I_(n+2)=2(n+1) I_(n+1)/beta. For beta=0 the nonconstant eigenvalues are zero. The transition multiplies each link by an independent central increment. Integrating its representation matrix successively yields lambda_n^N times the trace of the original total holonomy. Character orthonormality and completeness on class functions give the b-step density with respect to invariant Haar class measure,

$$k_b(x,y)=1+\sum_{n\geq1}\lambda_n^{Nb}\chi_n(x)\chi_n(y).$$

The center twist negates the holonomy. These are exact Haar integrations, not a center-valued approximation.

## R3.H2. Uniform explicit estimate and weak-coupling scaling

For beta>0, the Turan inequality I_n squared>I_(n-1) I_(n+1) (n>=1) gives nonincreasing consecutive positive ratios and hence lambda_n <= lambda_1^n. For the fundamental eigenvalue lambda_1=E_f cos theta, integrate the derivative of sin cubed theta times exp(beta cos theta) over [0,pi]. Its boundary terms vanish, so beta E_f sin squared theta=3 lambda_1. Since 1-cos theta >= sin squared theta/2, we get

$$\lambda_1\leq\frac{2\beta}{2\beta+3}.$$

Put r=(2 beta/(2 beta+3))^(Nb). The character bound |chi_n|<=n+1 gives an absolutely uniformly convergent expansion and

$$|k_b-1|\leq\sum_{n=1}^\infty(n+1)^2r^n=\frac{1+r}{(1-r)^3}-1=:\eta(r).$$

Whenever r<=1/16, eta<=eta(1/16)=977/3375<1/2. (The exact fraction follows by rational substitution.) Thus for every endpoint, the ratio of the two winding weights is bounded by (1+eta)/(1-eta). The neutral fiber posterior has

$$D(B)\leq\log\frac{1+\eta}{1-\eta}<\log 3.$$

In particular common overlap is at least 1/3, and E exp(pD) <=3^p at every p>0. Markov gives P(D>s)<=3^q exp(-qs) for every q>0, independent of N,b,beta within this regime. The condition is exactly Nb log(1+3/(2 beta)) >= log 16. For beta(a)=O(log(1/a)), b(a)=ceil(t/a), fixed positive t, N>=1, the left side diverges as a tends to zero. The same holds when N grows as L/a. This is a genuine restricted running-coupling theorem, not just a range estimate on a cut. More generally it holds if Nb/beta tends to infinity. If the regime holds only for small a, the uniform bound is for that small-cutoff range; finitely many additional cutoff values can be checked separately.

## R3.H3. Why the proof does not extend automatically

On a 3D spatial lattice, spatial Wilson plaquette weights do not vanish; they modify the ground state and couple link increments. The product convolution and exact characters of one holonomy no longer diagonalize the physical transfer kernel. There is no bound here on the full interacting spectrum or on all winding-bit posteriors in 3+1 dimensions. The physical projected-covariance estimate in R2 is open for those lattices. The circle identity is a solvable benchmark for any method attempting that extension, not evidence of a four-dimensional continuum mass gap.

## Evidence and references

The experiment evaluates actual SU(2) character coefficients using modified Bessel functions and the finite character sum, with a geometric tail majorant (floating diagnostics, not interval arithmetic); it separately checks exact rational geometric and overlap bounds. Analytic proof above relies on known representation orthogonality and special-function identities, not the numerics. No full Lean formalization of SU(2) Haar, Peter-Weyl or the Bessel inequality is claimed.

Wilson (1974), [DOI](https://doi.org/10.1103/PhysRevD.10.2445); NIST DLMF [10.29](https://dlmf.nist.gov/10.29), [10.32](https://dlmf.nist.gov/10.32); A. Baricz, Turan type inequalities for modified Bessel functions, Bull. Aust. Math. Soc. 82 (2010), 254-264, [DOI](https://doi.org/10.1017/S000497271000002X). Related explicit Turan inequality in Baricz et al. [arXiv:1511.06082](https://arxiv.org/abs/1511.06082). Standard character expansion background; no claim of literature-wide novelty. AI-assisted derivation and writing; independent review not recorded.
