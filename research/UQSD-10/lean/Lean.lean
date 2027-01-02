import Std
namespace UQSD10
def flux (a b c d : Int) : Int := a+b-c-d
-- Positive x/y/z-oriented edges at the cube's vertices, 12 in total.
theorem cube_bianchi (x00 x01 x10 x11 y00 y01 y10 y11 z00 z01 z10 z11 : Int) :
    (flux y10 z11 y11 z10 - flux y00 z01 y01 z00) -
    (flux x10 z11 x11 z01 - flux x00 z10 x01 z00) +
    (flux x01 y11 x11 y01 - flux x00 y10 x10 y00) = 0 := by
  unfold flux; omega
#print axioms cube_bianchi
end UQSD10
