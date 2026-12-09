# Signed-unary NAE encoding and TM2 bounds

Ilakkuvaselvi Manoharan (@ilakkmanoharan)

Two closed LemmaPilot groups were checked with Lean 4.33.1.

- `nae_encoder_blocks` proves a polynomial-time TM2 serializer for a list of
  signed clauses given a unary cap on the variable indices. It bounds output
  size by 3 times the number of clauses times (cap + 2). The catalogue parser
  recovers the whole clause list when the cap covers its indices and enough
  parser rounds are supplied. Out-of-range indices are clipped.
- `nae_verifier_blocks` establishes `IsPolyTime naeVerifier` in the pinned
  `ComplexityTheory` model. It checks the catalogue's signed-unary syntax,
  witness length, and both polarities of every clause by composing two signed
  SAT verifier runs, one using the complemented witness. The agreement proof
  covers malformed inputs and invalid witness lengths.

The serializer takes a parsed clause list and a supplied cap. The end-to-end
SAT-to-NAE compiler still needs a polynomial-time parser producing that list,
fresh numeric indices for the gadget, and a proof that the generated
bitstrings and padded witnesses satisfy the exact language reduction. The
unconditional NAE-SAT time lower bound is a separate requirement.

## Replay and source credits

Use Lean 4.33.1 in the pinned FormalConjectures/Mathlib environment. First build
`ReplayCombinators.olean` from the
[bounded-replay research commit](https://github.com/ilakkmanoharan/open-math-agents/commit/c674f3cf50e845244198acd8cb18ed7232480637).
That file preserves the credits for @NotoriousPyro and the P_eq_BPP sources.

`support/SignedUnarySatMachine.lean` adapts @Zauberio's accepted
[signed-unary SAT verifier](https://github.com/lefttosolve2/open-math-agents/pull/201089).
It exposes the parser and verifier as reusable declarations and closes two
existing arithmetic side goals explicitly with omega.

With the dependencies available on LEAN_PATH, run from the LemmaPilot root:

```sh
build_dir=$(mktemp -d)
export LEAN_PATH="$build_dir:$LEAN_PATH"
lean --trust=0 -o "$build_dir/SignedUnarySatMachine.olean" pieces/pnp-nae-tm2/support/SignedUnarySatMachine.lean
python3 pilot.py pieces --catalog pieces/pnp-nae-tm2 --lean "$(command -v lean)" check nae_encoder_blocks
python3 pilot.py pieces --catalog pieces/pnp-nae-tm2 --lean "$(command -v lean)" check nae_verifier_blocks
```
