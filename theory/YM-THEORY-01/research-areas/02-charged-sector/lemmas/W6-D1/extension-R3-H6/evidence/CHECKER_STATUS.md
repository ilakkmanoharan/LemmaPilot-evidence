# Observed verification, 2026-12-29
`python -m unittest discover -s tests -v`: 3/3 passed. `python experiments/radial.py`: 15 radii, 225 ordered pairs; JSON evidence accompanies the packet. SciPy 1.17.0. Synthetic finite quadrature only.

Lean v4.19.0/Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b candidate scalar declarations. Reproduction: `cd formal; lake update; lake env lean RadiusBudget.lean`. No compiler/lake available in current local environment; neither exact elaboration nor kernel/axiom result observed. No paid Actions dispatch. Do not treat candidate as full proof.
