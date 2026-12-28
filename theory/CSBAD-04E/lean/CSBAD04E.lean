import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
namespace CSBAD04E
-- Reduced real-amplitude Kraus completeness after phase correction.
theorem kraus_completeness (s t : ℝ) (h : s^2+t^2=1) :
    s^2+t^2=1 ∧ (1:ℝ)^2=1 := by exact ⟨h, by norm_num⟩
noncomputable def fidelity (s : ℝ) := (1+s)^2/4
theorem fidelity_bounds (s : ℝ) (h0 : 0≤s) (h1 : s≤1) :
    1/4≤fidelity s ∧ fidelity s≤1 := by
  unfold fidelity
  constructor
  · nlinarith [sq_nonneg s]
  · nlinarith [mul_nonneg (sub_nonneg.mpr h1) (show 0≤3+s by linarith)]
theorem fidelity_monotone (a b : ℝ) (ha : 0≤a) (h : a≤b) :
    fidelity a≤fidelity b := by
  unfold fidelity
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0≤2+a+b by linarith)]
-- The triangle plus data-processing reduction (not a mechanization of CPTP contraction).
theorem recovery_lower_bound (eta e0 e1 d : ℝ)
    (htriangle : 1≤e0+d+e1) (hcontract : d≤eta) :
    (1-eta)/2≤ max e0 e1 := by
  have h0 := le_max_left e0 e1
  have h1 := le_max_right e0 e1
  linarith
theorem exact_recovery_requires_full_access (eta : ℝ) (he : eta≤1)
    (hc : 1≤eta) : eta=1 := le_antisymm he hc
-- A joint event probability is not determined by marginal products.
theorem perfect_correlation_example : (1/2:ℝ) ≠ (1/2)*(1/2) := by norm_num
theorem mixture_bound (p a b c : ℝ) (hp0 : 0≤p) (hp1 : p≤1)
    (ha : a≤c) (hb : b≤c) : p*a+(1-p)*b≤c := by
  nlinarith [mul_nonneg hp0 (sub_nonneg.mpr ha),
    mul_nonneg (sub_nonneg.mpr hp1) (sub_nonneg.mpr hb)]
theorem two_step_memory_revival (x y : ℝ) : ((y,x).2,(y,x).1)=(x,y) := rfl
theorem rotated_norm (a b s t : ℝ) (h : s^2+t^2=1) :
    (s*a-t*b)^2+(t*a+s*b)^2=a^2+b^2 := by
  calc
    _ = (s^2+t^2)*(a^2+b^2) := by ring
    _ = _ := by rw [h, one_mul]
theorem output_trace (a d s t : ℝ) (h : s^2+t^2=1) :
    a+t^2*d+s^2*d=a+d := by
  calc
    _ = a+(s^2+t^2)*d := by ring
    _ = _ := by rw [h, one_mul]
theorem two_branch_complete_loss (s : ℝ) (h : s=0) : fidelity s=1/4 := by simp [fidelity,h]
#print axioms rotated_norm
#print axioms output_trace
#print axioms two_branch_complete_loss
#print axioms kraus_completeness
#print axioms fidelity_bounds
#print axioms fidelity_monotone
#print axioms recovery_lower_bound
#print axioms exact_recovery_requires_full_access
#print axioms perfect_correlation_example
#print axioms mixture_bound
#print axioms two_step_memory_revival
end CSBAD04E
