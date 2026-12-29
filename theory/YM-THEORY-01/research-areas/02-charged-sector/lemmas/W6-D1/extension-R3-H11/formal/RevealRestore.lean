import Mathlib

namespace WilsonRevealRestore

/-- Scalar comparison only, after the six-plaquette incidence bound is given. -/
theorem restoration_bound (d0 dR residual q : Nat)
    (h₀ : d0 ≤ dR) (h₁ : dR ≤ residual)
    (h₂ : residual ≤ d0 + 6 * q) :
    d0 ≤ dR ∧ dR ≤ d0 + 6 * q := by
  exact ⟨h₀, h₁.trans h₂⟩

/-- Vanishing repair cost forces equality once the scalar bound is established. -/
theorem exact_of_zero (d0 dR q : Nat)
    (h₀ : d0 ≤ dR) (h₁ : dR ≤ d0 + 6 * q)
    (hq : q = 0) : dR = d0 := by
  apply Nat.le_antisymm
  simpa [hq] using h₁
  exact h₀

end WilsonRevealRestore

#print axioms WilsonRevealRestore.restoration_bound
#print axioms WilsonRevealRestore.exact_of_zero
