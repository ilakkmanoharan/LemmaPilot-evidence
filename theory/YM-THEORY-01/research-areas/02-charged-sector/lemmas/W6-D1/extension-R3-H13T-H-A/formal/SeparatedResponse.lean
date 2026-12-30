import Mathlib

namespace WilsonSeparatedResponse

/-- Exact scalar coefficient in the separated-response variance formula. -/
theorem response_square (beta x y J : ℝ)
    (h : y - x = 4 * beta^2 * J) :
    (y - x)^2 = 16 * beta^4 * J^2 := by
  rw [h]
  ring

/-- Finite sum version of the exact response-square identity. -/
theorem response_sum {ι : Type*} (S : Finset ι) (beta : ℝ)
    (d J : ι → ℝ) (h : ∀ i ∈ S, d i = 4 * beta^2 * J i) :
    (∑ i ∈ S, (d i)^2) = 16 * beta^4 * (∑ i ∈ S, (J i)^2) := by
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  rw [h i hi]
  ring

/-- Row majorization for nonnegative interaction coefficients. -/
theorem row_majorant {ι : Type*} (S : Finset ι) (c x : ι → ℝ)
    (q M : ℝ) (hc : ∀ i ∈ S, 0 ≤ c i)
    (hx : ∀ i ∈ S, x i ≤ M) (hM : 0 ≤ M)
    (hq : (∑ i ∈ S, c i) ≤ q) :
    (∑ i ∈ S, c i * x i) ≤ q * M := by
  calc
    (∑ i ∈ S, c i * x i) ≤ ∑ i ∈ S, c i * M :=
      Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left (hx i hi) (hc i hi))
    _ = (∑ i ∈ S, c i) * M := by rw [Finset.sum_mul]
    _ ≤ q * M := mul_le_mul_of_nonneg_right hq hM

/-- Arithmetic monotonicity used when inserting a common-overlap lower bound.
    The analytic W6-E1 coercivity theorem is an independent premise. -/
theorem overlap_gap_mono (alpha A k : ℝ)
    (hA : 0 ≤ A) (h : A ≤ alpha) (hk : 0 ≤ k) :
    A * k / (4 + A) ≤ alpha * k / (4 + alpha) := by
  have h1 : 0 < 4 + A := by linarith
  have h2 : 0 < 4 + alpha := by linarith
  apply (div_le_div_iff₀ h1 h2).2
  have h3 : 0 ≤ (alpha - A) * k := mul_nonneg (sub_nonneg.mpr h) hk
  nlinarith

#print axioms response_square
#print axioms response_sum
#print axioms row_majorant
#print axioms overlap_gap_mono
end WilsonSeparatedResponse
