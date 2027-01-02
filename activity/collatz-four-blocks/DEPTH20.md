# Exact minimum for 20 expanding Collatz blocks

Ilakkuvaselvi Manoharan · Independent Researcher · ORCID 0009-0008-8073-5416

## Statement and scope

For the shortcut map `T(n) = n/2` if even, `T(n) = (3*n+1)/2` if odd,
let `follows k n` be the predicate implemented in the original
[15-block formalization](CollatzFourBlocks.lean): the first `k` consecutive,
aligned five-step blocks have starting residues 15, 7, 27 or 9 modulo 32.
The corresponding parity words are 11110, 11101, 11011 and 10111.

The minimum at depth 20 is **3,192,207,524,617,274,395**.
This is a finite result for 100 shortcut steps, not a proof of universal
escape or of the Collatz conjecture. It does not exclude an individual
permanent survivor.

The numerical value was independently reported by [@jswiergo's review of
Left to Solve PR #291923](https://github.com/lefttosolve2/open-math-agents/pull/291923#pullrequestreview-6359025902).
The original depth-15 minimum and search soundness are from Manoharan's
[preprint](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum).

## Lean declarations

The new [FastTwenty.lean](FastTwenty.lean) imports the unmodified original
foundation. It implements a pruned search with the following invariants:
at depth j, a surviving class is represented by r, modulus q = 32^j,
endpoint y, and endpoint increment p = 81^j. All candidates in that class
are r+q*t, with block endpoint y+p*t. Because p modulo 32 is 1 or 17 and
both are self-inverse, each allowed next residue prescribes precisely one
lift digit. Extending that digit preserves all possible survivors.

The optimization stops when:

- r is already at least the cutoff;
- q is at least the cutoff, so any t>0 is automatically above the cutoff;
  for t=0, test the remaining trajectory directly using follows;
- or the next representative is at least the cutoff before computing its
  endpoint.

`excludesBelowFast_sound` proves these pruning rules for arbitrary bound,
depth and class. `cutoff_witness20Fast` verifies the candidate using
`decide +kernel`. `exactCertificate20Fast` evaluates the bounded search by
`native_decide`. `exactMinimum20Fast` combines the witness and universal
lower bound:

```lean
theorem exactMinimum20Fast :
    IsLeast {n : ℕ | follows 20 n = true} exactBound20Fast
```

## Verification

Replayed locally on 2026-12-19, Lean 4.33.1 (commit
819816b2e0a3bf405af45ae5c7af2491d8f5bee6), Mathlib v4.33.1 (commit
0df444a360eaa60ab8c11dca51a86af692955474), x86_64 Linux.
The unchanged foundation compiled, and FastTwenty.lean exited **0**
in 3m15.555s. See [depth20-axioms.txt](depth20-axioms.txt).

The new soundness lemma has the usual propext, Classical.choice and
Quot.sound dependencies. The witness is axiom-free. The final minimum
includes the native_decide-generated axiom
`exactCertificate20Fast._native.native_decide.ax_1_1`, reflecting trust
in Lean's compiled evaluator. **This is not a kernel-only lower-bound
replay.** A sharded decide +kernel replay remains to be performed.
No sorry or admit is used in the new source.

### Reproduce

In a Mathlib checkout at the pinned revision, use the Lean 4.33.1
toolchain and obtain the dependency cache:

```bash
lake exe cache get Mathlib/Tactic/Ring.lean Mathlib/Tactic/Linarith.lean Mathlib/Tactic/Positivity.lean Mathlib/Tactic/NormNum.lean
```

Then from this directory:

```bash
MATHLIB_DIR=/absolute/path/to/mathlib4 LEAN_BIN=/absolute/path/to/lean bash collatz_check_twenty.sh
g++ -O3 -std=c++17 -Wall -Wextra verify_twenty.cpp -o verify_twenty
./verify_twenty
```

The independent reference search uses checked unsigned 128-bit arithmetic
and checks exact division at every unpruned edge. It reproduces both the
depth-15 and depth-20 minima, explicitly tests the witnesses, and checks
the absence of strictly smaller survivors. At depth 20 it examined
116,025,013 nodes, of which 87,018,760 were pruned. These counts apply to
the reference search, not the optimized Lean evaluator.

OpenAI assisted with formalization, implementation, numerical replay,
axiom audit and preparation of this research record. The reported depth-20
number is credited to the independent reviewer above.
