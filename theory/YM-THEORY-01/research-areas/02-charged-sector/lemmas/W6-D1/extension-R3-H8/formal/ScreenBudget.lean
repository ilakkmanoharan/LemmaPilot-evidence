import Mathlib

namespace WilsonScreen

/-- Scalar incident-plaquette cost, not the Gibbs/specification theorem. -/
theorem affected_square_le {m d : ℝ} (hm : 0 ≤ m) (hmd : m ≤ d) :
    m ^ 2 ≤ d * m := by
  simpa [pow_two] using mul_le_mul_of_nonneg_right hmd hm

/-- Summing an observed-coordinate cost envelope; the envelope is an assumption. -/
theorem observed_cost_le {ι : Type*} (s : Finset ι) (c d : ι → ℝ) (k : ℝ)
    (h : ∀ i ∈ s, c i ≤ k * d i) :
    ∑ i ∈ s, c i ≤ k * ∑ i ∈ s, d i := by
  calc
    ∑ i ∈ s, c i ≤ ∑ i ∈ s, k * d i := Finset.sum_le_sum h
    _ = k * ∑ i ∈ s, d i := by rw [Finset.mul_sum]

#print axioms affected_square_le
#print axioms observed_cost_le
end WilsonScreen
