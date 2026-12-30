import Mathlib

namespace WilsonCycleTube

-- Coordinates in the fixed-axis quaternion model. No measure-theoretic claim.
theorem plus_minus_squares (a b c d : ℝ)
    (h : a^2 + b^2 + c^2 + d^2 = 1) :
    4 * (b^2 + c^2) + 4 * (a^2 + d^2) = 4 := by
  nlinarith

-- Exact squared-norm lower bound when two untwisted holonomies are i and j.
theorem two_axis_squared_obstruction (u v w : ℝ)
    (h : u^2 + v^2 + w^2 = 1) :
    4 ≤ 4 * (1-u^2) + 4 * (1-v^2) := by
  nlinarith [sq_nonneg w]

theorem sum_defects_ge_two (d e : ℝ) (hd : 0 ≤ d) (he : 0 ≤ e)
    (h : 4 ≤ d^2 + e^2) : 2 ≤ d+e := by
  by_contra! hn
  have hp : 0 ≤ d*e := mul_nonneg hd he
  have hpos : 0 < 2+(d+e) := by linarith
  have hmul := mul_pos (sub_pos.mpr hn) hpos
  nlinarith

#print axioms plus_minus_squares
#print axioms two_axis_squared_obstruction
#print axioms sum_defects_ge_two

end WilsonCycleTube
