import Std

namespace CSBAD03B

abbrev Event := Nat × Nat

def causal (p q : Event) : Prop := p.1 ≤ q.1 ∧ p.2 ≤ q.2

inductive Reach : Event → Event → Prop where
  | refl (p : Event) : Reach p p
  | u {p q : Event} : Reach p q → Reach p (q.1 + 1, q.2)
  | v {p q : Event} : Reach p q → Reach p (q.1, q.2 + 1)

theorem causal_trans {p q r : Event} (h₁ : causal p q) (h₂ : causal q r) :
    causal p r := ⟨Nat.le_trans h₁.1 h₂.1, Nat.le_trans h₁.2 h₂.2⟩

theorem causal_antisymm {p q : Event} (h₁ : causal p q) (h₂ : causal q p) : p = q := by
  apply Prod.ext
  · exact Nat.le_antisymm h₁.1 h₂.1
  · exact Nat.le_antisymm h₁.2 h₂.2

theorem reach_sound {p q : Event} (h : Reach p q) : causal p q := by
  induction h with
  | refl => exact ⟨Nat.le_refl _, Nat.le_refl _⟩
  | u _ ih => exact ⟨Nat.le_trans ih.1 (Nat.le_succ _), ih.2⟩
  | v _ ih => exact ⟨ih.1, Nat.le_trans ih.2 (Nat.le_succ _)⟩

theorem reach_offset (p : Event) (a b : Nat) :
    Reach p (p.1 + a, p.2 + b) := by
  induction b with
  | zero =>
    induction a with
    | zero => exact Reach.refl p
    | succ a ih => exact Reach.u ih
  | succ b ih => exact Reach.v ih

theorem reach_complete {p q : Event} (h : causal p q) : Reach p q := by
  have h₁ : p.1 + (q.1 - p.1) = q.1 := Nat.add_sub_of_le h.1
  have h₂ : p.2 + (q.2 - p.2) = q.2 := Nat.add_sub_of_le h.2
  have hp := reach_offset p (q.1 - p.1) (q.2 - p.2)
  rw [h₁, h₂] at hp
  exact hp

theorem reach_iff (p q : Event) : Reach p q ↔ causal p q :=
  ⟨reach_sound, reach_complete⟩

/-- Twice time difference and twice position difference for null lattice. -/
def dt2 (p q : Event) : Int := ((q.1 : Int) - (p.1 : Int)) + ((q.2 : Int) - (p.2 : Int))
def dx2 (p q : Event) : Int := ((q.2 : Int) - (p.2 : Int)) - ((q.1 : Int) - (p.1 : Int))

theorem cone_iff (p q : Event) : causal p q ↔ -dt2 p q ≤ dx2 p q ∧ dx2 p q ≤ dt2 p q := by
  unfold causal dt2 dx2
  omega

def sumTicks (a : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumTicks a n + a n

/-- Accumulated error bounded by accumulated local budgets (signed interval). -/
theorem cumulative_error (a b e : Nat → Int)
    (h : ∀ n, -e n ≤ a n - b n ∧ a n - b n ≤ e n) (n : Nat) :
    -sumTicks e n ≤ sumTicks a n - sumTicks b n ∧
      sumTicks a n - sumTicks b n ≤ sumTicks e n := by
  induction n with
  | zero => simp [sumTicks]
  | succ n ih =>
    have hn := h n
    simp only [sumTicks]
    omega

/-- Additivity under concatenation of two blocks. -/
theorem clock_concat (a : Nat → Int) (m n : Nat) :
    sumTicks a (m+n) = sumTicks a m + sumTicks (fun k => a (m+k)) n := by
  induction n with
  | zero => simp [sumTicks]
  | succ n ih =>
    change sumTicks a (m+n) + a (m+n) = sumTicks a m + (sumTicks (fun k => a (m+k)) n + a (m+n))
    rw [ih]
    omega

#print axioms causal_trans
#print axioms causal_antisymm
#print axioms reach_sound
#print axioms reach_offset
#print axioms reach_complete
#print axioms reach_iff
#print axioms cone_iff
#print axioms cumulative_error
#print axioms clock_concat
end CSBAD03B
