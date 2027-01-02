import Std
namespace UQSD05
def transfer (p q k : Int) : Int × Int := (p-k,q+k)
theorem momentum_balance (p q k : Int) :
    (transfer p q k).1 + (transfer p q k).2 = p+q := by
  simp [transfer]; omega
theorem detection_need_not_stop : (transfer 7 0 2).1 ≠ 0 := by decide
#print axioms momentum_balance
#print axioms detection_need_not_stop
end UQSD05
