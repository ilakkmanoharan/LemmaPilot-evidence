import Std
namespace CSBAD04
inductive Path {S : Type} (edge : S → S → Prop) : S → S → Prop
  | refl (x : S) : Path edge x x
  | step {x y z : S} : Path edge x y → edge y z → Path edge x z

/-- A forward-closed region contains every endpoint reachable from it. -/
theorem region_closed {S : Type} (edge : S → S → Prop) (inside : S → Prop)
    (closed : ∀ x y, inside x → edge x y → inside y) :
    ∀ x y, Path edge x y → inside x → inside y := by
  intro x y p h
  induction p with
  | refl => exact h
  | step p e ih => exact closed _ _ ih e

/-- An endpoint outside a forward-closed region is not reachable from inside. -/
theorem no_escape {S : Type} (edge : S → S → Prop) (inside : S → Prop)
    (closed : ∀ x y, inside x → edge x y → inside y)
    (x y : S) (hx : inside x) (hy : ¬ inside y) : ¬ Path edge x y := by
  intro p
  exact hy (region_closed edge inside closed x y p hx)
#print axioms region_closed
#print axioms no_escape
end CSBAD04
