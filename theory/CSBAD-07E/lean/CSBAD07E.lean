import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
namespace CSBAD07E
-- Contracted local Noether identity, assuming the differential reduction.
theorem on_shell_conservation (eq d : ℝ) (h : eq = 0) : eq * d = 0 := by simp [h]
-- An eliminated residual coefficient is unique if the calibrated contrast is nonzero.
theorem identifiable (k a b : ℝ) (hk : k ≠ 0) (h : k*a = k*b) : a=b := by
  exact mul_left_cancel₀ hk h
theorem confounded (a a' b k : ℝ) : k*a + b = k*a' + (b+k*(a-a')) := by ring
theorem projected_model (x1 x2 b1 b2 beta alpha k : ℝ)
    (h : x1-x2=k) (hb : b1=b2) :
    (beta*b1+alpha*x1)-(beta*b2+alpha*x2)=alpha*k := by
  rw [hb]; nlinarith [congrArg (fun z : ℝ => alpha*z) h]
-- Deterministic interval for the unknown signed coupling; noise event enters as hypothesis.
theorem bounded_interval (a k s e : ℝ) (hk : 0 < k)
    (h : |s-k*a| ≤ e) : (s-e)/k ≤ a ∧ a ≤ (s+e)/k := by
  have h' := abs_le.mp h
  constructor
  · apply (div_le_iff₀ hk).2; linarith
  · apply (le_div_iff₀ hk).2; linarith
theorem budget_add (x y a b : ℝ) (hx : |x|≤a) (hy : |y|≤b) : |x+y|≤a+b :=
  (abs_add_le x y).trans (add_le_add hx hy)
theorem robust_upper (s a k e : ℝ) (hk : 0 < k)
    (h : |s-k*a| ≤ e) : |a| ≤ (|s|+e)/k := by
  apply (le_div_iff₀ hk).2
  have h1 : |k*a| ≤ |s|+e := by
    have ht := abs_add_le s (k*a-s)
    rw [show s+(k*a-s)=k*a by ring] at ht
    have h2 : |k*a-s| ≤ e := by rw [abs_sub_comm]; exact h
    exact ht.trans (add_le_add (le_refl |s|) h2)
  rw [abs_mul, abs_of_pos hk] at h1
  linarith
theorem standardized_sensitivity (sigma k1 k2 : ℝ) (hs : 0≤sigma)
    (h1 : 0<k1) (h2 : k1≤k2) : sigma/k2 ≤ sigma/k1 := by
  exact div_le_div_of_nonneg_left hs h1 h2
#print axioms on_shell_conservation
#print axioms identifiable
#print axioms confounded
#print axioms projected_model
#print axioms bounded_interval
#print axioms budget_add
#print axioms robust_upper
#print axioms standardized_sensitivity
end CSBAD07E
