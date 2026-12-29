import Mathlib

open scoped Matrix ComplexOrder
namespace UPSAMProjectors

abbrev QMatrix := Matrix (Fin 2) (Fin 2) ℂ

def projector (a : Fin 2) : QMatrix :=
  fun i j => if i = a ∧ j = a then 1 else 0

theorem projector_idempotent (a : Fin 2) :
    projector a * projector a = projector a := by
  ext i j
  fin_cases a <;> fin_cases i <;> fin_cases j <;>
    simp [projector, Matrix.mul_apply, Fin.sum_univ_two]

theorem projector_self_adjoint (a : Fin 2) :
    (projector a)ᴴ = projector a := by
  ext i j
  fin_cases a <;> fin_cases i <;> fin_cases j <;>
    simp [projector, Matrix.conjTranspose_apply]

theorem selected_outcome_positive (a : Fin 2) (ρ : QMatrix)
    (hρ : ρ.PosSemidef) : (projector a * ρ * projector a).PosSemidef := by
  simpa only [projector_self_adjoint] using
    hρ.mul_mul_conjTranspose_same (projector a)

#print axioms projector_idempotent
#print axioms projector_self_adjoint
#print axioms selected_outcome_positive
end UPSAMProjectors
