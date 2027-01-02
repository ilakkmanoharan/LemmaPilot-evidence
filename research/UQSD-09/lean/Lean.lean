import Std
namespace UQSD09
def flux (a b c d : Int) := a+b-c-d
theorem plaquette_gauge_invariant (a b c d p q r s : Int) :
    flux (a+q-p) (b+r-q) (c+r-s) (d+s-p) = flux a b c d := by
  unfold flux; omega
theorem pure_gauge_flat (p q r s : Int) :
    flux (q-p) (r-q) (r-s) (s-p) = 0 := by
  unfold flux; omega
#print axioms plaquette_gauge_invariant
#print axioms pure_gauge_flat
end UQSD09
