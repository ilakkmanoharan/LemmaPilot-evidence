import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
namespace CSBAD03E
-- Positive conformal rescaling preserves the causal cone.
theorem cone_invariance (q scale : ℝ) (h : 0 < scale) :
    scale*q ≤ 0 ↔ q ≤ 0 := by
  constructor
  · intro hq; by_contra! hp; exact (not_le_of_gt (mul_pos h hp)) hq
  · intro hq; exact mul_nonpos_of_nonneg_of_nonpos h.le hq
theorem fourth_power_injective (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (he : a^4=b^4) : a=b := by
  have hp : 0 < a^2+b^2 := by positivity
  have hfac : (a^2-b^2)*(a^2+b^2)=0 := by nlinarith
  have hs : a^2-b^2=0 := (mul_eq_zero.mp hfac).resolve_right (ne_of_gt hp)
  nlinarith [sq_nonneg (a-b), mul_pos ha hb]
-- Algebraic exact stencil and deterministic noise budget.
noncomputable def dd (u v w h : ℝ) : ℝ := (u-2*v+w)/h^2
theorem stencil_quadratic (a b c t h : ℝ) (hh : h ≠ 0) :
    dd (a*(t-h)^2+b*(t-h)+c) (a*t^2+b*t+c)
       (a*(t+h)^2+b*(t+h)+c) h=2*a := by
  unfold dd
  field_simp
  ring
theorem stencil_error (u v w h eu ev ew e : ℝ) (hh : h ≠ 0)
    (hu : |eu|≤e) (hv : |ev|≤e) (hw : |ew|≤e) :
    |dd (u+eu) (v+ev) (w+ew) h-dd u v w h| ≤ 4*e/h^2 := by
  have hp : 0<h^2 := sq_pos_of_ne_zero hh
  have hd : dd (u+eu) (v+ev) (w+ew) h-dd u v w h=(eu-2*ev+ew)/h^2 := by
    unfold dd; ring
  rw [hd, abs_div, abs_of_pos hp]
  apply (div_le_div_iff_of_pos_right hp).2
  have h1 := abs_le.mp hu
  have h2 := abs_le.mp hv
  have h3 := abs_le.mp hw
  apply abs_le.mpr
  constructor <;> linarith
theorem volume_scale (a b : ℝ) (ha : 0<a) (hb : 0<b)
    (v : ℝ) (hv : 0 < v) (he : a^4*v=b^4*v) : a=b := by
  apply fourth_power_injective a b ha hb
  exact mul_right_cancel₀ (ne_of_gt hv) he
theorem curvature_numerator_difference (a b x y : ℝ) :
    a*x-b*y=(a-b)*x+b*(x-y) := by ring
theorem curvature_scale (r c : ℝ) (hc : c ≠ 0) :
    (r/c^2)*c^2=r := by field_simp
#print axioms cone_invariance
#print axioms fourth_power_injective
#print axioms stencil_quadratic
#print axioms stencil_error
#print axioms volume_scale
#print axioms curvature_numerator_difference
#print axioms curvature_scale
end CSBAD03E
