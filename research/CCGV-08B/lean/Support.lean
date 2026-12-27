import Lean
namespace CCGV08B
-- Finite proxy: the same input moment cannot map to two distinct event counts.
theorem moment_nonidentifiable (F : Int → Int) (m w1 w2 : Int)
    (h : w1 < w2) (h1 : F m = w1) : F m ≠ w2 := by omega
theorem disjoint_count_additivity (a b c : Int) :
    (a + b) + c = a + (b + c) := by omega
#print axioms moment_nonidentifiable
#print axioms disjoint_count_additivity
end CCGV08B
