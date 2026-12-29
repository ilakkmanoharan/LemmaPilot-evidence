import Mathlib

namespace WilsonStapleBudget

-- Scalar support only. It does not encode Haar measure, Wilson paths, or KL divergence.
theorem directional_bound (A s c : ℝ) (hA0 : 0 ≤ A) (hA1 : A ≤ 1)
    (hs : 0 ≤ s) (hc : c ≤ 1) :
    0 ≤ A * s * (1 - c) ∧ A * s * (1 - c) ≤ s * (1 - c) := by
  have h : 0 ≤ s * (1 - c) := mul_nonneg hs (sub_nonneg.mpr hc)
  constructor
  · rw [mul_assoc]
    exact mul_nonneg hA0 h
  · calc
      A * s * (1 - c) = A * (s * (1 - c)) := mul_assoc A s (1-c)
      _ ≤ 1 * (s * (1 - c)) := mul_le_mul_of_nonneg_right hA1 h
      _ = s * (1 - c) := one_mul _

theorem angular_radial_budget (D B A r s c : ℝ)
    (hD : D = B + A * s * (1 - c))
    (hB : B ≤ (s-r)^2 / 2)
    (hA0 : 0 ≤ A) (hA1 : A ≤ 1) (hs : 0 ≤ s) (hc : c ≤ 1) :
    D ≤ (s-r)^2 / 2 + s * (1 - c) := by
  rw [hD]
  exact add_le_add hB (directional_bound A s c hA0 hA1 hs hc).2

theorem equal_radius_cost (A r c d2 : ℝ)
    (h : d2 = 2 * (1-c)) :
    A * r * (1-c) = A * r * d2 / 2 := by
  rw [h]
  ring

end WilsonStapleBudget

#print axioms WilsonStapleBudget.directional_bound
#print axioms WilsonStapleBudget.angular_radial_budget
#print axioms WilsonStapleBudget.equal_radius_cost
