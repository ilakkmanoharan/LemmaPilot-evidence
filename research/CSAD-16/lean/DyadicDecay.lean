import Std
namespace CSAD16

-- Integer certificate for a finite dyadic shell. The denominator is
-- encoded by D. Each retained term has scaled weight at most u.
def sum (w : Nat → Nat) : List Nat → Nat
  | [] => 0
  | x::xs => w x + sum w xs

theorem sum_le_count (w : Nat → Nat) (xs : List Nat) (u : Nat)
    (h : ∀ n ∈ xs, w n ≤ u) : sum w xs ≤ xs.length*u := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hr := ih (fun n hn => h n (by simp [hn]))
    simp only [sum,List.length_cons,Nat.succ_mul]
    omega

theorem shell_mass_bound (w : Nat → Nat) (xs : List Nat)
    (u C : Nat) (h : ∀ n ∈ xs, w n ≤ u) (hc : xs.length ≤ C) :
    sum w xs ≤ C*u :=
  Nat.le_trans (sum_le_count w xs u h) (Nat.mul_le_mul_right u hc)

-- Disjoint low/high partition with a low-window clearance certificate.
theorem cleared_prefix (w : Nat → Nat) (low high : List Nat)
    (h : ∀ n ∈ low, w n = 0) : sum w (low++high) = sum w high := by
  induction low with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have hr := ih (fun n hn => h n (by simp [hn]))
    simp [sum,hx,hr]

theorem positive_atom (w : Nat → Nat) (xs : List Nat) (n : Nat)
    (h : n ∈ xs) : w n ≤ sum w xs := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.mem_cons] at h
    rcases h with h | h
    · subst x
      simp [sum]
    · have hi := ih h
      simp only [sum]
      omega

theorem strict_mass_certificate (w : Nat → Nat) (xs : List Nat) (n : Nat)
    (h : n ∈ xs) (hc : sum w xs < w n) : False := by
  have ha := positive_atom w xs n h
  omega

theorem tilted_ratio_strict : 823543 < 884736 := by decide

#print axioms sum_le_count
#print axioms shell_mass_bound
#print axioms cleared_prefix
#print axioms positive_atom
#print axioms strict_mass_certificate
#print axioms tilted_ratio_strict
end CSAD16
