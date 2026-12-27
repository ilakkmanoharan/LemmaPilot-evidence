# CCGV-03: Kerr spacetime and rotational transport

**Ilakkuvaselvi Manoharan** — Independent Researcher, Naperville, Illinois, USA  
ORCID: https://orcid.org/0009-0008-8073-5416  
27 December 2026 · v0.1 · AI-assisted research draft, not peer reviewed. Manuscript license: CC BY 4.0 (original text only).  
Original conversation: https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16

**Status:** Restricted analytical counterexample; Kerr transport open. No Lean kernel check claimed.

## Abstract
Frame-dragging and capture are different observables. A necessary distinction is between a coordinate angular velocity of local inertial frames and the radial motion of a material trajectory.

## Reduced exact result
For a stationary axisymmetric metric in coordinates $(t,r,\theta,\phi)$ with $g_{\phi\phi}>0$, the angular momentum covector component of a timelike tangent is proportional to $g_{t\phi}\dot t+g_{\phi\phi}\dot\phi$. A zero-angular-momentum observer with $\dot t\ne0$ has $d\phi/dt=-g_{t\phi}/g_{\phi\phi}$. This is an algebraic identity; it imposes no sign on $dr/dt$. It is coordinate dependent, not a literal rotating material ether.

A counterexample to universal capture already exists in the Schwarzschild limit. In geometrized units $G=c=1$, an equatorial timelike geodesic has effective potential $V(r)=(1-2M/r)(1+L^2/r^2)$ with $\dot r^2=E^2-V(r)$. Solving $V'(R)=0$ gives $L^2=MR^2/(R-3M)$ for $R>3M$; direct substitution yields $V''(R)=2M(R-6M)/(R^3(R-3M))>0$ for $R>6M$. A circular geodesic is thus a radial equilibrium and locally stable in the effective potential for fixed $L$. Its radius does not decay. This explicitly refutes unqualified capture from a central gravitational field. In Kerr the existence of stable circular orbits also depends on spin and orientation; this note does not derive their full range.

## Open conjecture CCGV-03
For a specified Kerr spin, initial distribution, and dissipative stress law, bound the fraction of future-directed trajectories transported through a prescribed inner surface in a finite proper time. Require a coordinate-invariant flux integral and distinguish the ergosphere, ISCO, and event horizon. Establish a benchmark against conservative geodesics, then use GRMHD rather than prescribing universal inward drift. The experiment evaluates only the Schwarzschild potential derivatives.

## Background
NASA, Black Holes, https://science.nasa.gov/universe/black-holes/ . Standard Schwarzschild geodesic effective potential.

## Verification and release status
Analytical arguments are subject to independent review. Reproduce relevant finite/synthetic checks with `python3 ../CCGV_validation.py` from this folder. Numerical checks do not prove general results. See `../VERIFICATION.md` for Lean/toolchain status and `../../theroy/CCGV/` for the preserved discussion in full archives. No venue acceptance or DOI is claimed.
