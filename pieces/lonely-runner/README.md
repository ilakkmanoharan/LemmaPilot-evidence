# Lonely Runner pieces

This catalog adapts existing LemmaPilot proofs without changing their theorem
statements. The source manifest includes the existing large-speed extension and
pair-sum rounding files and the two new sampling and modular certificates.

From LemmaPilot, set the pinned Mathlib workspace path:

```sh
WORKSPACE=/path/to/pinned/formal-conjectures
python3 pilot.py pieces --catalog pieces/lonely-runner discover large_speed_extension --closed
python3 pilot.py pieces --catalog pieces/lonely-runner discover window_and_measurement --closed
python3 pilot.py pieces --catalog pieces/lonely-runner --lean-workspace "$WORKSPACE" check window_fork
python3 pilot.py pieces --catalog pieces/lonely-runner --lean-workspace "$WORKSPACE" check checked_grid_comparison
python3 pilot.py pieces --catalog pieces/lonely-runner --lean-workspace "$WORKSPACE" check fixed_extras_full_range
python3 pilot.py pieces --catalog pieces/lonely-runner --lean-workspace "$WORKSPACE" check short_grid_criterion
python3 pilot.py pieces --catalog pieces/lonely-runner --lean-workspace "$WORKSPACE" check no_uniform_denominator_bound
```

Use `show NAME` to get a piece or group’s current ports and its observations.
A closed graph supplies every piece interface. The Lean propositions exported
by that graph can still have mathematical assumptions. For example,
`window_fork` still requires an initial seed and speed-separation margin.

The [research notes](../../activity/lonely-runner/piece-fitting-research.md)
connect the catalog to the exact Left to Solve hypothesis.

## Follow-up assemblies

- `bounded_three_any_fourth` proves the exact clearance for every block start
  at least 1018, three extras in 1 through 16, and an unrestricted positive
  fourth extra.
- `exact_leaf_endpoint_search` gives a complete fixed-input search criterion
  for every positive integer speed tuple of the exact leaf. It leaves
  existence for all tuples as a separate obligation.
- `varying_fourth_assembly` demonstrates another fit of the original
  large-speed slack lemma in a proof of the separated fourth-speed case.

The [endpoint search](../../activity/lonely-runner/endpoint_grid_search.py)
replays the arithmetic for individual tuples.

The follow-up group `wide_strip_any_fourth` generalizes the bounded-three
assembly. Three extras can lie anywhere in 1–16 or 20–32, and the fourth
is unrestricted and positive. The existing case geometry is reused with
a new strip measurement and the 350-row checked endpoint certificate.

The `full_strip_any_fourth` group covers all 65 integer speeds that clear
the common strip. Its classification gives an exact membership condition
and supplies the measurement used by the original fourth-speed geometry.
The widened exceptional certificate checks one endpoint for each of the 350
starts at fourth speed 18.

The `shifted_fourth_assembly` group reuses the anchor and parameterized
fourth-speed lemmas on `[20/361,9/152]`. It admits three extras from a
104-speed set and any positive fourth when the start is at least 3069.
The `shifted_early_checked` group verifies an endpoint below that start
cutoff, with all four extras outside the original 65-speed set.
