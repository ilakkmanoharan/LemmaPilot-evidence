import Std
namespace UQSD01
def update (s : Nat → Int) (i : Nat) (x : Int) : Nat → Int :=
  fun j => if j = i then x else s j
theorem disjoint_updates_commute (s : Nat → Int) (i j : Nat) (x y : Int)
    (h : i ≠ j) : update (update s i x) j y = update (update s j y) i x := by
  funext k
  by_cases hi : k = i
  · subst k
    simp [update, h]
  · by_cases hj : k = j
    · simp [update, hi, hj, Ne.symm h]
    · simp [update, hi, hj, Ne.symm h]
#print axioms disjoint_updates_commute
end UQSD01
