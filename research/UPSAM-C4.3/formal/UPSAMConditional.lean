import Mathlib

open scoped Matrix ComplexOrder BigOperators
namespace UPSAMConditional
variable {n : Type*} [Fintype n]

theorem positive_scalar_preserves_psd (A : Matrix n n ℂ) (hA : A.PosSemidef)
    (c : ℂ) (hc : 0 ≤ c) : (c • A).PosSemidef := by
  constructor
  · change (c • A)ᴴ = c • A
    rw [Matrix.conjTranspose_smul, hA.isHermitian.eq]
    have hstar : star c = c := IsSelfAdjoint.of_nonneg hc
    rw [hstar]
  · intro x
    rw [Matrix.smul_mulVec_assoc, dotProduct_smul, smul_eq_mul]
    exact mul_nonneg hc (hA.2 x)

noncomputable def normalizeOutcome (p : ℝ) (A : Matrix n n ℂ) : Matrix n n ℂ :=
  ((↑(p⁻¹) : ℂ)) • A

theorem outcome_trace_normalized (p : ℝ) (hp : 0 < p) (A : Matrix n n ℂ)
    (ht : Matrix.trace A = (p : ℂ)) :
    Matrix.trace (normalizeOutcome p A) = 1 := by
  rw [normalizeOutcome, Matrix.trace_smul, ht, smul_eq_mul, Complex.ofReal_inv]
  exact inv_mul_cancel₀ (by exact_mod_cast (ne_of_gt hp))

theorem conditional_density (p : ℝ) (hp : 0 < p) (A : Matrix n n ℂ)
    (hA : A.PosSemidef) (ht : Matrix.trace A = (p : ℂ)) :
    (normalizeOutcome p A).PosSemidef ∧ Matrix.trace (normalizeOutcome p A) = 1 := by
  refine ⟨?_, outcome_trace_normalized p hp A ht⟩
  exact positive_scalar_preserves_psd A hA _ (Complex.zero_le_real.mpr (inv_nonneg.mpr hp.le))

#print axioms positive_scalar_preserves_psd
#print axioms outcome_trace_normalized
#print axioms conditional_density
end UPSAMConditional
