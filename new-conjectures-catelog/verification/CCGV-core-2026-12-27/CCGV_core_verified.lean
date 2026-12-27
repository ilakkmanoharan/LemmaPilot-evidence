import Lean

namespace CCGVCore

/-- Cross-multiplied exact scalar recurrence. p and q are natural scale factors. -/
theorem scaled_radial_recurrence (r : Nat → Nat) (p q : Nat)
    (h : ∀ n, q * r (n + 1) = p * r n) (n : Nat) :
    q ^ n * r n = p ^ n * r 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      q ^ (n + 1) * r (n + 1) = q ^ n * (q * r (n + 1)) := by
        rw [Nat.pow_succ]
        ac_rfl
      _ = q ^ n * (p * r n) := by rw [h n]
      _ = p * (q ^ n * r n) := by ac_rfl
      _ = p * (p ^ n * r 0) := by rw [ih]
      _ = p ^ (n + 1) * r 0 := by rw [Nat.pow_succ]; ac_rfl

/-- Cross-multiplied scalar upper bound; no division or positive denominator is needed. -/
theorem scaled_radial_bound (r : Nat → Nat) (p q : Nat)
    (h : ∀ n, q * r (n + 1) ≤ p * r n) (n : Nat) :
    q ^ n * r n ≤ p ^ n * r 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      q ^ (n + 1) * r (n + 1) = q ^ n * (q * r (n + 1)) := by
        rw [Nat.pow_succ]
        ac_rfl
      _ ≤ q ^ n * (p * r n) := Nat.mul_le_mul_left _ (h n)
      _ = p * (q ^ n * r n) := by ac_rfl
      _ ≤ p * (p ^ n * r 0) := Nat.mul_le_mul_left _ ih
      _ = p ^ (n + 1) * r 0 := by rw [Nat.pow_succ]; ac_rfl

theorem radial_scale_commutes (p scale r : Nat) :
    p * (scale * r) = scale * (p * r) := by ac_rfl

end CCGVCore

#print axioms CCGVCore.scaled_radial_recurrence
#print axioms CCGVCore.scaled_radial_bound
#print axioms CCGVCore.radial_scale_commutes
