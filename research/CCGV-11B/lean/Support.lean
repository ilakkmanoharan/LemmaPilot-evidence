import Lean
namespace CCGV11B
-- Integer flux budget shadow of the integration step.
theorem two_flux_capture (Au Av Iu Iv : Int) (hu : Au < Iu) (hv : Av < Iv) :
    Au - Iu < 0 ∧ Av - Iv < 0 := by omega
theorem lower_flux_capture (A I L : Int) (h : A < L) (hI : L ≤ I) :
    A - I < 0 := by omega
#print axioms two_flux_capture
#print axioms lower_flux_capture
end CCGV11B
