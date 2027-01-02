import Mathlib

namespace WilsonOverlap

theorem likelihood_product (l r : ℝ) (hs : l + r = 2) (hle : l ≤ r) :
    l * r = l * (2 - l) := by
  have hr : r = 2 - l := by linarith
  rw [hr]

theorem quadratic_monotone (a b : ℝ) (hab : a ≤ b) (hb : b ≤ 1) :
    a * (2 - a) ≤ b * (2 - b) := by
  have h : 0 ≤ (b - a) * (2 - a - b) := by
    apply mul_nonneg <;> linarith
  nlinarith

theorem event_overlap (cA cAc qA pAc eps : ℝ)
    (hA : cA ≤ qA) (hAc : cAc ≤ pAc)
    (hq : qA ≤ eps) (hp : pAc ≤ eps) :
    cA + cAc ≤ 2 * eps := by linarith

theorem error_product (alpha eps : ℝ) (ha : alpha ≤ 2 * eps)
    (he : eps ≤ 1 / 2) :
    alpha * (2 - alpha) ≤ 4 * eps * (1 - eps) := by
  have h := quadratic_monotone alpha (2 * eps) ha (by linarith)
  nlinarith

theorem binary_sharp_product (u : ℝ) :
    (2 * u) * (2 * (1-u)) = (2*u) * (2 - 2*u) := by ring

#print axioms likelihood_product
#print axioms quadratic_monotone
#print axioms event_overlap
#print axioms error_product
#print axioms binary_sharp_product
end WilsonOverlap
