import Mathlib

/- Complex 2-path matrices: algebraic instrument identities.
   Positivity, density-matrix types and generalized CP channel certification remain open. -/
namespace UPSAMInstruments

abbrev QMatrix := Matrix (Fin 2) (Fin 2) ℂ

def projector (a : Fin 2) : QMatrix :=
  fun i j => if i = a ∧ j = a then 1 else 0

def instrument (a : Fin 2) (ρ : QMatrix) : QMatrix :=
  fun i j => if i = a ∧ j = a then ρ i j else 0

def dephase (t : ℂ) (ρ : QMatrix) : QMatrix :=
  fun i j => if i = j then ρ i j else t * ρ i j

theorem projector_complete : projector 0 + projector 1 = (1 : QMatrix) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [projector, Matrix.one_apply]

theorem projective_sandwich (a : Fin 2) (ρ : QMatrix) :
    projector a * ρ * projector a = instrument a ρ := by
  ext i j
  fin_cases a <;> fin_cases i <;> fin_cases j <;>
    simp [projector, instrument, Matrix.mul_apply, Fin.sum_univ_two]

theorem record_trace_sum (ρ : QMatrix) :
    Matrix.trace (instrument 0 ρ) + Matrix.trace (instrument 1 ρ) = Matrix.trace ρ := by
  simp [Matrix.trace, Matrix.diag, instrument, Fin.sum_univ_two]

theorem dephase_trace (t : ℂ) (ρ : QMatrix) :
    Matrix.trace (dephase t ρ) = Matrix.trace ρ := by
  simp [Matrix.trace, Matrix.diag, dephase]

theorem dephase_compose (s t : ℂ) (ρ : QMatrix) :
    dephase s (dephase t ρ) = dephase (s*t) ρ := by
  ext i j
  by_cases h : i = j
  · simp [dephase, h]
  · simp [dephase, h, mul_assoc]

def dephaseAncilla {ι : Type*} (t : ℂ)
    (ρ : Matrix (Fin 2 × ι) (Fin 2 × ι) ℂ) :
    Matrix (Fin 2 × ι) (Fin 2 × ι) ℂ :=
  fun i j => if i.1 = j.1 then ρ i j else t * ρ i j

def partialTracePath {ι : Type*}
    (ρ : Matrix (Fin 2 × ι) (Fin 2 × ι) ℂ) : Matrix ι ι ℂ :=
  fun i j => ρ (0,i) (0,j) + ρ (1,i) (1,j)

theorem partial_trace_invariance {ι : Type*} (t : ℂ)
    (ρ : Matrix (Fin 2 × ι) (Fin 2 × ι) ℂ) :
    partialTracePath (dephaseAncilla t ρ) = partialTracePath ρ := by
  ext i j
  simp [partialTracePath, dephaseAncilla]

#print axioms projector_complete
#print axioms projective_sandwich
#print axioms record_trace_sum
#print axioms dephase_trace
#print axioms dephase_compose
#print axioms partial_trace_invariance
end UPSAMInstruments
