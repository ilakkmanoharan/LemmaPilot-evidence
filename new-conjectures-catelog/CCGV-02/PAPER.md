# CCGV-02: Fluid vortex and gravitational accretion correspondence

**Ilakkuvaselvi Manoharan** — Independent Researcher, Naperville, Illinois, USA  
ORCID: https://orcid.org/0009-0008-8073-5416  
27 December 2026 · v0.1 · AI-assisted research draft, not peer reviewed. Manuscript license: CC BY 4.0 (original text only).  
Original conversation: https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16

**Status:** Analytical model; physical correspondence open. No Lean kernel check claimed.

## Abstract
Compare an ideal two-dimensional sink-vortex with an accretion disk. An exact kinematic correspondence is possible on an annulus, but a hydrodynamic solution is not thereby a solution of relativistic gravity.

## Reduced model and theorem
On $a<r<b$, let $v_r=-A/r$, $v_\theta=B/r$, where $A,B>0$ have units of area/time. Then $\dot r=-A/r$, so $r^2=r_0^2-2At$. The arrival time at $a$ is $(r_0^2-a^2)/(2A)$, and $dr/d\theta=-(A/B)r$. Thus the streamlines are logarithmic spirals. For constant surface density $\Sigma$, the inward mass flux across any circle is $2\pi A\Sigma$, independent of radius. Continuity holds outside the inner sink because $(1/r)\partial_r(rv_r)=0$. The planar vorticity $(1/r)\partial_r(rv_\theta)$ is also zero outside the core. Rotation of trajectories does not require locally nonzero vorticity.

Contrast a thin Keplerian disk with $v_\theta=\sqrt{GM/r}$. Matching the pitch $k=A/B$ requires $v_r=-k\sqrt{GM/r}$, not the sink's inverse-radius speed. For steady positive inward flux $\dot M$, conservation requires $\Sigma=\dot M/(2\pi k\sqrt{GM r})$. Angular momentum per mass is $\ell=\sqrt{GMr}$; a parcel moving inward must lose angular momentum if it remains near circular. The sink profile's $\ell=B$ is constant instead. These two models cannot be equated by matching only the spiral shape.

## Open correspondence CCGV-02
Under thin-disk, small radial drift, and specified stress/boundary conditions, derive controlled error bounds for a mapping from fluid streamlines to relativistic inflow outside the ISCO. Compare nondimensional pitch, flux, circularization radius, and energy transport, not visual shape alone. Magnetic stresses and outflows invalidate a generic inviscid correspondence. Reproduce sink time and flux in the synthetic checks.

## Background
Balbus, *Enhanced Angular Momentum Transport in Accretion Disks*, 2003, https://doi.org/10.1146/annurev.astro.41.081401.155207.

## Verification and release status
Analytical arguments are subject to independent review. Reproduce relevant finite/synthetic checks with `python3 ../CCGV_validation.py` from this folder. Numerical checks do not prove general results. See `../VERIFICATION.md` for Lean/toolchain status and `../../theroy/CCGV/` for the preserved discussion in full archives. No venue acceptance or DOI is claimed.
