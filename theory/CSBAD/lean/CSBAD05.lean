import Std
namespace CSBAD05
/-- Exact universal recovery entails injective encoding. -/
theorem recovery_injective {S O : Type} (encode : S → O) (decode : O → S)
    (h : ∀ s, decode (encode s) = s) :
    ∀ x y, encode x = encode y → x = y := by
  intro x y he
  calc
    x = decode (encode x) := (h x).symm
    _ = decode (encode y) := congrArg decode he
    _ = y := h y

/-- A single encoding collision rules out exact universal recovery. -/
theorem collision_no_recovery {S O : Type} (encode : S → O)
    (x y : S) (hne : x ≠ y) (he : encode x = encode y) :
    ¬ ∃ decode : O → S, ∀ s, decode (encode s) = s := by
  rintro ⟨decode, h⟩
  exact hne (recovery_injective encode decode h x y he)
#print axioms recovery_injective
#print axioms collision_no_recovery
end CSBAD05
