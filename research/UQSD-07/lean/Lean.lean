import Std
namespace UQSD07
def dist (x y : Int) : Int := if x ≤ y then y-x else x-y
theorem nonnegative (x y : Int) : 0 ≤ dist x y := by
  unfold dist; split <;> omega
theorem symmetric (x y : Int) : dist x y = dist y x := by
  unfold dist; split <;> split <;> omega
theorem separates (x y : Int) : dist x y = 0 ↔ x = y := by
  unfold dist; split <;> omega
theorem triangle (x y z : Int) : dist x z ≤ dist x y + dist y z := by
  unfold dist; split <;> split <;> split <;> omega
#print axioms nonnegative
#print axioms symmetric
#print axioms separates
#print axioms triangle
end UQSD07
