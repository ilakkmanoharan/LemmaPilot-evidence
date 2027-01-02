import Std
namespace UQSD04
def amp (r t : Bool) (a : Int) : Int := if r = t then a else 0
def cross (r s : Bool) (a b : Int) : Int :=
  amp r false a * amp s false b + amp r true a * amp s true b
theorem orthogonal_record_cross_zero (r s : Bool) (a b : Int) (h : r ≠ s) :
    cross r s a b = 0 := by
  cases r <;> cases s <;> simp_all [cross, amp]
theorem identical_record_cross (r : Bool) (a b : Int) :
    cross r r a b = a*b := by cases r <;> simp [cross, amp]
#print axioms orthogonal_record_cross_zero
#print axioms identical_record_cross
end UQSD04
