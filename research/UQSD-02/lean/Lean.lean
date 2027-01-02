import Std
namespace UQSD02
def step (u v : Int → Int) (x : Int) : Int :=
  u (x-1) + u (x+1) - v x
theorem local_agreement (u v u' v' : Int → Int) (x : Int)
    (hL : u (x-1) = u' (x-1)) (hR : u (x+1) = u' (x+1))
    (hP : v x = v' x) : step u v x = step u' v' x := by
  simp [step, hL, hR, hP]
theorem zero_outside_cone (u v : Int → Int) (r : Int)
    (hu : ∀ x, r < x → u x = 0)
    (hv : ∀ x, r < x → v x = 0) :
    ∀ x, r+1 < x → step u v x = 0 := by
  intro x hx
  have h1 : r < x-1 := by omega
  have h2 : r < x+1 := by omega
  have h3 : r < x := by omega
  simp [step, hu _ h1, hu _ h2, hv _ h3]
#print axioms local_agreement
#print axioms zero_outside_cone
end UQSD02
