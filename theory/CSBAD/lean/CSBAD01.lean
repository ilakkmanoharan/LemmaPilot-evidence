import Std
namespace CSBAD01
/-- A monitor cannot exactly classify two states with the same observation
    but opposite viability labels. -/
theorem liveness_collision {S O : Type} (observe : S → O)
    (live : S → Bool) (x y : S) (ho : observe x = observe y)
    (hl : live x ≠ live y) :
    ¬ ∃ classify : O → Bool, ∀ s, classify (observe s) = live s := by
  rintro ⟨classify, hc⟩
  apply hl
  calc
    live x = classify (observe x) := (hc x).symm
    _ = classify (observe y) := congrArg classify ho
    _ = live y := hc y

/-- A sufficient observation with a decoder is sufficient for liveness. -/
theorem liveness_decoder {S O : Type} (observe : S → O)
    (live : S → Bool) (decode : O → S)
    (h : ∀ s, decode (observe s) = s) :
    ∃ classify : O → Bool, ∀ s, classify (observe s) = live s := by
  exact ⟨fun o => live (decode o), fun s => congrArg live (h s)⟩
#print axioms liveness_collision
#print axioms liveness_decoder
end CSBAD01
