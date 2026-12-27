# CCGV-07: Galactic spiral density formation under central inflow

**Ilakkuvaselvi Manoharan** — Independent Researcher, Naperville, Illinois, USA  
ORCID: https://orcid.org/0009-0008-8073-5416  
27 December 2026 · v0.1 · AI-assisted research draft, not peer reviewed. Manuscript license: CC BY 4.0 (original text only).  
Original conversation: https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16

**Status:** Analytical symmetry obstruction; mechanism conjecture. No Lean kernel check claimed.

## Abstract
An inward spiral of each test particle is not sufficient to produce a galaxy with spiral density arms. We exhibit a symmetry obstruction and a differential-rotation alternative.

## Symmetry theorem
Let a sufficiently regular axisymmetric planar velocity field have components $u_r(r,t),u_\theta(r,t)$ on an annulus, rotation-invariant boundary conditions, and an initially axisymmetric surface density $\Sigma_0(r)$. Assume uniqueness of the continuity-equation solution $\partial_t\Sigma+\nabla\cdot(\Sigma u)=0$. Applying any spatial rotation $R_\alpha$ to a solution produces another solution of the same problem. By uniqueness, the rotated solution equals the original. Thus the density stays axisymmetric even if every trajectory winds inward; all nonzero azimuthal Fourier coefficients vanish. Without uniqueness, no such conclusion follows solely from symmetry.

For a prescribed circular flow with variable angular speed $\Omega(r)$, an initial Fourier perturbation $f(r)\cos(m\theta)$ advects to $f(r)\cos(m(\theta-\Omega(r)t))$. The pattern winds under shear even with zero inward radial velocity. This provides a contrasting mechanism, not a model of long-lived self-gravitating arms.

## Proposed research model CCGV-07
Use self-consistent stellar Vlasov-Poisson plus a gas continuity/momentum system, extended potential, central mass, and explicitly specified perturbations. Define arm amplitude $A_m(r,t)=|\int\Sigma e^{-im\theta}d\theta|/\int\Sigma d\theta$. Compare controlled simulations: no central mass, central mass only, distributed mass, distributed mass plus central accretion, and external tidal perturbation. Predeclare arm amplitude, pitch, pattern lifetime and radial mass flux. The unique-axisymmetry obstruction means the central sink alone cannot account for emergence of nonaxisymmetric arms from exactly symmetric data. Synthetic Fourier checks illustrate it; no galaxy simulation or astronomical proof is claimed.

## References
NASA Messier 51, https://science.nasa.gov/mission/hubble/science/explore-the-night-sky/hubble-messier-catalog/messier-51/; Sellwood, transient spiral modes, https://ned.ipac.caltech.edu/level5/Sept13/Sellwood/Sellwood3.html.

## Verification and release status
Analytical arguments are subject to independent review. Reproduce relevant finite/synthetic checks with `python3 ../CCGV_validation.py` from this folder. Numerical checks do not prove general results. See `../VERIFICATION.md` for Lean/toolchain status and `../../theroy/CCGV/` for the preserved discussion in full archives. No venue acceptance or DOI is claimed.
