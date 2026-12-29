# Exact verification scope — 2026-12-29

Lean 4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b pinned in this packet. From packet root: `lake update; lake env lean formal/RevealRestore.lean`. Neither command was executed: no local Lean or Lake executable, no included trusted runner demonstrated, $0 overage. `WilsonRevealRestore.restoration_bound` and `WilsonRevealRestore.exact_of_zero` are scalar candidates, not formalization of the full graph/topology, Gibbs or H1 statement. No inserted sorry or axiom declaration; actual kernel and printed-axiom verdict UNOBSERVED.

Independent local synthetic replay: `python experiments/fixed_reveal_check.py > /tmp/reveal-replay.json; cmp /tmp/reveal-replay.json evidence/fixed-reveal-check.json`. Exact bitset feasibility agreement 240 cases, 149 compatible/91 incompatible, 60 forest, 240 support inequalities, 9 sharp examples. Not experimental Wilson data, independent peer review or Lean checks.

The analytic argument is conditional on the finite lattice and matched-coordinate conditional laws. Actual history marginal representation and uniform weak-coupling costs open; no continuum theorem or official target shown.
