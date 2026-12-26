# AR-E Lean and support-file provenance

Audit retrieved December 25, 2026 (Chicago), AI-assisted research by Ilakkuvaselvi Manoharan. The [canonical FractalDynamicsAtlas PR #40 proof job](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51871830827/job/160370618751) succeeded. Its checkout was commit `106a9db1694889ffa295a5ab2898a121ed1f7684`, Lean 4.19.0 (commit 6caaee842e94); exact [AR-E source](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/blob/106a9db1694889ffa295a5ab2898a121ed1f7684/formal/gfgcf/GFG10PR7D5ERARE.lean) blob `38ac0c733bf91955535f1bb8c3bcb97a8b91beba` and [imported GFGCF source](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/blob/106a9db1694889ffa295a5ab2898a121ed1f7684/formal/gfgcf/GFGCF.lean) blob `6f04a5741154446734b78346f67d1fc10c59c359` match the archived copies. No new proof check claimed for the archive repository itself.

The six printed axiom reports at 2026-12-26 00:37:22 UTC are:

- coprime_joint_spacing, two_adic_three_adic_spacing, joint_spacing_separation: propext only.
- gap_translation, collision_root_unique: propext, Quot.sound.
- expanding_repeat_impossible: propext, Classical.choice, Quot.sound.

No forbidden axioms reported for these declarations. These helpers are not a proof of unrestricted Collatz convergence. The [canonical reproducibility job](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51871830827/job/160370618381) also passed; its checkout is the same PR revision. The archived scripts match the canonical source blobs. The five missing static support files have been copied from the public canonical revision, without claiming that every standalone supporting experiment has been rerun in these archive repositories:

- [gfg10_density_evidence.json](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/blob/106a9db1694889ffa295a5ab2898a121ed1f7684/experiments/gfg10_density_evidence.json): `348e3f62119906d2628dcaccae734d767f05cf3c`
- [gfg10pr7d5er_thresholds.hpp](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/blob/106a9db1694889ffa295a5ab2898a121ed1f7684/experiments/gfg10pr7d5er_thresholds.hpp): `876d057adaae1636c8282324620cde781ac7c348`
- [gfg10pr7d5er_lift_evidence.json](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/blob/106a9db1694889ffa295a5ab2898a121ed1f7684/experiments/gfg10pr7d5er_lift_evidence.json): `85d4bcb4eddc82a9a9ffc63f22911cdd3b945a0a`
- [gfg10pr7d5e_shortcut_evidence.json](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/blob/106a9db1694889ffa295a5ab2898a121ed1f7684/experiments/gfg10pr7d5e_shortcut_evidence.json): `000c5df59ae375439634d75811d90b7fed2cae9c`
- [gfg10pr7d5er_evidence.json](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/blob/106a9db1694889ffa295a5ab2898a121ed1f7684/experiments/gfg10pr7d5er_evidence.json): `54b232891710e16f23c217e4cd7c5db46ffecdd1`

Original finite observations and assumptions are unchanged; no confidential or sealed evidence is included.