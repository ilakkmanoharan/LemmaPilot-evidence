import Mathlib

namespace W6E1R2H4

/-- Candidate: scalar algebra after the split Cauchy--Schwarz estimate.
    The measure-theoretic premises are not formalized here. -/
theorem refinedChargedBoundAlgebra
    (a k z e : ℝ)
    (hk : 0 < k) (hz : 0 ≤ z)
    (hzsq : z ^ 2 = k * (1 - a))
    (hsq : a * k * (1 - e) ≤ (1 + z) ^ 2 * e) :
    a * k / (1 + k + 2 * z) ≤ e := by
  have hp : 0 < 1 + k + 2 * z := by linarith
  apply (div_le_iff₀ hp).2
  have haux : a * k + (1 + z) ^ 2 = 1 + k + 2 * z := by
    nlinarith [hzsq]
  calc
    a * k = a * k * (1 - e) + a * k * e := by ring
    _ ≤ (1 + z) ^ 2 * e + a * k * e := add_le_add_right hsq _
    _ = (a * k + (1 + z) ^ 2) * e := by ring
    _ = e * (1 + k + 2 * z) := by rw [haux]; ring

#print axioms W6E1R2H4.refinedChargedBoundAlgebra

end W6E1R2H4
