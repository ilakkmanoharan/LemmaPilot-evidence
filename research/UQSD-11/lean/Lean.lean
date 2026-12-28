import Std
namespace UQSD11
def record (a b : Bool) : Bool × Bool := (a, xor a b)
theorem record_involutive (a b : Bool) :
    record (record a b).1 (record a b).2 = (a,b) := by
  cases a <;> cases b <;> decide
theorem blank_record (a : Bool) : record a false = (a,a) := by
  cases a <;> decide
#print axioms record_involutive
#print axioms blank_record
end UQSD11
