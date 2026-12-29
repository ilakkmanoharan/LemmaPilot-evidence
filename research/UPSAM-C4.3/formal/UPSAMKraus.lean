import Mathlib

open scoped Matrix BigOperators ComplexOrder Kronecker
namespace UPSAMKraus

variable {n k : Type*} [Fintype n] [Fintype k]

noncomputable def krausMap (K : k → Matrix n n ℂ) (ρ : Matrix n n ℂ) : Matrix n n ℂ :=
  ∑ i, K i * ρ * (K i)ᴴ

theorem kraus_positive (K : k → Matrix n n ℂ) (ρ : Matrix n n ℂ)
    (hρ : ρ.PosSemidef) : (krausMap K ρ).PosSemidef := by
  classical
  have h (s : Finset k) : (∑ i ∈ s, K i * ρ * (K i)ᴴ).PosSemidef := by
    induction s using Finset.induction_on with
    | empty => simpa using (Matrix.PosSemidef.zero : (0 : Matrix n n ℂ).PosSemidef)
    | @insert i s hi ih =>
      rw [Finset.sum_insert hi]
      exact (hρ.mul_mul_conjTranspose_same (K i)).add ih
  exact h Finset.univ

theorem kraus_trace_formula (K : k → Matrix n n ℂ) (ρ : Matrix n n ℂ) :
    Matrix.trace (krausMap K ρ) = Matrix.trace ((∑ i, (K i)ᴴ * K i) * ρ) := by
  classical
  calc
    Matrix.trace (krausMap K ρ) = ∑ i, Matrix.trace (K i * ρ * (K i)ᴴ) := by
      simp [krausMap]
    _ = ∑ i, Matrix.trace ((K i)ᴴ * K i * ρ) := by
      apply Finset.sum_congr rfl
      intro i hi
      exact Matrix.trace_mul_cycle (K i) ρ ((K i)ᴴ)
    _ = Matrix.trace ((∑ i, (K i)ᴴ * K i) * ρ) := by
      rw [Finset.sum_mul, Matrix.trace_sum]

theorem kraus_trace_preserving [DecidableEq n] (K : k → Matrix n n ℂ)
    (hK : (∑ i, (K i)ᴴ * K i) = 1) (ρ : Matrix n n ℂ) :
    Matrix.trace (krausMap K ρ) = Matrix.trace ρ := by
  rw [kraus_trace_formula, hK, one_mul]

theorem kraus_density_preserving [DecidableEq n] (K : k → Matrix n n ℂ)
    (hK : (∑ i, (K i)ᴴ * K i) = 1) (ρ : Matrix n n ℂ)
    (hρ : ρ.PosSemidef) (htr : Matrix.trace ρ = 1) :
    (krausMap K ρ).PosSemidef ∧ Matrix.trace (krausMap K ρ) = 1 :=
  ⟨kraus_positive K ρ hρ, (kraus_trace_preserving K hK ρ).trans htr⟩

variable {a : Type*} [Fintype a] [DecidableEq a]

def liftK (A : Matrix n n ℂ) : Matrix (n × a) (n × a) ℂ :=
  A ⊗ₖ (1 : Matrix a a ℂ)

theorem lift_adjoint (A : Matrix n n ℂ) :
    (liftK (a := a) A)ᴴ = liftK Aᴴ := by
  ext ⟨i,x⟩ ⟨j,y⟩
  by_cases h : x = y
  · subst y
    simp [liftK, Matrix.conjTranspose_apply, Matrix.one_apply]
  · have hyx : y ≠ x := Ne.symm h
    simp [liftK, Matrix.conjTranspose_apply, Matrix.one_apply, h, hyx]

theorem lift_mul (A B : Matrix n n ℂ) :
    liftK (a := a) A * liftK B = liftK (A * B) := by
  unfold liftK
  rw [← Matrix.mul_kronecker_mul, one_mul]

theorem ancilla_kraus_complete [DecidableEq n] (K : k → Matrix n n ℂ)
    (hK : (∑ i, (K i)ᴴ * K i) = 1) :
    (∑ i, (liftK (a := a) (K i))ᴴ * liftK (K i)) = 1 := by
  classical
  calc
    (∑ i, (liftK (a := a) (K i))ᴴ * liftK (K i)) =
        ∑ i, liftK ((K i)ᴴ * K i) := by simp only [lift_adjoint, lift_mul]
    _ = liftK (∑ i, (K i)ᴴ * K i) := by
      ext ⟨i,x⟩ ⟨j,y⟩
      simp [liftK, Matrix.kronecker_apply, Matrix.sum_apply, Finset.sum_mul]
    _ = 1 := by rw [hK]; exact Matrix.one_kronecker_one

theorem ancilla_positive (K : k → Matrix n n ℂ)
    (ρ : Matrix (n × a) (n × a) ℂ) (hρ : ρ.PosSemidef) :
    (krausMap (fun i => liftK (K i)) ρ).PosSemidef :=
  kraus_positive _ ρ hρ

theorem ancilla_density_preserving [DecidableEq n] (K : k → Matrix n n ℂ)
    (hK : (∑ i, (K i)ᴴ * K i) = 1) (ρ : Matrix (n × a) (n × a) ℂ)
    (hρ : ρ.PosSemidef) (htr : Matrix.trace ρ = 1) :
    (krausMap (fun i => liftK (K i)) ρ).PosSemidef ∧
      Matrix.trace (krausMap (fun i => liftK (K i)) ρ) = 1 :=
  kraus_density_preserving _ (ancilla_kraus_complete K hK) ρ hρ htr

#print axioms kraus_positive
#print axioms kraus_trace_formula
#print axioms kraus_trace_preserving
#print axioms kraus_density_preserving
#print axioms lift_adjoint
#print axioms lift_mul
#print axioms ancilla_kraus_complete
#print axioms ancilla_positive
#print axioms ancilla_density_preserving
end UPSAMKraus
