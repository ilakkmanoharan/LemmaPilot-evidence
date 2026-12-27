# CCGV-04: Angular momentum loss and eventual capture criteria

**Ilakkuvaselvi Manoharan** — Independent Researcher, Naperville, Illinois, USA  
ORCID: https://orcid.org/0009-0008-8073-5416  
27 December 2026 · v0.1 · AI-assisted research draft, not peer reviewed. Manuscript license: CC BY 4.0 (original text only).  
Original conversation: https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16

**Status:** Analytical sufficient criterion; general capture open. No Lean kernel check claimed.

## Abstract
We replace the unrestricted vortex-capture claim by an explicit cumulative angular-momentum budget. Angular momentum loss is a mechanism, not an automatic consequence of rotation.

## Restricted capture theorem
Assume a positive-mass point potential, a quasi-circular Newtonian orbit at radius $r(t)>0$, and specific angular momentum $\ell(t)=\sqrt{GM r(t)}$; assume a torque law $\dot\ell\le-\gamma(t)\ell$ with $\gamma\ge0$ locally integrable. Integrating the logarithmic inequality yields $\ell(t)\le\ell(0)e^{-\int_0^t\gamma}$ and hence
$$r(t)\le r(0)e^{-2\int_0^t\gamma}.$$
For $0<r_*<r(0)$, if $\int_0^T\gamma\ge\tfrac12\log(r(0)/r_*)$, then $r(T)\le r_*$. If the integral diverges, every positive target radius is eventually attained. For exact constant $\gamma$, equality is possible and the time formula is exact. With zero torque and an initially circular orbit, $r$ is constant. With integrable $\gamma$, the bound alone does not force capture below every target.

## Discrete variant
If $0\le L_{n+1}\le q L_n$, $0\le q<1$, induction gives $L_n\le q^nL_0$. The included candidate Lean statements and rational tests cover this inequality. This does not certify the astrophysical assumption linking $L$ and radius.

## Open work
Replace quasi-circular motion by an energy-and-angular-momentum phase-space inequality in Kerr geometry. Derive $\gamma$ from a conserved stress tensor or measured torques, not a fit imposed to guarantee the conclusion. Show persistence under perturbations and define capture by a physical inner boundary. An absence of angular momentum loss does not preclude capture for initially plunging trajectories; this criterion is sufficient only.

## Reference
Balbus (2003), https://doi.org/10.1146/annurev.astro.41.081401.155207.

## Verification and release status
Analytical arguments are subject to independent review. Reproduce relevant finite/synthetic checks with `python3 ../CCGV_validation.py` from this folder. Numerical checks do not prove general results. See `../VERIFICATION.md` for Lean/toolchain status and `../../theroy/CCGV/` for the preserved discussion in full archives. No venue acceptance or DOI is claimed.
