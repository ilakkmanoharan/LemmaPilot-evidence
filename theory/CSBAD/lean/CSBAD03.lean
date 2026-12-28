import Std
namespace CSBAD03
def clock (increments : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => clock increments n + increments n

/-- Positive local increments imply strict local order. -/
theorem clock_step_strict (inc : Nat → Nat) (h : ∀ n, 0 < inc n)
    (n : Nat) : clock inc n < clock inc (n+1) := by
  simp only [clock]
  have := h n
  omega

/-- Pointwise slower increments imply a slower cumulative local clock. -/
theorem clock_comparison (a b : Nat → Nat) (h : ∀ n, a n ≤ b n) :
    ∀ n, clock a n ≤ clock b n := by
  intro n
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    simp only [clock]
    exact Nat.add_le_add ih (h n)
#print axioms clock_step_strict
#print axioms clock_comparison
end CSBAD03
