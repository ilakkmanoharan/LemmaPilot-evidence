import Mathlib

namespace WilsonLocalCongestion

-- Candidate only: local scalar inequality, not a formal graph theorem.
theorem shared_load_le (r₁ r₂ b : ℝ) (h₁ : r₁ ≤ b) (h₂ : r₂ ≤ b) :
    r₁ + r₂ ≤ 2 * b := by
  linarith

end WilsonLocalCongestion
