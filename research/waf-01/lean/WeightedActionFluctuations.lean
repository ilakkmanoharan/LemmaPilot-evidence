import Mathlib

namespace WeightedActionFluctuations

/-- Scalar consequence of the two radial integration-by-parts moment inequalities. -/
theorem radial_second_moment (r m₁ m₂ : ℝ) (hr : 0 < r)
    (h₁ : r*m₁ ≤ 3/2) (h₂ : r*m₂ ≤ (5/2)*m₁) :
    r^2*m₂ ≤ 15/4 := by
  have h := mul_le_mul_of_nonneg_left h₂ hr.le
  linarith [show r*(r*m₂) = r^2*m₂ by ring,
            show r*((5/2)*m₁) = (5/2)*(r*m₁) by ring]

/-- The SU(2) vector wedge bound in terms of squared chord and dot product. -/
theorem chord_wedge (d : ℝ) :
    1-d^2 ≤ 2*(1-d) := by
  nlinarith [sq_nonneg (1-d)]

/-- Nonnegative numerator and denominator comparison for the anisotropic bound. -/
theorem ratio_budget (n N r s : ℝ) (hr : 0 < r) (hrs : r ≤ s)
    (hn : 0 ≤ n) (hN : n ≤ N) : n/s ≤ N/r := by
  apply (div_le_div_iff₀ (lt_of_lt_of_le hr hrs) hr).2
  exact le_trans (mul_le_mul_of_nonneg_right hN hr.le)
    (mul_le_mul_of_nonneg_left hrs (le_trans hn hN))

/-- Exact upper norm-deficit rate for the two-sided bounded Wilson fields. -/
theorem norm_deficit (r s t b : ℝ) (ht : t ≤ 2*r+s) (hs : s ≤ b) :
    t+s-2*r ≤ 2*b := by linarith

/-- One backward weighted Bellman step, including exceptional prefixes. -/
theorem weighted_bellman_step {ι : Type*} (I : Finset ι)
    (w r v : ι → ℝ) (C M : ℝ)
    (hw : ∀ i ∈ I, 0 ≤ w i*r i) (hv : ∀ i ∈ I, v i ≤ M)
    (hC : ∑ i ∈ I, w i*r i ≤ C) (hM : 0 ≤ M) :
    ∑ i ∈ I, w i*r i*v i ≤ C*M := by
  calc
    ∑ i ∈ I, w i*r i*v i ≤ ∑ i ∈ I, (w i*r i)*M :=
      Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left (hv i hi) (hw i hi))
    _ = (∑ i ∈ I, w i*r i)*M := by rw [Finset.sum_mul]
    _ ≤ C*M := mul_le_mul_of_nonneg_right hC hM

/-- Rare exceptional atoms may have small mass but unbounded quadratic cost. -/
theorem rare_atom_cost (n : ℝ) (hn : 0 < n) :
    (1-1/n^2) + (1/n^2)*n^3 = 1-1/n^2+n := by
  field_simp [ne_of_gt hn] <;> ring

/-- Cross term estimate gives a normalized two-block Gram margin. -/
theorem gram_margin (x y k c : ℝ) (hk : 0 ≤ k) (hc : c ≤ k*x*y) :
    x^2+y^2-2*c ≥ (1-k)*(x^2+y^2) := by
  have h := mul_nonneg hk (sq_nonneg (x-y))
  nlinarith [show k*(x-y)^2 = k*x^2+k*y^2-2*(k*x*y) by ring]

#print axioms radial_second_moment
#print axioms chord_wedge
#print axioms ratio_budget
#print axioms norm_deficit
#print axioms weighted_bellman_step
#print axioms rare_atom_cost
#print axioms gram_margin

end WeightedActionFluctuations
