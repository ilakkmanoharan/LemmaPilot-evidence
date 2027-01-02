import Std
namespace CSAD12

def T (n : Nat) : Nat := if n % 2 = 0 then n/2 else (3*n+1)/2
def iter (n : Nat) : Nat → Nat
  | 0 => n
  | k+1 => T (iter n k)

theorem iter_add (n a b : Nat) : iter n (a+b) = iter (iter n a) b := by
  induction b with
  | zero => rfl
  | succ b ih => simp [Nat.add_succ,iter,ih]

theorem iter_pos {n : Nat} (h : 0 < n) (k : Nat) : 0 < iter n k := by
  induction k with
  | zero => exact h
  | succ k ih =>
    unfold iter T
    split <;> omega

def Survive (n k : Nat) : Prop := 2 ≤ n ∧ ∀ j, 1 ≤ j → j ≤ k → n ≤ iter n j

noncomputable local instance (n k : Nat) : Decidable (Survive n k) := Classical.propDecidable _

-- Truncated first-descent time: count survival stages k < K.
noncomputable def trunc (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => trunc n k + (if Survive n k then 1 else 0)

theorem persistent_trunc (n K : Nat) (h : ∀ k, Survive n k) : trunc n K = K := by
  induction K with
  | zero => rfl
  | succ k ih => simp [trunc,h,ih]

-- For a fixed seed, an exact positive rational weight a/b is encoded by
-- numerator a and denominator b; no real-analysis assertion is used.
theorem rational_moment_excludes_persistent (n a b B : Nat)
    (ha : 0 < a) (_hb : 0 < b) (h : ∀ K, a * trunc n K ≤ B*b) :
    ¬ (∀ k, Survive n k) := by
  intro hp
  have hh := h (B*b+1)
  rw [persistent_trunc n (B*b+1) hp] at hh
  have hle : 1*(B*b+1) ≤ a*(B*b+1) := Nat.mul_le_mul_right _ (by omega)
  omega

theorem universal_moment_implies_collatz
    (h : ∀ n, 2 ≤ n → ∃ a b B, 0 < a ∧ 0 < b ∧ ∀ K, a*trunc n K ≤ B*b) :
    ∀ n, 0 < n → ∃ k, iter n k = 1 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hp
    by_cases hn : n = 1
    · exact ⟨0, hn⟩
    · have hn2 : 2 ≤ n := by omega
      obtain ⟨a,b,B,ha,hb,hbound⟩ := h n hn2
      have hnop := rational_moment_excludes_persistent n a b B ha hb hbound
      classical
      have hd : ∃ k, iter n k < n := by
        by_cases hc : ∃ k, iter n k < n
        · exact hc
        · exfalso
          apply hnop
          intro k
          refine ⟨hn2, ?_⟩
          intro j _ _
          by_cases hj : iter n j < n
          · exact False.elim (hc ⟨j,hj⟩)
          · omega
      obtain ⟨k,hk⟩ := hd
      obtain ⟨j,hj⟩ := ih (iter n k) hk (iter_pos hp k)
      exact ⟨k+j,(iter_add n k j).trans hj⟩

-- Finite sums of truncated first moments and survivor mass, with exact
-- common-denominator integer numerators.
noncomputable def windowMoment (w : Nat → Nat) (K : Nat) : List Nat → Nat
  | [] => 0
  | n::ns => w n * trunc n K + windowMoment w K ns

noncomputable def windowMass (w : Nat → Nat) (k : Nat) : List Nat → Nat
  | [] => 0
  | n::ns => (if Survive n k then w n else 0) + windowMass w k ns

theorem moment_increment (w : Nat → Nat) (K : Nat) (ns : List Nat) :
    windowMoment w (K+1) ns = windowMoment w K ns + windowMass w K ns := by
  induction ns with
  | nil => simp [windowMoment,windowMass]
  | cons n ns ih =>
    by_cases h : Survive n K
    · simp [windowMoment,windowMass,trunc,h,Nat.mul_add,ih]
      omega
    · simp [windowMoment,windowMass,trunc,h,ih,Nat.add_assoc]

noncomputable def sumSurvivors (w : Nat → Nat) (ns : List Nat) : Nat → Nat
  | 0 => 0
  | k+1 => sumSurvivors w ns k + windowMass w k ns

theorem finite_layer_cake (w : Nat → Nat) (ns : List Nat) (K : Nat) :
    windowMoment w K ns = sumSurvivors w ns K := by
  induction K with
  | zero =>
    induction ns with
    | nil => rfl
    | cons n ns ih => simp [windowMoment,trunc,sumSurvivors] at *; exact ih
  | succ k ih => rw [moment_increment,ih,sumSurvivors]

theorem one_seed_le_moment (w : Nat → Nat) (K n : Nat) (ns : List Nat)
    (h : n ∈ ns) : w n * trunc n K ≤ windowMoment w K ns := by
  induction ns with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.mem_cons] at h
    rcases h with h | h
    · subst x
      simp [windowMoment]
    · have hi := ih h
      simp only [windowMoment]
      omega

-- Hypothesis: every finite window (with positive integer numerator weights and
-- a positive common denominator) containing n has a time-uniform moment bound.
-- The condition below only requires one such window per n; no new open target is claimed.
theorem finite_window_moments_imply_collatz
    (h : ∀ n, 2 ≤ n → ∃ (ns : List Nat) (w : Nat → Nat) (b B : Nat),
        n ∈ ns ∧ 0 < w n ∧ 0 < b ∧ ∀ K, windowMoment w K ns ≤ B*b) :
    ∀ n, 0 < n → ∃ k, iter n k = 1 := by
  apply universal_moment_implies_collatz
  intro n hn
  obtain ⟨ns,w,b,B,hm,hw,hb,hbound⟩ := h n hn
  exact ⟨w n,b,B,hw,hb,fun K => Nat.le_trans (one_seed_le_moment w K n ns hm) (hbound K)⟩

#print axioms one_seed_le_moment
#print axioms finite_window_moments_imply_collatz
#print axioms moment_increment
#print axioms finite_layer_cake
#print axioms iter_add
#print axioms iter_pos
#print axioms persistent_trunc
#print axioms rational_moment_excludes_persistent
#print axioms universal_moment_implies_collatz
end CSAD12
