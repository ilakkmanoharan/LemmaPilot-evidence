# CCGV-06: Spiral pitch angle and radial velocity correspondence

**Ilakkuvaselvi Manoharan** — Independent Researcher, Naperville, Illinois, USA  
ORCID: https://orcid.org/0009-0008-8073-5416  
27 December 2026 · v0.1 · AI-assisted research draft, not peer reviewed. Manuscript license: CC BY 4.0 (original text only).  
Original conversation: https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16

**Status:** Analytical identity; observational test open. No Lean kernel check claimed.

## Abstract
We derive an observable signature of a material spiral, separately from that of a density wave. This provides a falsification test of the proposed inward-whirlpool model.

## Theorem
For a differentiable polar trajectory with $r>0$ and $v_\theta\ne0$, the unsigned pitch relative to the local azimuthal direction satisfies $\tan p=|dr/(r d\theta)|=|v_r/v_\theta|$. This follows by resolving the velocity tangent into an orthonormal radial and azimuthal basis. The identity is independent of a central potential. It applies to a material streamline only: a fitted density ridge has a geometric pitch that need not equal a particle's velocity direction.

Using $v_\theta=233$ km/s and pitches 7 and 20 degrees gives about 28.6 and 84.8 km/s radial speed magnitudes. If a trajectory is inward and these parameters are maintained, $dr/dt=-v_\theta\tan p$; the time from 8.2 kpc to a small inner radius is about 280 to 95 Myr. This is a hypothetical constant-speed estimate, not the observed lifetime or fate of the solar system.

## Observable hypothesis CCGV-06
For a preselected set of tracers in a disk and a specified arm segment, deproject their velocities, subtract the estimated reference-frame and circular-motion terms consistently, and compare measured signed radial motion with $-v_\theta\tan p$ when the arm is claimed to be the material path. Report confidence intervals, uncertainty in arm pitch, selection and velocity covariance; reject the strict model when residuals exclude zero. A rotating pattern requires a pattern-frame velocity and a separate predicted relation. No real tracer observations were analyzed here.

## References
Reid et al., 2014, https://doi.org/10.1088/0004-637X/783/2/130; McMillan, 2017, https://arxiv.org/abs/1608.00971; NASA galaxy spiral structure, https://science.nasa.gov/missions/hubble/hubble-comes-face-to-face-with-spirals-arms/.

## Verification and release status
Analytical arguments are subject to independent review. Reproduce relevant finite/synthetic checks with `python3 ../CCGV_validation.py` from this folder. Numerical checks do not prove general results. See `../VERIFICATION.md` for Lean/toolchain status and `../../theroy/CCGV/` for the preserved discussion in full archives. No venue acceptance or DOI is claimed.
