import Std
namespace CSBAD07
/-- Two signed local updates with opposite flux preserve total content. -/
theorem pair_flux_conservation (a b f : Int) :
    (a - f) + (b + f) = a + b := by omega

/-- Three nodes on a path conserve total content under edge transfers. -/
theorem chain_flux_conservation (a b c f g : Int) :
    (a - f) + (b + f - g) + (c + g) = a + b + c := by omega
#print axioms pair_flux_conservation
#print axioms chain_flux_conservation
end CSBAD07
