import Mathlib
namespace WilsonCurvatureBudget

-- Scoped scalar candidates. No Haar, Bregman, conditional probability or physical path definition.
theorem global_cost (D d2 : ℝ) (h : D ≤ d2 / 8)
    (hd : 0 ≤ d2) : D ≤ d2 / 2 := by linarith

theorem bad_staple_cost (D β S k : ℝ) (hβ : 0 ≤ β)
    (hS : 0 ≤ S) (hk : 0 ≤ k) (hSk : S ≤ 2*k)
    (hD : D ≤ β^2*S^2/8) : D ≤ β^2*k^2/2 := by
  have hsq : S^2 ≤ 4*k^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hSk) (add_nonneg (show 0 ≤ 2*k from by positivity) hS)]
  have hmul := mul_le_mul_of_nonneg_left hsq (sq_nonneg β)
  nlinarith

theorem aggregate_budget (D I R G P good bad : ℝ)
    (hD : D ≤ I+R+G+P) (hG : G ≤ good) (hP : P ≤ bad) :
    D ≤ I+R+good+bad := by linarith

end WilsonCurvatureBudget
#print axioms WilsonCurvatureBudget.global_cost
#print axioms WilsonCurvatureBudget.bad_staple_cost
#print axioms WilsonCurvatureBudget.aggregate_budget
