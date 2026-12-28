import Std
namespace CSBAD02
def SameOrganization {S Q : Type} (org : S → Q) (x y : S) : Prop :=
  org x = org y

theorem organization_trans {S Q : Type} (org : S → Q) {x y z : S}
    (hxy : SameOrganization org x y) (hyz : SameOrganization org y z) :
    SameOrganization org x z := hxy.trans hyz

/-- An inventory projection does not fix a separate organization bit. -/
theorem inventory_not_organization :
    ∃ x y : Nat × Bool, x.1 = y.1 ∧ x.2 ≠ y.2 := by
  exact ⟨(1, false), (1, true), rfl, by decide⟩
#print axioms organization_trans
#print axioms inventory_not_organization
end CSBAD02
