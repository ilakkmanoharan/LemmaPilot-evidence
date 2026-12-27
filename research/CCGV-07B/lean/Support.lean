import Lean
namespace CCGV07B
-- Finite arithmetic shadows, not an Euler–Poisson formalization.
theorem shear_phase_step (kx s : Int) : (kx + s) - kx = s := by omega
theorem shear_crosses_zero (kx s : Int) (h : kx < 0) (hs : -kx < s) :
    0 < kx + s := by omega
#print axioms shear_phase_step
#print axioms shear_crosses_zero
end CCGV07B
