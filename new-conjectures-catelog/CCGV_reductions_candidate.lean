import Mathlib

/-! Candidate supporting algebra, NOT kernel-checked in this environment.
No physical hypothesis is discharged by these statements. -/
namespace CCGV

theorem scalar_radial_recurrence (r : ℕ → ℝ) (q : ℝ)
    (h : ∀ n, r (n + 1) = q * r n) (n : ℕ) :
    r n = q ^ n * r 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [h n, ih, pow_succ]
    ring

theorem scalar_contraction_bound (r : ℕ → ℝ) (q : ℝ)
    (hq : 0 ≤ q) (h : ∀ n, r (n + 1) ≤ q * r n) (n : ℕ) :
    r n ≤ q ^ n * r 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      r (n + 1) ≤ q * r n := h n
      _ ≤ q * (q ^ n * r 0) := mul_le_mul_of_nonneg_left ih hq
      _ = q ^ (n + 1) * r 0 := by rw [pow_succ]; ring

theorem scalar_energy_flux_bound (a b : ℝ) :
    2 * a * b ≤ a ^ 2 + b ^ 2 := by
  nlinarith [sq_nonneg (a - b)]

theorem scaling_commutes (q L x : ℝ) :
    q * (L * x) = L * (q * x) := by ring

end CCGV

#print axioms CCGV.scalar_radial_recurrence
#print axioms CCGV.scalar_contraction_bound
#print axioms CCGV.scalar_energy_flux_bound
#print axioms CCGV.scaling_commutes
