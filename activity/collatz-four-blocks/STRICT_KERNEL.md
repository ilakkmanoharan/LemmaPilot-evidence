# Depth-20 strict kernel replay

**Status: COMPLETE.** The exhaustive 1,024-leaf kernel-only replay, all 256 batches across 32 CI jobs, final root theorem and axiom audit passed on December 19, 2026 (CST). The earlier native-decide result remains separately documented in DEPTH20.md.

The theorem established by the complete replay is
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
## Final distributed replay evidence

- Verified proof-source revision: `f1403d317117981fbb123a47a7abd2ab61b6d994` in the public evidence repository.
- [Successful workflow run](https://github.com/ilakkmanoharan/LemmaPilot-evidence/actions/runs/50556641115): all 32 shards completed.
- [Final assembly job](https://github.com/ilakkmanoharan/LemmaPilot-evidence/actions/runs/50556641115/job/156001454282): downloaded all 32 artifact archives, compiled the root theorem, and passed the axiom allowlist.
- [Final audit artifact](https://github.com/ilakkmanoharan/LemmaPilot-evidence/actions/runs/50556641115/artifacts/17337861604) (retention: 30 days); SHA256 digest `b954ecbf8b4b4e6fb96b53232c85f09e4274b29bd87644bda94bdd60127ad8ad`.

Actual GitHub Actions final log excerpt (UTC timestamps):
```
2026-12-20T00:13:05.2359242Z 'CollatzFourBlocks.strictExactCertificate20' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-20T00:13:05.2360450Z 'CollatzFourBlocks.strictExactMinimum20' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-20T00:13:05.2884668Z PASS strict depth-20 kernel axiom audit
```

No native evaluator axiom or sorry axiom occurs in the final strict theorem. This documentation-only update does not change the checked proof source. The result concerns only the stated
finite family of expanding blocks, not the Collatz conjecture.

## Reproduction
Use the pinned dependency setup in DEPTH20.md. From this directory run:
```bash
MATHLIB_DIR=/path/to/mathlib4 LEAN_BIN=/path/to/lean JOBS=2 bash check_depth20_kernel.sh all
```
For distributed replay, run `prepare`, independently run `batch START END`
for all batch indices 0 through 255, collect the resulting checked .olean
modules produced using the same foundations and toolchain, then run `final`.
The full replay is computationally expensive. On a local machine with about 10 GiB RAM, eight concurrent processes exceeded the memory limit; 18 batches passed with two processes before redundant local replay was stopped in favor of successful distributed CI. Do not treat source generation
or a successful subset of batches as a proof of the final bound.
OpenAI assisted with the checker, generator, proof, and replay.
