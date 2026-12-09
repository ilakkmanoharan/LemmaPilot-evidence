# Piece catalog

Each top-level JSON file describes one piece or group. Edit its definition as
its interface develops. Checks add dated files to the observation history.

| Kind | Role in an assembly | Example |
| --- | --- | --- |
| Concept | Gives a mathematical notion a reusable interface | `parity_concept` translates residue cases into parity |
| Lemma | Exposes an intermediate reusable implication | `residue_cases` derives four cases from a bound |
| Measurement | Supplies a computed value or certified fact about a calculation | `residue_measurement` certifies the range of a residue |
| Proof | Produces evidence for a conclusion | `square_residue` proves the benchmark conclusion |
| Group | Exposes selected outputs and still-open inputs of a wiring graph | `case_chain` supplies a case split to several consumers |

A basic record has a `kind`, `description`, `inputs`, `outputs`, and
`terms`. The interface maps each port name to a Lean type expression scoped
in `prelude.lean`. Each output has a Lean term that may refer to the piece's
named inputs. Keep interface types independent of input values. Use a quantified
port type to carry indexed facts such as `∀ n : Nat, ResidueCases n`.
Treat this catalog and its prelude as trusted local Lean sources.

A group record has `kind: "group"`, a `description`, `nodes` mapping instance
names to basic piece IDs, `links` mapping input endpoints to output endpoints,
and `exports` mapping public output names to output endpoints. Wiring is
acyclic and a receiving port takes at most one output. A saved composition
flattens the two graphs, adds instance prefixes, retains their exports, and
records the source groups or pieces in `composed_from`. Unwired inputs appear
at the boundary. Two compatible outputs for the same input produce separate
candidate wirings, and one output can feed several inputs.

Observation files under `observations/by-piece/<id>/` point to receipts in
`observations/runs/`. Each receipt preserves the exact checked Lean source,
its SHA-256 digest, the graph and open premises, the result, and the checker
diagnostics. A receipt records an earlier observation even after a term or
interface changes. Recheck the current definition after editing. Both rejection
and checker unavailability are recorded when a requested Lean check runs.
Incompatible type labels and cyclic proposals are filtered before Lean.

The matcher uses exact type text to propose links. Use common type spellings
throughout a catalog. Lean checks the generated terms independently. For
Mathlib imports, select the pinned project with `--lean-workspace` and omit
`--lean` to use `lake env lean`. These checks complement the platform's existing
target and submission workflow.

Problem-specific catalogs can live in subdirectories and are selected with
`--catalog`. The Lonely Runner catalog uses `prelude.sources` to inline
existing Lean files in the recorded source. Use one path per line relative to
the catalog directory. Source files can have simple `import Module.Name`
headers, which are hoisted and deduplicated. Keep problem-specific type aliases
in `prelude.lean` so existing lemmas retain their original statements.
