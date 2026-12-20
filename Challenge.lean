/-
Copyright (c) 2026 Ilakkuvaselvi Manoharan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ilakkuvaselvi Manoharan
-/
module

public import Mathlib.Data.Nat.ModEq
public import Mathlib.RingTheory.Coprime.Lemmas

/-! # Supporting arithmetic for the Hilbert Collatz-type map

Source: Ilakkuvaselvi Manoharan, Affine Rigidity and Survivor Exclusions
for the Hilbert Collatz-Type Map (CC BY 4.0).
https://sci-layer.vercel.app/articles/hilbert-affine-rigidity
OpenAI Codex assisted the original formalization and this port.
-/

public section

namespace Papers.manoharan_hilbert_affine_rigidity

/-- Exact restricted floor representation of the normalized recurrence. -/
theorem hilbert_seven_restricted_floor (u w : ℕ) :
    (u % 4 ≠ 0 ∧ 65536 * w = 78125 * u + (24 - u % 4)) ↔
      w + 1 = (78125 * (u + 1)) / 65536 ∧
        12566 ≤ (78125 * (u + 1)) % 65536 ∧
        (78125 * (u + 1)) % 65536 ≤ 12568 := by
  sorry

/-- Affine state correspondence implies a relation between correction digits. -/
theorem hilbert_seven_affine_digit_relation (a m b u v u' v' d e : ℤ)
    (first : 65536 * u' = 78125 * u + d)
    (second : 65536 * v' = 78125 * v + e)
    (affine : m * v = a * u + b) (affine' : m * v' = a * u' + b) :
    m * e = a * d - 12589 * b := by
  sorry

/-- Two distinct digit relations, positive rational slope and an integral affine state relation force the identity. -/
theorem hilbert_seven_affine_rigidity (a m b u v d e f g : ℤ)
    (ha : 0 < a) (hm : 0 < m)
    (state : m * v = a * u + b)
    (first : m * e = a * d - 12589 * b)
    (second : m * g = a * f - 12589 * b)
    (hd : 21 ≤ d ∧ d ≤ 23) (he : 21 ≤ e ∧ e ≤ 23)
    (hf : 21 ≤ f ∧ f ≤ 23) (hg : 21 ≤ g ∧ g ≤ 23) (distinct : d ≠ f) :
    a = m ∧ b = 0 := by
  sorry

/-- Midpoint relations propagate for a single transition with restricted digits. -/
theorem hilbert_seven_midpoint_step (a b c a' b' c' da db dc : ℤ)
    (midpoint : a + c = 2 * b)
    (ha : 65536 * a' = 78125 * a + da)
    (hb : 65536 * b' = 78125 * b + db)
    (hc : 65536 * c' = 78125 * c + dc)
    (ra : 21 ≤ da ∧ da ≤ 23) (rb : 21 ≤ db ∧ db ≤ 23)
    (rc : 21 ≤ dc ∧ dc ≤ 23) : a' + c' = 2 * b' := by
  sorry

/-- Four equally spaced seeds surviving T normalized transitions force the initial gap to be divisible by 65536 to the power T. -/
theorem hilbert_seven_four_seed_gap (u d : Fin 4 → ℕ → ℤ) (T : ℕ)
    (ap₁ : u 0 0 + u 2 0 = 2 * u 1 0) (ap₂ : u 1 0 + u 3 0 = 2 * u 2 0)
    (step : ∀ a i, i < T → 65536 * u a (i+1) = 78125 * u a i + d a i)
    (digits : ∀ a i, i < T → 21 ≤ d a i ∧ d a i ≤ 23) :
    (65536 : ℤ)^T ∣ u 1 0 - u 0 0 := by
  sorry

/-- The finite seven-transition certificate gives an explicit lower bound on the original seed. -/
theorem hilbert_seven_original_seed_lower_bound (n : ℕ) (u d : ℕ → ℕ)
    (shift : n + 7 = 4 ^ 7 * u 0) (positive : 0 < u 0)
    (step : ∀ i < 7, 65536 * u (i + 1) = 78125 * u i + d i)
    (digits : ∀ i < 7, 21 ≤ d i ∧ d i ≤ 23) :
    91026764661237658433659094595125241 ≤ n := by
  sorry

end Papers.manoharan_hilbert_affine_rigidity
