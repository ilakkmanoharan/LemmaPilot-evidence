# YM-53B.7d-H2-W-L5 — six paper-first Wilson spectral research modules (v1.0)

Author: Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416. December 27, 2026.
AI-assisted preprints; independent review pending. Each module has an editable manuscript, PDF, discrete Lean companion, reductions, open problems, test/evidence pointers and publication receipt.

- [L5A](L5A/README.md): exact free center-equivariant label refinement and relative increment.
- [L5B](L5B/README.md): exact center-blind unit affinity, binary overlap and nondegeneracy.
- [L5C](L5C/README.md): exceptional-fiber midpoint budget.
- [L5D](L5D/README.md): direct matched-weight charged energy.
- [L5E](L5E/README.md): neutral restriction/aggregate relative boundary energy.
- [L5F](L5F/README.md): conditional microscopic gap and continuum passage.

The decisive unproved obligation is a uniform actual interacting weak-coupling neutral and charged coercivity estimate on the ordered mesh/volume trajectory. The proofs are finite-cutoff/conditional analytical reductions; the Lean files are discrete companions, not Wilson integration or continuum formalization. No claim of proving the Clay problem. Pure Yang-Mills only; not Collatz/fractal or Einstein-Yang-Mills.

## Reproduce
At this directory run `python3 -m unittest discover -s tests -v` using standard-library exact fractions. With Lean 4.33.1 installed, run `for f in L5*/lean/*.lean; do lean "$f"; done`. Audit the printed axioms; failed or unavailable compilation is not verification. The reused scaled two-level loss certificate in L5C is from the author's earlier LocalizedMidpointScalar.lean and explicitly not new.
