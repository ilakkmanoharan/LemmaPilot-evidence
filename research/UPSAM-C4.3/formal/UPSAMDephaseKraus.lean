import Mathlib

open scoped Matrix ComplexOrder
namespace UPSAMDephaseKraus

abbrev QMatrix := Matrix (Fin 2) (Fin 2) ℂ

def K0 (a : ℝ) : QMatrix := fun i j => if i = j then (a : ℂ) else 0

def K1 (b : ℝ) : QMatrix := fun i j =>
  if i = j then (if i = 0 then (b : ℂ) else -(b : ℂ)) else 0

theorem dephase_complete (a b : ℝ) (h : a*a + b*b = 1) :
    (K0 a)ᴴ * K0 a + (K1 b)ᴴ * K1 b = (1 : QMatrix) := by
  have hc : (a : ℂ)*a + (b : ℂ)*b = 1 := by exact_mod_cast h
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [K0, K1, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_two, hc]

def dephase (t : ℝ) (ρ : QMatrix) : QMatrix :=
  fun i j => if i = j then ρ i j else (t : ℂ) * ρ i j

theorem dephase_kraus_formula (a b : ℝ) (h : a*a + b*b = 1) (ρ : QMatrix) :
    K0 a * ρ * (K0 a)ᴴ + K1 b * ρ * (K1 b)ᴴ = dephase (a*a-b*b) ρ := by
  have hc : (a : ℂ)*a + (b : ℂ)*b = 1 := by exact_mod_cast h
  ext i j
  fin_cases i
  · fin_cases j
    · simp [K0, K1, dephase, Matrix.mul_apply, Fin.sum_univ_two] <;>
        linear_combination (ρ 0 0)*hc
    · simp [K0, K1, dephase, Matrix.mul_apply, Fin.sum_univ_two] <;> push_cast <;> ring
  · fin_cases j
    · simp [K0, K1, dephase, Matrix.mul_apply, Fin.sum_univ_two] <;> push_cast <;> ring
    · simp [K0, K1, dephase, Matrix.mul_apply, Fin.sum_univ_two] <;>
        linear_combination (ρ 1 1)*hc

noncomputable def amp0 (t : ℝ) : ℝ := Real.sqrt ((1+t)/2)
noncomputable def amp1 (t : ℝ) : ℝ := Real.sqrt ((1-t)/2)

theorem physical_weights (t : ℝ) (hl : -1 ≤ t) (hu : t ≤ 1) :
    amp0 t * amp0 t + amp1 t * amp1 t = 1 ∧
    amp0 t * amp0 t - amp1 t * amp1 t = t := by
  have h0 : Real.sqrt ((1+t)/2)^2 = (1+t)/2 := Real.sq_sqrt (by linarith)
  have h1 : Real.sqrt ((1-t)/2)^2 = (1-t)/2 := Real.sq_sqrt (by linarith)
  unfold amp0 amp1
  constructor <;> nlinarith

theorem physical_dephase_complete (t : ℝ) (hl : -1 ≤ t) (hu : t ≤ 1) :
    (K0 (amp0 t))ᴴ * K0 (amp0 t) + (K1 (amp1 t))ᴴ * K1 (amp1 t) =
      (1 : QMatrix) :=
  dephase_complete _ _ (physical_weights t hl hu).1

theorem physical_dephase_formula (t : ℝ) (hl : -1 ≤ t) (hu : t ≤ 1) (ρ : QMatrix) :
    K0 (amp0 t) * ρ * (K0 (amp0 t))ᴴ +
      K1 (amp1 t) * ρ * (K1 (amp1 t))ᴴ = dephase t ρ := by
  rw [dephase_kraus_formula _ _ (physical_weights t hl hu).1,
    (physical_weights t hl hu).2]

#print axioms dephase_complete
#print axioms dephase_kraus_formula
#print axioms physical_weights
#print axioms physical_dephase_complete
#print axioms physical_dephase_formula
end UPSAMDephaseKraus
