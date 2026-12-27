import Lean
namespace CCGV12B
-- Finite additive log-scale model. Only the total offset is identifiable.
theorem shift_degeneracy (a b t : Int) : (a+t)+(b-t) = a+b := by omega
theorem distinct_pairs_same_sum (a b : Int) :
    (a+1)+(b-1) = a+b ∧ a+1 ≠ a := by omega
#print axioms shift_degeneracy
#print axioms distinct_pairs_same_sum
end CCGV12B
