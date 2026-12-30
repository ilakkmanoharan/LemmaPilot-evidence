import Mathlib
namespace WilsonLocalOccupation
-- Candidate only: no trusted Lean executable or axiom verdict.
theorem survival_step (s r a b : ℝ) (hs : 0 ≤ s) (hab : a ≤ b)
    (h : r ≤ s * a) : r ≤ s * b :=
  le_trans h (mul_le_mul_of_nonneg_left hab hs)
theorem loss_from_norm (r k : ℝ) (hk : k ≤ r) (hn : 0 ≤ k) :
    1 - r ^ 2 ≤ 1 - k ^ 2 := by
  have hr : 0 ≤ r := le_trans hn hk
  nlinarith [mul_nonneg (sub_nonneg.mpr hk) (add_nonneg hr hn)]
#print axioms survival_step
#print axioms loss_from_norm
end WilsonLocalOccupation
