import Std
namespace CSBAD06
/-- A discrete attenuation denominator cannot shrink when a layer with
    integer factor at least one is added. This is not a quantum dynamics proof. -/
theorem denominator_step (base n : Nat) (hb : 1 ≤ base) :
    base ^ n ≤ base ^ (n+1) := by
  rw [Nat.pow_succ]
  have h := Nat.mul_le_mul_left (base ^ n) hb
  simpa using h

/-- A layer with factor at least two gives strict denominator increase
    when the existing denominator is positive. -/
theorem denominator_strict (d base : Nat) (hd : 0 < d) (hb : 2 ≤ base) :
    d < d * base := by
  have h := Nat.mul_le_mul_left d hb
  omega
#print axioms denominator_step
#print axioms denominator_strict
end CSBAD06
