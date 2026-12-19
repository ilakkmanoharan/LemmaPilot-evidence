# Depth-20 strict kernel replay

**Status:** the strict proof components have compiled locally. The exhaustive
1024-leaf replay and final combined axiom audit are pending. The existing
native-decide result remains separately documented in DEPTH20.md.

The theorem to be established by the complete replay is
`CollatzFourBlocks.strictExactMinimum20 :
IsLeast {n : ℕ | follows 20 n = true} strictBound20`, where the bound is
3,192,207,524,617,274,395.

## Design
- FastChecker.lean isolates the previously proved search soundness theorem
  from the native-evaluation certificate.
- KernelFast.lean implements a direct Boolean search using the same
  exhaustive residue lifting, affine endpoint and pruning rules.
- KernelFastSound.lean proves equality of the new checker with the sound
  checker for every input.
- Depth20Kernel.lean proves the four-child exhaustive combining rule,
  checks the concrete witness by kernel reduction, and derives the
  exact minimum from the root lower-bound certificate.
- generate_depth20_kernel.py deterministically emits 1024 leaves in
  256 batches, splitting the first five blocks. The generator is not a
  trusted oracle: Lean checks every leaf and the full assembly by type.
  Every leaf uses `decide +kernel`, not `native_decide`.
- check_depth20_kernel.sh replays the foundations, all batches and root
  theorem with warnings treated as errors, then rejects any final axiom
  other than propext, Classical.choice and Quot.sound.

## Local evidence
Lean 4.33.1, Mathlib v4.33.1, 2026-12-19.
The checker equality and witness/combination modules compiled successfully:
```
followKernel_eq: propext, Classical.choice, Quot.sound
kernelSearch_eq: propext, Classical.choice, Quot.sound
combineStrictCertificates: propext, Quot.sound
strictWitness20: no axioms
strictMinimumOfCertificate20: propext, Classical.choice, Quot.sound
```
The final theorem's axiom report must be obtained before asserting
that strict replay has completed. The result concerns only the stated
finite family of expanding blocks, not the Collatz conjecture.

## Reproduction
Use the pinned dependency setup in DEPTH20.md. From this directory run:
```bash
MATHLIB_DIR=/path/to/mathlib4 LEAN_BIN=/path/to/lean JOBS=8 bash check_depth20_kernel.sh all
```
For distributed replay, run `prepare`, independently run `batch START END`
for all batch indices 0 through 255, collect the resulting checked .olean
modules produced using the same foundations and toolchain, then run `final`.
The full replay is computationally expensive. Do not treat source generation
or a successful subset of batches as a proof of the final bound.
OpenAI assisted with the checker, generator, proof, and replay.
