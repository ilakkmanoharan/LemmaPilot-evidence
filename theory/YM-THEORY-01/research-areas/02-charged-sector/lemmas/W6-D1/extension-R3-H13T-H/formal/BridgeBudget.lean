import Mathlib

namespace WilsonBridge

/-- Two positive (or nonnegative) paired orbit weights with bounded odds
give a scaled bound on absolute character contrast. -/
theorem pair_contrast_scaled (a b K : ℝ)
    (hab : a ≤ K*b) (hba : b ≤ K*a) :
    (K+1) * |a-b| ≤ (K-1)*(a+b) := by
  by_cases h : 0 ≤ a-b
  · rw [abs_of_nonneg h]
    nlinarith
  · rw [abs_of_nonpos (le_of_not_ge h)]
    nlinarith

/-- One product step in the absolute signed-kernel majorant.
The analytic integration and sector projection are separate. -/
theorem product_majorant (x y c d u v : ℝ)
    (hc : 0 ≤ c) (hu : 0 ≤ u)
    (hx : |x| ≤ c*u) (hy : |y| ≤ d*v) :
    |x*y| ≤ (c*d)*(u*v) := by
  rw [abs_mul]
  calc
    |x| * |y| ≤ (c*u)*(d*v) :=
      mul_le_mul hx hy (abs_nonneg _) (mul_nonneg hc hu)
    _ = (c*d)*(u*v) := by ring

/-- If the normalized numerator and denominator have separate
character-sum bounds, the cross-multiplied prefix contrast is bounded. -/
theorem prefix_contrast_scaled (n d z eta theta : ℝ)
    (he : 0 ≤ eta) (ht : theta ≤ 1)
    (hn : |n| ≤ eta*z) (hd : (1-theta)*z ≤ d) :
    (1-theta)*|n| ≤ eta*d := by
  calc
    (1-theta)*|n| ≤ (1-theta)*(eta*z) :=
      mul_le_mul_of_nonneg_left hn (sub_nonneg.mpr ht)
    _ = eta*((1-theta)*z) := by ring
    _ ≤ eta*d := mul_le_mul_of_nonneg_left hd he

#print axioms pair_contrast_scaled
#print axioms product_majorant
#print axioms prefix_contrast_scaled
end WilsonBridge
