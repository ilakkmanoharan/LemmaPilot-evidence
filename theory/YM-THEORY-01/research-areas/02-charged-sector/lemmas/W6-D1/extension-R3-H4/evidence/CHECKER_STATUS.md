# Exact execution evidence — 2026-12-29

Local synthetic Python result: six unit tests passed. Regenerate from packet root:
```sh
python -m unittest discover -s tests -v
python experiments/staple.py
```
See evidence/synthetic.json for 12 independent quadrature radii, 1,152 synthetic triples and 7,161 exact rational scalar cases, maximum numerical error and scope. Not a physical ensemble.

Lean: unexecuted candidate. Intended dependency setup is formal/lean-toolchain (Lean v4.19.0) and formal/lakefile.toml (Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b). Reproduce in a trusted isolated runner with included allowance:
```sh
cd formal
lake update
lake env lean StapleBudget.lean
```
The file requests #print axioms for each of its three declarations. Neither dependency restoration, successful elaboration, kernel checking nor any axiom list was observed; no transitive environment installation verified. The local execution environment did not have Lean/lake. No paid dispatch. No official proof or check receipt. The exact file hash is in SHA256SUMS and the manifest. 
