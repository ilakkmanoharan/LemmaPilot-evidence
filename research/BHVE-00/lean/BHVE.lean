import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

namespace BHVE

-- BHVE-01.R1.H1: radial flux per geometric/density factor is constant.
theorem BHVE_01_R1_H1 (A r : ℝ) (hr : r ≠ 0) : r*(-A/r) = -A := by
  field_simp

-- BHVE-04.R1.H1: inviscid streamline angular momentum per mass.
theorem BHVE_04_R1_H1 (B r : ℝ) (hr : r ≠ 0) : r*(B/r)=B := by
  field_simp

-- BHVE-05.R1.H1: inverse-radius velocity increases inward.
theorem BHVE_05_R1_H1 (B r1 r2 : ℝ) (hB : 0 < B) (h1 : 0 < r1) (h12 : r1 < r2) :
    B/r2 < B/r1 := by
  have h2 : 0 < r2 := lt_trans h1 h12
  apply (div_lt_div_iff₀ h2 h1).2
  exact mul_lt_mul_of_pos_left h12 hB

-- BHVE-06.R1.H1: centripetal term of a free vortex.
theorem BHVE_06_R1_H1 (B r rho : ℝ) :
    rho*(B/r)^2/r = rho*B^2/r^3 := by ring

-- BHVE-07.R1.H1: pressure deficit in the pure circular (A=0), constant-density model.
theorem BHVE_07_R1_H1 (rho B r pInf : ℝ) (hr : 0 < r) (hd : 0 < rho) (hB : B ≠ 0) :
    pInf-rho*B^2/(2*r^2) < pInf := by
  have hb : 0 < B^2 := sq_pos_of_ne_zero hB
  have hp : 0 < rho*B^2/(2*r^2) := by positivity
  linarith

-- BHVE-09.R1.H1: solid-body core matches free-vortex velocity at R.
theorem BHVE_09_R1_H1 (B R : ℝ) (hR : R ≠ 0) : B*R/R^2 = B/R := by
  field_simp

-- BHVE-13.R1.H1: acoustic horizon condition at r=A/cs.
theorem BHVE_13_R1_H1 (A cs : ℝ) (hA : A ≠ 0) (hc : cs ≠ 0) :
    -A/(A/cs) = -cs := by field_simp

-- BHVE-14.R1.H1: squared ergoradius exceeds squared horizon radius.
theorem BHVE_14_R1_H1 (A B cs : ℝ) (hc : 0 < cs) :
    (A/cs)^2 ≤ (A^2+B^2)/cs^2 := by
  have he : (A/cs)^2 = A^2/cs^2 := by ring
  rw [he]
  apply (div_le_div_iff_of_pos_right (by positivity : 0 < cs^2)).2
  nlinarith [sq_nonneg B]

-- BHVE-17.R1.H1: zero circulation leaves the radial acoustic horizon unchanged.
theorem BHVE_17_R1_H1 (A cs : ℝ) (hA : 0 < A) (hc : 0 < cs) :
    0 < A/cs ∧ -A/(A/cs) = -cs :=
  ⟨div_pos hA hc, BHVE_13_R1_H1 A cs (ne_of_gt hA) (ne_of_gt hc)⟩

-- BHVE-18.R1.H1: if inverse-square law and free-vortex law matched at r,
-- they cannot match at 2r unless the gravitational scale vanishes.
theorem BHVE_18_R1_H1 (B mu r : ℝ) (hr : r ≠ 0) (hm : mu ≠ 0)
    (h1 : B^2=mu*r) : B^2 ≠ mu*(2*r) := by
  intro h2
  have hz : mu*r=0 := by nlinarith [h1,h2]
  exact (mul_ne_zero hm hr) hz

-- BHVE-18.R1.H2: the Kepler profile reproduces inverse-square acceleration
-- algebraically; this is a conditional identity, not a derivation of gravity.
theorem BHVE_18_R1_H2 (v mu r : ℝ) (h : v^2=mu/r) :
    v^2/r=mu/r^2 := by rw [h]; ring

-- BHVE-15.R1.H1: radial Painleve-Gullstrand metric coefficient;
-- only coefficient equivalence under prescribed escape-speed identity.
theorem BHVE_15_R1_H1 (c v G M r : ℝ) (h : v^2=2*G*M/r) :
    -(c^2-v^2) = -c^2+2*G*M/r := by rw [h]; ring

#print axioms BHVE_01_R1_H1
#print axioms BHVE_04_R1_H1
#print axioms BHVE_05_R1_H1
#print axioms BHVE_06_R1_H1
#print axioms BHVE_07_R1_H1
#print axioms BHVE_09_R1_H1
#print axioms BHVE_13_R1_H1
#print axioms BHVE_14_R1_H1
#print axioms BHVE_17_R1_H1
#print axioms BHVE_18_R1_H1
#print axioms BHVE_18_R1_H2
#print axioms BHVE_15_R1_H1
end BHVE
