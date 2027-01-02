import Std
namespace UQSD06
def lap (u : Int → Int) (x : Int) : Int :=
  u (x-1) - 2*u x + u (x+1)
theorem constant_mode (a x : Int) : lap (fun _ => a) x = 0 := by
  simp [lap]; omega
theorem affine_mode (a b x : Int) : lap (fun y => a*y+b) x = 0 := by
  simp only [lap, Int.mul_sub, Int.mul_add, Int.mul_one]
  omega
#print axioms constant_mode
#print axioms affine_mode
end UQSD06
