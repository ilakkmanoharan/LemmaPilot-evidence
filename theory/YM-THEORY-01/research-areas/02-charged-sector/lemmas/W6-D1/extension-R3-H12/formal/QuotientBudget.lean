import Mathlib

namespace WilsonQuotient
-- Scalar bookkeeping only: does not formalize Haar disintegration.
theorem quotient_budget_mono (β d₀ dR : ℝ)
    (hβ : 0 ≤ β) (h : d₀ ≤ dR) :
    2 * β * d₀ ≤ 2 * β * dR := by
  exact mul_le_mul_of_nonneg_left h (by positivity)

theorem quotient_exact_zero (β : ℝ) : 2 * β * (0 : ℝ) = 0 := by
  ring
end WilsonQuotient

#print axioms WilsonQuotient.quotient_budget_mono
#print axioms WilsonQuotient.quotient_exact_zero
