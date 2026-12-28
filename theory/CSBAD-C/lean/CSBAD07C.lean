import Std
namespace CSBAD07C
-- Coefficient identities exact in integer-scaled algebra; not differentiable tensor geometry.
def pressure (x z : Int) := x+z
def energy (x z : Int) := x+3*z
theorem enthalpy (x z : Int) : energy x z + pressure x z = 2*x+4*z := by simp [energy,pressure]; omega
theorem trace4 (x z : Int) : -energy x z+3*pressure x z=2*x := by simp [energy,pressure]; omega
theorem dominant_energy (x z : Int) (hx : 0≤x) (hz : 0≤z) :
    0≤pressure x z ∧ pressure x z≤energy x z := by simp [energy,pressure]; omega
-- z = beta*x*x and y = beta*x, with beta,x nonnegative.
theorem energy_nonneg (x beta : Int) (hx : 0≤x) (hb : 0≤beta) :
    0≤energy x (beta*x*x) := by
  have hz := Int.mul_nonneg (Int.mul_nonneg hb hx) hx
  simp [energy]; omega
theorem sound_cross_bounds (y : Int) (hy : 0≤y) :
    0<1+2*y ∧ 1+2*y≤1+6*y ∧ 1+6*y≤3*(1+2*y) := by omega
theorem sound_cross_strict (y : Int) (hy : 0<y) :
    1+2*y<1+6*y := by omega
-- Algebraic cancellation in a divergence with equal chain-rule and Hessian terms.
theorem divergence_cancel (e grad k : Int) :
    e*grad+k-k=e*grad := by omega
theorem on_shell_cancel (e grad k : Int) (he : e=0) :
    e*grad+k-k=0 := by simp [he]

-- Explicit local paired-sector exchange.
def exchange (a b q : Int) : Int × Int := (a+q,b-q)
theorem exchange_conserved (a b q : Int) :
    (exchange a b q).1+(exchange a b q).2=a+b := by simp [exchange]; omega
theorem exchange_composed (a b q r : Int) :
    exchange (exchange a b q).1 (exchange a b q).2 r=exchange a b (q+r) := by
  simp [exchange]; constructor <;> omega
theorem exchange_separate_iff (a b q : Int) :
    (exchange a b q).1=a ↔ q=0 := by simp [exchange]; omega
-- Three-channel balance: delivered energy enters computation storage or the thermal reservoir.
theorem balance_three (stored heat other input outbound : Int)
    (hs : stored+heat+other=input-outbound) :
    stored+heat+other+outbound=input := by omega
-- A difference in internal workload cannot distinguish models when total source is fixed.
theorem same_total_source (a b q : Int) (response : Int → Int) :
    response ((exchange a b q).1+(exchange a b q).2)=response (a+b) := by rw [exchange_conserved]
theorem decomposition_nonidentifiable (a b q : Int) (hq : q≠0) :
    exchange a b q ≠ (a,b) := by
  intro h
  have h1 := congrArg Prod.fst h
  simp [exchange] at h1
  exact hq (by omega)
-- Residual bound for a signed integer-scaled paired detector.
theorem residual_bound (y a b : Int) (ha : -a≤y ∧ y≤a) (hb : a≤b) :
    -b≤y ∧ y≤b := by omega

#print axioms enthalpy
#print axioms trace4
#print axioms dominant_energy
#print axioms energy_nonneg
#print axioms sound_cross_bounds
#print axioms sound_cross_strict
#print axioms divergence_cancel
#print axioms on_shell_cancel
#print axioms exchange_conserved
#print axioms exchange_composed
#print axioms exchange_separate_iff
#print axioms balance_three
#print axioms same_total_source
#print axioms decomposition_nonidentifiable
#print axioms residual_bound
end CSBAD07C
