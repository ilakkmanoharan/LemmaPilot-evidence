/-
Copyright (c) 2026 Ilakkuvaselvi Manoharan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ilakkuvaselvi Manoharan
-/
module

/- Source paper attribution (adapted work):
Ilakkuvaselvi Manoharan, Arithmetic Progression Rigidity for Four Expanding
Collatz Blocks, version 1 (CC BY 4.0).
https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity
OpenAI Codex assisted with development, the original Lean proof, and this port.
-/

public import Mathlib.Data.Nat.GCD.Basic
public import Mathlib.Logic.Function.Iterate

/-!
# Arithmetic progressions in aligned expanding Collatz blocks

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
ORCID: 0009-0008-8073-5416
-/

public section

namespace Papers.manoharan_collatz_four_block_progression_rigidity

/-- One shortcut Collatz step with the halving included on odd inputs. -/
def shortcut (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

/-- The four allowed first-five-step residue classes from the paper. -/
def allowed (n : ℕ) : Prop :=
  n % 32 = 7 ∨ n % 32 = 9 ∨ n % 32 = 15 ∨ n % 32 = 27

/-- Five consecutive shortcut Collatz steps. -/
def block (n : ℕ) : ℕ := shortcut^[5] n

/-- Whether each of the stated number of aligned blocks is allowed. -/
def survives : ℕ → ℕ → Prop
  | 0, _ => True
  | k + 1, n => allowed n ∧ survives k (block n)

/-- List the shortcut parities from the starting state in chronological order. -/
def parityWord (n : ℕ) : ℕ → List Bool
  | 0 => []
  | k + 1 => decide (n % 2 = 1) :: parityWord (shortcut n) k

/-- The allowed residues are exactly the starts with one of the four specified parity words. -/
theorem allowed_iff_parityWord (n : ℕ) :
    allowed n ↔ parityWord n 5 ∈
      [[true, true, true, true, false], [true, true, true, false, true],
       [true, true, false, true, true], [true, false, true, true, true]] := by
  sorry

/-- With b + 1 surviving blocks, the gap is 32 to the power b times a
factor whose residue modulo 32 is 0, 12, or 20. -/
theorem surviving_progression_normalized_gap (b a d : ℕ) (ha : survives (b + 1) a)
    (hb : survives (b + 1) (a + d)) (hc : survives (b + 1) (a + 2 * d)) :
    ∃ q : ℕ, d = 32 ^ b * q ∧ (q % 32 = 0 ∨ q % 32 = 12 ∨ q % 32 = 20) := by
  sorry

/-- The three starting points force divisibility of the gap by 4 times 32 to
the power of the number of blocks before the final block. -/
theorem surviving_progression_gap (b a d : ℕ) (ha : survives (b + 1) a)
    (hb : survives (b + 1) (a + d)) (hc : survives (b + 1) (a + 2 * d)) :
    4 * 32 ^ b ∣ d := by
  sorry

/-- Three equally spaced starts with a positive gap cannot survive every depth. -/
theorem no_infinite_surviving_progression (a d : ℕ) (hd : 0 < d)
    (ha : ∀ b, survives b a) (hb : ∀ b, survives b (a + d))
    (hc : ∀ b, survives b (a + 2 * d)) : False := by
  sorry

end Papers.manoharan_collatz_four_block_progression_rigidity
