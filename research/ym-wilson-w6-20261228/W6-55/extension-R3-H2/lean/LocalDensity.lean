import Mathlib

namespace W655R3H2

/-- Scalar part of a two-future-direction decomposition.
This candidate is not the full Wightman density theorem. -/
theorem futureTimeChoice (t r T : ℝ) (hr : 0 ≤ r)
    (hT : |t| + r < T) : 0 < T ∧ r < t + T := by
  have ht : -|t| ≤ t := neg_abs_le t
  have ha : 0 ≤ |t| := abs_nonneg t
  constructor <;> linarith

/-- If each line has a zero-extension property, a rectangle of zeros
propagates first horizontally and then vertically.
The one-variable analytic uniqueness premises are not proved here. -/
theorem propagateRectangle
    (F : ℝ → ℝ → ℂ) (δ : ℝ)
    (localZero : ∀ t s : ℝ, |t| < δ → |s| < δ → F t s = 0)
    (extendFirst : ∀ s : ℝ, (∀ t : ℝ, |t| < δ → F t s = 0) →
        ∀ t : ℝ, F t s = 0)
    (extendSecond : ∀ t : ℝ, (∀ s : ℝ, |s| < δ → F t s = 0) →
        ∀ s : ℝ, F t s = 0) :
    ∀ t s : ℝ, F t s = 0 := by
  intro t s
  have h : ∀ s' : ℝ, |s'| < δ → F t s' = 0 := by
    intro s' hs
    exact extendFirst s' (fun t' ht => localZero t' s' ht hs) t
  exact extendSecond t h s

#print axioms futureTimeChoice
#print axioms propagateRectangle
end W655R3H2
