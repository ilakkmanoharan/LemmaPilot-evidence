# CCGV-02 / CCGV-07 controlled numerical experiment: spiral trajectories without spiral arms

Ilakkuvaselvi Manoharan · 2026-12-27 · AI-assisted numerical appendix, no astrophysical simulation or observational claim.

We integrate the prescribed planar sink-vortex field (A=0.15, B=0.8) independently with fourth-order Runge–Kutta, four time-step resolutions, five initial radii and 64 uniformly spaced particles on each ring (320 tracers at each resolution). Compare against the closed forms r(t)^2=r0^2-2At and theta(t)=theta0+(B/A)log(r0/r(t)). For each ring, evaluate normalized azimuthal Fourier amplitudes m=1,...,6, then repeat with prescribed nonuniform weights 1+0.3 cos(2 theta0).

The unperturbed angular sample stays symmetric (Fourier amplitudes at rounding level), while the weighted m=2 mode retains amplitude 0.15, transported in phase by radius-dependent rotation. This directly separates material spiral motion from formation of spiral density arms. The result does not infer behavior of self-consistent galaxies: the velocity field is fixed, no mutual gravitational interaction, no gas stress, no background disk, no Kerr spacetime, no astronomical data. The RK4 refinement and exact solution validate the illustrative dynamical model only.

Reproduce: python3 sink_symmetry_experiment.py. The exact JSON output includes errors, mode amplitudes, and convergence ratios. See CCGV-02 and CCGV-07 focused papers for proof scope and next model obligation.
