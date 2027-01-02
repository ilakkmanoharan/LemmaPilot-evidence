import Std
namespace UQSD03
def star (c l r : Int) : Int × Int × Int := (l+r, c, c)
theorem antisymmetric_dark_mode (a : Int) :
    star 0 a (-a) = (0,0,0) := by simp [star]; omega
theorem mode_nonzero (a : Int) (h : a ≠ 0) : (0,a,-a) ≠ ((0,0,0) : Int × Int × Int) := by
  intro he
  exact h (congrArg (fun t : Int × Int × Int => t.2.1) he)
#print axioms antisymmetric_dark_mode
#print axioms mode_nonzero
end UQSD03
