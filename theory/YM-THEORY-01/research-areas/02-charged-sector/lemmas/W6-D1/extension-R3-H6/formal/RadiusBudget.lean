import Mathlib

namespace WilsonAdaptiveRadial

-- Algebraic support, not a formalization of Haar, Gamma, or conditional KL.
theorem adaptive_radial {b absCost relCost : ℝ}
    (ha : b ≤ absCost) (hr : b ≤ relCost) :
    b ≤ min absCost relCost := le_min ha hr

theorem adaptive_total {b absCost relCost ang angBound total : ℝ}
    (ha : b ≤ absCost) (hr : b ≤ relCost) (hg : ang ≤ angBound)
    (ht : total = b + ang) : total ≤ min absCost relCost + angBound := by
  rw [ht]
  exact add_le_add (adaptive_radial ha hr) hg

end WilsonAdaptiveRadial
#print axioms WilsonAdaptiveRadial.adaptive_radial
#print axioms WilsonAdaptiveRadial.adaptive_total
