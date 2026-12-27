import Lean
namespace CCGV07A
-- Exact two-cell conservative transport; not a continuum PDE proof.
theorem conservative_flux (a b j : Int) :
    (a - j) + (b + j) = a + b := by omega
theorem conservative_flux_pair (a b c j k : Int) :
    (a - j) + (b + j - k) + (c + k) = a + b + c := by omega
#print axioms conservative_flux
#print axioms conservative_flux_pair
end CCGV07A
