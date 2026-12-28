import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

namespace QMWE

/-- Real and imaginary coordinates of a complex amplitude. -/
def intensity (x y : ℝ) := x^2 + y^2

-- QMWE-03.R1.H1: a phase/rotation preserves the squared norm.
theorem QMWE_03_R1_H1 (x y c s : ℝ) (h : c^2 + s^2 = 1) :
    intensity (c*x-s*y) (s*x+c*y) = intensity x y := by
  unfold intensity
  calc
    (c*x-s*y)^2+(s*x+c*y)^2 = (c^2+s^2)*(x^2+y^2) := by ring
    _ = x^2+y^2 := by rw [h]; ring

-- QMWE-04.R1.H1: instantaneous energy derivative of two coupled oscillators
-- after substituting Newton's equations (m*accel = +/- K*(q1-q2)).
theorem QMWE_04_R1_H1 (m K q1 q2 v1 v2 a1 a2 : ℝ)
    (h1 : m*a1 = -K*(q1-q2)) (h2 : m*a2 = K*(q1-q2)) :
    m*v1*a1 + m*v2*a2 + K*(q1-q2)*(v1-v2) = 0 := by
  calc
    _ = v1*(m*a1)+v2*(m*a2)+K*(q1-q2)*(v1-v2) := by ring
    _ = 0 := by rw [h1,h2]; ring

-- QMWE-05.R1.H1: instantaneous momentum derivative of the closed pair.
theorem QMWE_05_R1_H1 (m K q1 q2 a1 a2 : ℝ)
    (h1 : m*a1 = -K*(q1-q2)) (h2 : m*a2 = K*(q1-q2)) :
    m*(a1+a2)=0 := by
  calc
    _ = m*a1+m*a2 := by ring
    _ = 0 := by rw [h1,h2]; ring

-- QMWE-08.R1.H1: dispersion from the cosine double-angle identity.
-- c = cos(ka/2), s = sin(ka/2); c2 = cos(ka).
-- The trigonometric facts are explicit hypotheses, not proved here.
theorem QMWE_08_R1_H1 (m K c s c2 w2 : ℝ)
    (hm : m ≠ 0) (hunit : c^2+s^2=1) (hcos : c2=c^2-s^2)
    (hmode : m*w2=2*K*(1-c2)) : w2=4*K/m*s^2 := by
  have h : m*w2=4*K*s^2 := by
    rw [hmode,hcos]
    nlinarith [congrArg (fun x : ℝ => 2*K*x) hunit]
  calc
    w2 = (4*K*s^2)/m := (eq_div_iff hm).2 (by linarith [h])
    _ = 4*K/m*s^2 := by ring

-- QMWE-08.R1.H2: real trigonometric form, with the plane-wave
-- eigenmode relation as the remaining explicit assumption.
theorem QMWE_08_R1_H2 (m K z w2 : ℝ) (hm : m ≠ 0)
    (hmode : m*w2 = 2*K*(1-Real.cos (2*z))) :
    w2 = 4*K/m*(Real.sin z)^2 := by
  apply QMWE_08_R1_H1 m K (Real.cos z) (Real.sin z) (Real.cos (2*z)) w2 hm
  · exact Real.cos_sq_add_sin_sq z
  · exact Real.cos_two_mul' z
  · exact hmode

-- QMWE-09.R1.H1: coherent interference cross terms.
theorem QMWE_09_R1_H1 (x y u v : ℝ) :
    intensity (x+u) (y+v) = intensity x y + intensity u v + 2*(x*u+y*v) := by
  unfold intensity; ring

-- QMWE-09.R1.H2: complete destructive interference for opposite amplitudes.
theorem QMWE_09_R1_H2 (x y : ℝ) : intensity (x + -x) (y + -y) = 0 := by
  unfold intensity; ring

-- QMWE-13.R1.H1: a specified de Broglie relation fixes the momentum.
theorem QMWE_13_R1_H1 (p h lam : ℝ) (hl : lam ≠ 0) (heq : p*lam=h) : p=h/lam :=
  (eq_div_iff hl).2 heq

-- QMWE-20.R1.H1: a nonzero stationary-density amplitude may have nonzero momentum label.
-- This is a plane-wave algebraic certificate, not an L2 eigenstate on R.
theorem QMWE_20_R1_H1 (z p m : ℝ) (hp : p ≠ 0) (hm : m ≠ 0) :
    intensity (Real.cos z) (Real.sin z) = 1 ∧
    (p/m)*intensity (Real.cos z) (Real.sin z) ≠ 0 := by
  have h : intensity (Real.cos z) (Real.sin z) = 1 := Real.cos_sq_add_sin_sq z
  refine ⟨h, ?_⟩
  rw [h,mul_one]
  exact div_ne_zero hp hm

-- QMWE-21.R1.H1: at zero momentum a nonzero rest energy is compatible
-- with relativistic dispersion (positive m,c assumed).
theorem QMWE_21_R1_H1 (m c : ℝ) (hm : 0 < m) (hc : 0 < c) :
    (m*c^2)^2 = (0:ℝ)^2*c^2+m^2*c^4 ∧ 0 < m*c^2 := by
  constructor
  · ring
  · positivity

#print axioms QMWE_03_R1_H1
#print axioms QMWE_04_R1_H1
#print axioms QMWE_05_R1_H1
#print axioms QMWE_08_R1_H1
#print axioms QMWE_08_R1_H2
#print axioms QMWE_09_R1_H1
#print axioms QMWE_09_R1_H2
#print axioms QMWE_13_R1_H1
#print axioms QMWE_20_R1_H1
#print axioms QMWE_21_R1_H1
end QMWE
