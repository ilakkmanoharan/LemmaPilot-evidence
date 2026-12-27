import Lean
namespace CCGV08A
-- Algebraic exchange-current cancellation only.
theorem exchange_cancellation (matter scalar source : Int)
    (hm : matter = source) (hs : scalar = -source) :
    matter + scalar = 0 := by omega
theorem no_unbalanced_source (matter scalar source : Int)
    (hm : matter = 0) (hs : scalar = source) (hc : matter + scalar = 0) :
    source = 0 := by omega
#print axioms exchange_cancellation
#print axioms no_unbalanced_source
end CCGV08A
