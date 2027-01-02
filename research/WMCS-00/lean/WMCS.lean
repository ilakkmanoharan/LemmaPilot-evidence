import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace WMCS

-- A complex scalar represented by its real and imaginary parts.
def intensity (x y : ℝ) := x^2+y^2

-- WMCS-07.R1.H1: dispersion coefficient for constant-speed scalar wave modes.
-- Assumes second derivative of mode equals the supplied -frequency terms.
theorem WMCS_07_R1_H1 (w k c u : ℝ) (hu : u ≠ 0)
    (h : -w^2*u=c^2*(-k^2*u)) : w^2=c^2*k^2 := by
  have hz : (w^2-c^2*k^2)*u=0 := by nlinarith [h]
  rcases mul_eq_zero.mp hz with hz | hz
  · linarith
  · exact False.elim (hu hz)

-- WMCS-11.R1.H1: two-outcome Born weights are probabilities if normalized.
theorem WMCS_11_R1_H1 (a b x y : ℝ) (h : intensity a b+intensity x y=1) :
    0 ≤ intensity a b ∧ intensity a b ≤ 1 ∧ 0 ≤ intensity x y ∧ intensity x y ≤ 1 := by
  unfold intensity at *
  have ha : 0 ≤ a^2+b^2 := by positivity
  have hx : 0 ≤ x^2+y^2 := by positivity
  exact ⟨ha, by linarith, hx, by linarith⟩

-- WMCS-13.R1.H1: coordinate projectors are idempotent.
def project0 (s : ℝ × ℝ) : ℝ × ℝ := (s.1,0)
def project1 (s : ℝ × ℝ) : ℝ × ℝ := (0,s.2)
theorem WMCS_13_R1_H1 (s : ℝ × ℝ) : project0 (project0 s)=project0 s := rfl
theorem WMCS_13_R1_H2 (s : ℝ × ℝ) : project1 (project1 s)=project1 s := rfl

-- WMCS-14.R1.H1: a postmeasurement basis state can subsequently evolve;
-- real rotation is a unitary two-level model when cosine/sine are normalized.
theorem WMCS_14_R1_H1 (c s : ℝ) (h : c^2+s^2=1) (hs : s ≠ 0) :
    (c,s) ≠ ((1:ℝ),0) ∧ intensity c s=1 := by
  constructor
  · intro he; exact hs (congrArg Prod.snd he)
  · exact h

-- WMCS-18.R1.H1: coherent same-phase amplitude gives cross term absent from mixture.
theorem WMCS_18_R1_H1 (a b : ℝ) : (a+b)^2 - (a^2+b^2)=2*a*b := by ring

-- WMCS-18.R1.H2: fixed input-basis probabilities need not fix interference.
theorem WMCS_18_R1_H2 :
    (1:ℝ)^2=(-1:ℝ)^2 ∧ ((1:ℝ)+1)^2 ≠ ((1:ℝ)+(-1))^2 := by norm_num

-- WMCS-19.R1.H1: deterministic local CHSH absolute-value bound in squared form.
def sign (b : Bool) : ℝ := if b then 1 else -1
theorem WMCS_19_R1_H1 (a0 a1 b0 b1 : Bool) :
    (sign a0*(sign b0+sign b1)+sign a1*(sign b0-sign b1))^2 = 4 := by
  cases a0 <;> cases a1 <;> cases b0 <;> cases b1 <;> norm_num [sign]

-- WMCS-19.R1.H2: four deterministic correlators can never produce
-- the quantum CHSH squared value 8 (2 sqrt 2). Mixing needs a bound proof.
theorem WMCS_19_R1_H2 (a0 a1 b0 b1 : Bool) :
    (sign a0*(sign b0+sign b1)+sign a1*(sign b0-sign b1))^2 ≠ 8 := by
  rw [WMCS_19_R1_H1]; norm_num

-- WMCS-19.R2.H1: any finite convex mixture of deterministic local CHSH
-- scores in [-2,2] also has CHSH in [-2,2]. The weights are shared across settings.
theorem WMCS_19_R2_H1 {Ω : Type} (S : Finset Ω) (p f : Ω → ℝ)
    (hn : ∑ x ∈ S, p x = 1)
    (hp : ∀ x ∈ S, 0 ≤ p x)
    (hf : ∀ x ∈ S, -2 ≤ f x ∧ f x ≤ 2) :
    -2 ≤ ∑ x ∈ S, p x*f x ∧ ∑ x ∈ S, p x*f x ≤ 2 := by
  have hl : ∑ x ∈ S, p x*(-2) ≤ ∑ x ∈ S, p x*f x :=
    Finset.sum_le_sum (fun x hx => mul_le_mul_of_nonneg_left (hf x hx).1 (hp x hx))
  have hu : ∑ x ∈ S, p x*f x ≤ ∑ x ∈ S, p x*2 :=
    Finset.sum_le_sum (fun x hx => mul_le_mul_of_nonneg_left (hf x hx).2 (hp x hx))
  rw [← Finset.sum_mul,hn,one_mul] at hl hu
  exact ⟨hl,hu⟩

-- WMCS-22.R1.H1: observation-law equality implies equal expectations
-- for arbitrary real-valued statistics over a finite outcome set.
theorem WMCS_22_R1_H1 {Ω : Type} (S : Finset Ω) (p q f : Ω → ℝ)
    (h : ∀ x ∈ S, p x=q x) :
    ∑ x ∈ S, p x*f x = ∑ x ∈ S, q x*f x := by
  apply Finset.sum_congr rfl
  intro x hx
  rw [h x hx]

#print axioms WMCS_07_R1_H1
#print axioms WMCS_11_R1_H1
#print axioms WMCS_13_R1_H1
#print axioms WMCS_13_R1_H2
#print axioms WMCS_14_R1_H1
#print axioms WMCS_18_R1_H1
#print axioms WMCS_18_R1_H2
#print axioms WMCS_19_R1_H1
#print axioms WMCS_19_R1_H2
#print axioms WMCS_19_R2_H1
#print axioms WMCS_22_R1_H1
end WMCS
