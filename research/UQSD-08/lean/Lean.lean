import Std
namespace UQSD08
def symbol (f : Int → Int) (k : Int) : Int := f k + f (-k) - 2*f 0
theorem stencil_even (f : Int → Int) (k : Int) :
    symbol f (-k) = symbol f k := by
  simp [symbol]; omega
theorem odd_cancel (f : Int → Int) (k : Int) (h : f (-k) = -f k) (hz : f 0 = 0) :
    symbol f k = 0 := by simp [symbol,h,hz]; omega
#print axioms stencil_even
#print axioms odd_cancel
end UQSD08
