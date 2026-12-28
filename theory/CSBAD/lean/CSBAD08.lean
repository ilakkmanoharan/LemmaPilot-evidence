import Std
namespace CSBAD08
/-- A gated output can be silent for distinct latent representations. -/
def output (gate : Bool) (latent : Nat) : Option Nat :=
  if gate then some latent else none

theorem silent_latents_collide (x y : Nat) :
    output false x = output false y := by rfl

theorem active_output_injective (x y : Nat)
    (h : output true x = output true y) : x = y := by
  simpa [output] using h
#print axioms silent_latents_collide
#print axioms active_output_injective
end CSBAD08
