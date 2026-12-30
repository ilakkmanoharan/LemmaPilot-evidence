import Mathlib

namespace WilsonCutScoreBudget

/-- Pure scalar bookkeeping: uncorrelated squared scores are assumed,
not established by this declaration. -/
theorem average_bound (b v endpoint averaged : ℝ)
    (hb : 0 < b) (hproj : endpoint ≤ averaged)
    (hvariance : b * averaged = v) : endpoint ≤ v / b := by
  apply (le_div_iff₀ hb).2
  calc
    endpoint * b ≤ averaged * b := mul_le_mul_of_nonneg_right hproj (le_of_lt hb)
    _ = v := by rw [mul_comm averaged b, hvariance]

/-- Exact two-component mixture identity after abstract density algebra. -/
theorem half_mixture_square (x y : ℝ) :
    ((x + y) / 2)^2 = (x^2 + y^2)/2 - (x-y)^2/4 := by
  ring

end WilsonCutScoreBudget

#print axioms WilsonCutScoreBudget.average_bound
#print axioms WilsonCutScoreBudget.half_mixture_square
