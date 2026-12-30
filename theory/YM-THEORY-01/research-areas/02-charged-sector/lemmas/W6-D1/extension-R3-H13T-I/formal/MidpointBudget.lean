import Mathlib

namespace WilsonMidpoint

-- Scalar two-edge bound. It is not a theorem about Wilson Haar integration.
theorem two_edge_good (a b r : ℝ) (ha : 0 ≤ a) (hb : b ≤ r)
    (har : a ≤ r) (hr : 0 ≤ r) : a * b ≤ r ^ 2 := by
  calc
    a * b ≤ a * r := mul_le_mul_of_nonneg_left hb ha
    _ ≤ r * r := mul_le_mul_of_nonneg_right har hr
    _ = r ^ 2 := by ring

-- Conditional Bernoulli mixture bound, assuming the actual conditional
-- probability lower bound p and an upper bound u on the good pair.
theorem conditional_mixture (q p u : ℝ) (hpq : p ≤ q) (hu : u ≤ 1) :
    q * u + (1 - q) ≤ 1 - p * (1 - u) := by
  have h := mul_nonneg (sub_nonneg.mpr hpq) (sub_nonneg.mpr hu)
  nlinarith

#print axioms two_edge_good
#print axioms conditional_mixture

end WilsonMidpoint
