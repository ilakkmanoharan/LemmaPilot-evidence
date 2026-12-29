---
title: "Relative-radius control and an adaptive Wilson staple entropy budget"
author: "Ilakkuvaselvi Manoharan (research direction); AI-assisted derivation and writing"
date: "29 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---
**YM-THEORY-01 / W6-D1.R3.H6-v0.1.** Conditional analytic successor to W6-D1.R3.H4 and H5; continuum proof remains open.

## Abstract
A fixed-environment SU(2) Wilson conditional has a radial entropy cost and an angular entropy cost. We replace the uniform radial Hessian estimate by a scale-sensitive bound obtained from monotone Gamma reweighting. This gives an adaptive conditional chain budget, including a fallback for small radii, that only requires relative radius control on large-radius histories. The precise physical endpoint representation, angular bounds, initial and residual budget and continuum existence are still separate open obligations.

## R1: Finite local relative-radius bound
Write $p_a(dx)=e^{a\cdot x-\psi(\|a\|)}\sigma(dx)$ where $\sigma$ is normalized Haar on $SU(2)=S^3$. Put $a=ru,b=sv$ with unit directions (arbitrary at zero radius). Let $A(r)=\psi'(r)$. The preceding work establishes
$$D(p_a\|p_b)=B_\psi(s,r)+s A(r)(1-u\cdot v),$$
where $B_\psi(s,r)=\psi(s)-\psi(r)-A(r)(s-r)$. Symmetry and differentiation under the bounded integral give $0\le A(r)\le1$ and $0\le\psi''(r)\le1$; in particular $A(r)\le r$.

**R1.H1 (proved analytically).** For $r>0$, $\psi''(r)\le15/(4r^2)$. Indeed, under the tilt, $Y=1-u\cdot x$ is Gamma(shape $3/2$, rate $r$) reweighted by the nonnegative decreasing weight $w(y)=\sqrt{(2-y)_+}$. For two independent Gamma variables the covariance identity for an increasing function and this decreasing weight shows $E Y^2\le15/(4r^2)$; $\psi''(r)=\operatorname{Var}Y\le E Y^2$. For the detailed proof and gamma moment calculation see the companion paper.

Define $b(r,s)=(s-r)^2/2$ if either radius vanishes, and otherwise
$$b(r,s)=\min\{(s-r)^2/2,\tfrac{15}4(s/r-1-\log(s/r))\}.$$
The Bregman remainder comparison with the Hessian of $-(15/4)\log r$ proves $B_\psi(s,r)\le b(r,s)$, including the fallback by the uniform Hessian bound. For positive radii and $|s/r-1|\le\epsilon<1$,
$$b(r,s)\le \frac{15}{8(1-\epsilon)^2}(s/r-1)^2.$$
This is a bound on radial changes only. In particular, finite opposite directions with equal radius can still cost order $r$.

The current H5 vector-segment bound is stronger in general near zero and gives an order $1/r$ Hessian envelope away from zero. The present order $1/r^2$ radial estimate is distinct: pure positive-radius changes may cost less, even when an entirely vector-based estimate remains large. Both valid local upper bounds can be minimized; the present fallback deliberately uses the elementary H4 bound and does not supersede H5.

## R2: Adaptive common-history chain gate
**R2.H1 (conditional implication).** Assume two finite path laws $\nu_h,\nu_g$ have common history space, common endpoint map exactly pushing them to physical endpoint laws $Q_h,Q_g$, common dominating kernels and finite KL. Assume each step's conditional density is of the above staple form, with both parameters compared at the same history. As in H4, retain initial entropy $I$ and expected terminal residual entropy $R$. Define $w_{\mathrm{ang}}(r,s,u,v)=s\min(1,r)\|u-v\|^2/2$. Then
$$D(Q_h\|Q_g)\le I+R+E_{\nu_h}\sum_j[b(r_j,s_j)+w_{\mathrm{ang}}(r_j,s_j,u_j,v_j)].$$
Proof: apply the exact local split, the preceding radial bound and $A(r)\le\min(1,r)$; integrate the KL chain rule and then use entropy data processing for the common endpoint map. No angle is needed at radius zero in the exact formula; the bound also vanishes when either radius is zero.

On histories with positive radii and $|s/r-1|\le\epsilon$, select the relative bound. On all other histories select the quadratic bound. For lattice spacing $\ell$ and $J\le B/\ell$, it suffices that the expected sum of squared relative variation on good histories, squared absolute variation on remaining histories, and angular cost is uniformly bounded, along with $I$ and $R$. In particular per-step expectations $O(\ell)$ suffice. A fixed comparable positive staple-radius scale can now be arbitrarily large without increasing the radial budget if its relative variation is controlled. This is a relaxation of the H4 radial gate, not an estimate of actual Wilson histories. The physical issue is whether high-radius histories admit the needed relative control and whether low-radius/bad-history contributions are integrable.

## R3: Remaining physical hypotheses (open)
R3.H1: construct the exact physical center-twist endpoint laws as common pushforwards of a finite history with the required conditionals, not merely algorithmic heat-bath sweeps. R3.H2: prove uniform adaptive radial and angular budgets including rare near-zero staple events and initial/final gauge information, as $\ell\to0$ and volume varies. R3.H3: show that the resulting entropy-to-overlap reduction, independent neutral contraction W6-E1 and continuum/OS gates meet the actual Yang--Mills requirements. These are not proved by R1 or R2.

## Reproducibility and limits
The companion supplies the exact analytic proof. Python quadrature in `experiments/radial.py` checks finite synthetic radii and Bregman comparisons. The scalar Lean candidate in `formal/RadiusBudget.lean` formalizes a minimum-bound and finite budget addition, not the Haar/Gamma proof or physical representation. See evidence for observed execution; the Lean compiler is absent and no axiom verdict is observed. No official registered target or external publication receipt established. One scholarly preprint plus a nonduplicative companion; no novelty or mass-gap claim. CC BY 4.0 manuscript, substantial AI-assisted derivation/writing, owner research direction, independent scientific review unrecorded.

## References
- [W6-D1 prior Wilson endpoint program](https://github.com/ilakkmanoharan/YangMillsResearch/pull/11).
- [W6-D1.R3.H4 preceding directional staple budget](https://github.com/ilakkmanoharan/YangMillsResearch/pull/59).
- [W6-D1.R3.H5 sharp vector curvature envelope](https://github.com/ilakkmanoharan/YangMillsResearch/pull/64).
- K. G. Wilson, Confinement of quarks, Phys. Rev. D 10, 2445 (1974), doi:10.1103/PhysRevD.10.2445.
