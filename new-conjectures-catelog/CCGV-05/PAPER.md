# CCGV-05: Stellar tidal disruption and vortex-induced deformation

**Ilakkuvaselvi Manoharan** — Independent Researcher, Naperville, Illinois, USA  
ORCID: https://orcid.org/0009-0008-8073-5416  
27 December 2026 · v0.1 · AI-assisted research draft, not peer reviewed. Manuscript license: CC BY 4.0 (original text only).  
Original conversation: https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16

**Status:** Analytical scaling and strain comparison; nonlinear disruption open. No Lean kernel check claimed.

## Abstract
A star falling toward a compact mass and a body embedded in a fluid vortex can both deform through gradients. Their force laws are not the same. We compare gravitational tidal acceleration with fluid strain.

## Newtonian tidal estimate
For $R\ll r$, radial gravitational acceleration is $-GM/r^2$. Taylor expansion gives a center-to-surface differential acceleration of magnitude $2GMR/r^3+O(GMR^2/r^4)$. Self-gravity at the stellar surface is $Gm/R^2$. Equating leading terms gives $r_t=R(2M/m)^{1/3}$ in this radial criterion. The often-used order-of-magnitude convention omits the factor $2^{1/3}$; neither is an exact relativistic disruption threshold. For a solar mass and radius and $M=4\times10^6M_\odot$, the two estimates are about 0.74 AU and 0.93 AU, whereas the Schwarzschild radius is about 0.079 AU. Spin, orbit, stellar structure, and relativity alter disruption and capture.

## Fluid comparison
For planar sink-vortex $v=(-A/r)\mathbf e_r+(B/r)\mathbf e_\theta$, the symmetric gradient in the orthonormal polar basis has entries $D_{rr}=A/r^2$, $D_{\theta\theta}=-A/r^2$, $D_{r\theta}=-B/r^2$. Its eigenvalues are $\pm\sqrt{A^2+B^2}/r^2$. Derive them by the determinant of the traceless two-by-two matrix. Nonzero strain may occur despite zero local vorticity. Fluid strain has units of inverse time; gravitational tidal acceleration gradients have units inverse time squared. Compare dimensionless deformation over a specified exposure time, not their raw magnitudes.

## Open CCGV-05
Derive a material-dependent deformation bound for a self-gravitating compressible star in a relativistic tidal tensor along an orbit, comparing with the fluid analog at matched nondimensional strain and exposure. Identify when debris is captured, circularizes, or remains unbound. The scaling model is not a simulation of a star or a human.

## Background
NASA tidal-disruption discussion, https://science.nasa.gov/universe/stories/quick-reads/black-holes-seeing-the-invisible/.

## Verification and release status
Analytical arguments are subject to independent review. Reproduce relevant finite/synthetic checks with `python3 ../CCGV_validation.py` from this folder. Numerical checks do not prove general results. See `../VERIFICATION.md` for Lean/toolchain status and `../../theroy/CCGV/` for the preserved discussion in full archives. No venue acceptance or DOI is claimed.
