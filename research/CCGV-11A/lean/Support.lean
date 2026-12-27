import Lean
namespace CCGV11A
-- Exact discrete budget implication only, no optical PDE formalization.
theorem negative_expansion_of_budget (initial final loss : Int)
    (h : final <= initial - loss) (hb : initial < loss) :
    final < 0 := by omega
theorem two_interval_budget (initial middle final l1 l2 : Int)
    (h1 : middle <= initial - l1) (h2 : final <= middle - l2) :
    final <= initial - (l1+l2) := by omega
#print axioms negative_expansion_of_budget
#print axioms two_interval_budget
end CCGV11A
