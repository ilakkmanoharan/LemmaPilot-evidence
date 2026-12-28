import CSBAD03B

namespace CSBAD04B
open CSBAD03B

def inside (k : Nat) (p : Event) : Prop := k ≤ p.1

theorem cut_forward_closed {k : Nat} {p q : Event} (hp : inside k p)
    (h : Reach p q) : inside k q :=
  Nat.le_trans hp (reach_sound h).1

theorem no_escape {k : Nat} {p q : Event} (hp : inside k p)
    (hq : ¬ inside k q) : ¬ Reach p q :=
  fun h => hq (cut_forward_closed hp h)

/-- An exterior event can reach the cut at unchanged v. -/
theorem enter_cut (k : Nat) (p : Event) (h : p.1 ≤ k) :
    Reach p (k,p.2) ∧ inside k (k,p.2) := by
  exact ⟨reach_complete ⟨h, Nat.le_refl _⟩, Nat.le_refl _⟩

/-- If cutoff k is floor of θ/h, integer index k brackets the cut. -/
theorem bracket_error (h k θ : Int)
    (hl : k*h ≤ θ) (hu : θ < (k+1)*h) :
    0 < h ∧ 0 ≤ θ - k*h ∧ θ - k*h < h := by
  rw [Int.add_mul, Int.one_mul] at hu
  omega

/-- Any observation computed from a prior coarse observation shares its collisions. -/
theorem collision_persists {S A B : Type} (encode : S → A) (post : A → B)
    (x y : S) (h : encode x = encode y) : post (encode x) = post (encode y) :=
  congrArg post h

theorem no_exact_recovery {S A B : Type} (encode : S → A) (post : A → B)
    (x y : S) (hne : x ≠ y) (h : encode x = encode y) :
    ¬ ∃ decode : B → S, ∀ s, decode (post (encode s)) = s := by
  intro ⟨decode, hd⟩
  apply hne
  calc
    x = decode (post (encode x)) := (hd x).symm
    _ = decode (post (encode y)) := congrArg decode (collision_persists encode post x y h)
    _ = y := hd y

/-- Nonunique latent states need not imply destruction: invertible swap example. -/
def swapBit (b : Bool) : Bool := !b

theorem swap_involution (b : Bool) : swapBit (swapBit b) = b := by
  cases b <;> rfl

theorem coarse_swap_collision : (fun _ : Bool => ()) (swapBit true) =
    (fun _ : Bool => ()) (swapBit false) ∧ swapBit true ≠ swapBit false := by
  decide

#print axioms cut_forward_closed
#print axioms no_escape
#print axioms enter_cut
#print axioms bracket_error
#print axioms collision_persists
#print axioms no_exact_recovery
#print axioms swap_involution
#print axioms coarse_swap_collision
end CSBAD04B
