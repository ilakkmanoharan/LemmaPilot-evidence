---
title: "Exact angular and radial KL costs for a single SU(2) staple conditional"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
---
**W6-D1.R3.H4.R1.H1.** Modular local theorem and proof of W6-D1.R3.H4-v0.1. Finite conditional result; not a continuum claim.

## Statement and setup

For a finite SU(2) Wilson model condition on every link other than one selected link, assuming each incident plaquette uses that link once. For a unit quaternion $x$ associated with the link, multiplication and conjugation give $\operatorname{Re}\operatorname{Tr}(UV_i)/2=x\cdot v_i$, with an oriented unit vector $v_i$. Add the adjacent terms of the Wilson action; every other term is constant. Apart from normalization the conditional density is $e^{a\cdot x}$ for $a=\beta\sum_i v_i$. Haar measure is the normalized sphere measure (left and right multiplication are orthogonal and Haar is unique).

For any $a,b\in\mathbb R^4$, let $r=\|a\|$, $s=\|b\|$ with directions $u,v$ chosen arbitrarily when their radii vanish. Let $Z(r)=E_\sigma e^{r x_1}$, $\psi=\log Z$ and $A=\psi'$. The density of $x_1\in[-1,1]$ under $\sigma$ is $(2/\pi)\sqrt{1-t^2}$ (slice of the uniform 3-sphere), giving $Z(r)=2 I_1(r)/r$ for $r>0$ and $Z(0)=1$.

**Theorem.** For $c=u\cdot v$,
$$D(p_a\|p_b)=B_\psi(s,r)+sA(r)(1-c),$$
where $B_\psi(s,r)=\psi(s)-\psi(r)-A(r)(s-r)$ satisfies $0\le B_\psi(s,r)\le(s-r)^2/2$. The angular term lies in $[0,s(1-c)]$ and equals $sA(r)\|u-v\|^2/2$. At equal radius it is the complete divergence. The affinity is
$$\int\sqrt{dp_a\,dp_b}=\frac{Z(\|a+b\|/2)}{\sqrt{Z(r)Z(s)}}.$$

## Proof

Bounded $t$ permits differentiation on each compact radius interval by dominated convergence: $A(r)=E_{p_{ru}}(u\cdot x)$ and $\psi''(r)=\operatorname{Var}_{p_{ru}}(u\cdot x)\in[0,1]$. Symmetry gives $A(0)=0$, and therefore $A(r)\in[0,1]$ for $r\ge0$. Rotation symmetry about $u$ forces $E_{p_a}x=A(r)u$ (zero when $r=0$). Integrating $\log(p_a/p_b)=(a-b)\cdot x-\psi(r)+\psi(s)$ yields the formula. Taylor with integral remainder gives
$$B_\psi(s,r)=(s-r)^2\int_0^1(1-t)\psi''(r+t(s-r))\,dt,$$
hence the bounds regardless of radial order. Use $\|u-v\|^2=2(1-c)$ for the angular identity. At zero radius any arbitrary direction disappears from the exact expression ($A(0)=0$ or $s=0$); the upper bound can remain nonsharp. Multiplying square-root densities gives the affinity formula by rotation invariance.

## Antipodal cost and sharp angular scaling

For $b=-a$, $D(p_a\|p_{-a})=2rA(r)$. Fix $0<\epsilon<1$. The Haar cap $C=\{u\cdot x>1-\epsilon/2\}$ has positive measure $q$. Under the tilted law, $P(u\cdot x\le1-\epsilon)\le q^{-1}e^{-r\epsilon/2}$. The bounded mean therefore tends to 1, giving $D/(2r)\to1$. This shows the linear-in-radius coefficient of squared direction separation is asymptotically attained for any fixed nonzero separation and equal radii. It rules out a uniform all-pair local cost as $r$ increases, but says nothing by itself about the mass assigned to such pairs by a given twist history.

## Scope and evidence

The local law is the conditional given the full complementary link configuration; an arbitrary partial-path conditional need not have this form. No physical endpoint statement follows without a separate representation theorem. The three scalar candidates and six Python tests are listed in the parent packet's verification matrix. This proof is analytic, not Lean-kernel verified. Wilson (1974), [DOI](https://doi.org/10.1103/PhysRevD.10.2445), and Creutz (1980), [DOI](https://doi.org/10.1103/PhysRevD.21.2308), supply the gauge-theory context; the family's general entropy structure is standard, not a new theorem of probability. Research direction by the owner; AI-assisted derivation and draft, independent review unrecorded.
