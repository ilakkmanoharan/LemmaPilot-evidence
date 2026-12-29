import Mathlib

namespace WilsonCube

/-- Scalar constant interval only; no SU(2) or cube identity is formalized here. -/
theorem sharp_constant_bounds : 0 < 6 - 3 * Real.sqrt 3 ∧ 6 - 3 * Real.sqrt 3 < 1 := by
  have hs : 0 ≤ Real.sqrt (3 : ℝ) := Real.sqrt_nonneg _
  have hsq : (Real.sqrt (3 : ℝ)) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hlo : (5 : ℝ) / 3 < Real.sqrt 3 := by
    by_contra! h
    have hp := mul_nonneg (sub_nonneg.mpr h) (add_nonneg (by norm_num : (0 : ℝ) ≤ 5 / 3) hs)
    nlinarith [hp]
  have hhi : Real.sqrt (3 : ℝ) < 2 := by
    by_contra! h
    have hp := mul_nonneg (sub_nonneg.mpr h) (add_nonneg hs (by norm_num : (0 : ℝ) ≤ 2))
    nlinarith [hp]
  constructor <;> linarith

/-- The local-to-global scalar implication assumes the incidence sum bound. -/
theorem incidence_energy_lower {c n s u : ℝ}
    (hloc : c * n ≤ s) (hinc : s ≤ 4 * u) :
    c * n / 4 ≤ u := by
  linarith

#print axioms sharp_constant_bounds
#print axioms incidence_energy_lower
end WilsonCube
