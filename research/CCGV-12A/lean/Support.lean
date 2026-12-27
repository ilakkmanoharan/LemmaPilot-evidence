import Lean
namespace CCGV12A
-- Linearized additive cancellation, exact integer surrogate.
theorem lensing_sum_invariant (phi psi scalar : Int) :
    (phi + scalar) + (psi - scalar) = phi + psi := by omega
theorem recover_scalar_shift (phi actual scalar : Int)
    (h : actual = phi + scalar) : actual - phi = scalar := by omega
#print axioms lensing_sum_invariant
#print axioms recover_scalar_shift
end CCGV12A
