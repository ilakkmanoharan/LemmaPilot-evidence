import Std
namespace CSAD08

-- Integer weights can be exact common-denominator numerators on finite windows.
def mass (w : Nat → Nat) (p : Nat → Bool) : List Nat → Nat
  | [] => 0
  | n::ns => (if p n then w n else 0) + mass w p ns

def removed (p q : Nat → Bool) (n : Nat) : Bool := p n && !q n

theorem split_removed (w : Nat → Nat) (p q : Nat → Bool)
    (nested : ∀ n, q n = true → p n = true) (xs : List Nat) :
    mass w p xs = mass w q xs + mass w (removed p q) xs := by
  induction xs with
  | nil => simp [mass]
  | cons n ns ih =>
    have hn := nested n
    cases hp : p n <;> cases hq : q n <;> simp [mass, removed, hp, hq, ih] at *
    all_goals omega

def cumulativeLoss (w : Nat → Nat) (p : Nat → Nat → Bool) (xs : List Nat) : Nat → Nat
  | 0 => 0
  | k+1 => cumulativeLoss w p xs k + mass w (removed (p k) (p (k+1))) xs

theorem telescoping (w : Nat → Nat) (p : Nat → Nat → Bool)
    (nested : ∀ k n, p (k+1) n = true → p k n = true)
    (xs : List Nat) (k : Nat) :
    mass w (p 0) xs = mass w (p k) xs + cumulativeLoss w p xs k := by
  induction k with
  | zero => simp [cumulativeLoss]
  | succ k ih =>
    have hs := split_removed w (p k) (p (k+1)) (nested k) xs
    simp only [cumulativeLoss]
    omega

#print axioms split_removed
#print axioms telescoping
end CSAD08
