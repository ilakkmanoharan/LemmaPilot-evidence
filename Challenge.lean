/-
Copyright (c) 2026 Ilakkuvaselvi Manoharan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ilakkuvaselvi Manoharan
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.Ring.Parity

/-! # An odd-density criterion for Collatz convergence

Source: Ilakkuvaselvi Manoharan, An Odd-Density Criterion for Collatz
Convergence, v1, December 10, 2026 (CC BY 4.0).
https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence
OpenAI Codex assisted the original formalization and this port.
-/

public section

namespace Papers.manoharan_collatz_tail_density

open Function

/-- Ordinary Collatz step. -/
def ordinary (x : ℕ) : ℕ := if Even x then x / 2 else 3 * x + 1

/-- Shortcut Collatz step, halving the odd branch. -/
def shortcut (x : ℕ) : ℕ := if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

/-- Count odd inputs along a shortcut orbit prefix. -/
def oddCount : ℕ → ℕ → ℕ
  | 0, _ => 0
  | t + 1, x => (if x % 2 = 0 then 0 else 1) + oddCount t (shortcut x)

/-- Count even inputs along an ordinary orbit prefix. -/
def evenCount (m x : ℕ) : ℕ :=
  ((Finset.range m).filter (fun i => ordinary^[i] x % 2 = 0)).card

/-- A fixed positive rational slack below 17/27 at arbitrarily large times.
The denominator b scales the slack in the parity score to 1/b. -/
def DensitySlack (x : ℕ) : Prop :=
  ∃ b : ℕ, 0 < b ∧ ∀ N : ℕ, ∃ t : ℕ, N ≤ t ∧
    b * (27 * oddCount t x) + t ≤ b * (17 * t)

/-- Ordinary-step and shortcut-prefix correspondence, including exact even-input count. -/
theorem shortcut_prefix (t x : ℕ) :
    ordinary^[t + oddCount t x] x = shortcut^[t] x ∧
      evenCount (t + oddCount t x) x = t := by
  sorry

/-- The positive rational density slack supplies any fixed nonnegative parity debt. -/
theorem densitySlack_pays (x D : ℕ) (h : DensitySlack x) :
    ∃ m, 27 * m + D ≤ 44 * evenCount m x := by
  sorry

/-- The residual weighted parity-count inequality follows conditionally on density slack. -/
theorem residue27_residual (v k e : ℕ) (h : DensitySlack v) :
    ∃ m, 27 * m + 39 + 10 * k ≤ 44 * evenCount m v + 17 * e := by
  sorry

/-- Every positive seed below 256 reaches 1, using a finite orbit certificate. -/
theorem small_seed_hits_one (x : ℕ) (hx : 0 < x) (hsmall : x < 256) :
    ∃ t, shortcut^[t] x = 1 := by
  sorry

/-- For a positive seed, reaching 1 is equivalent to the specified rational-margin odd-density predicate. -/
theorem densitySlack_iff_hits_one (x : ℕ) (hx : 0 < x) :
    DensitySlack x ↔ ∃ t, shortcut^[t] x = 1 := by
  sorry

end Papers.manoharan_collatz_tail_density
