import Std
namespace CSAD17

def T (n : Nat) : Nat := if n % 2 = 0 then n/2 else (3*n+1)/2
def orbit (n : Nat) : Nat → Nat
  | 0 => n
  | k+1 => T (orbit n k)

def Clear (n K : Nat) : Prop := ∃ j, j ≤ K ∧ orbit n j < n
def Survive (n K : Nat) : Prop := ∀ j, j ≤ K → n ≤ orbit n j

theorem orbit_add (n a b : Nat) : orbit n (a+b) = orbit (orbit n a) b := by
  induction b with
  | zero => rfl
  | succ b ih => simp [Nat.add_succ, orbit, ih]

theorem step_pos {n : Nat} (h : 0<n) : 0<T n := by
  unfold T
  split <;> omega

theorem orbit_pos {n : Nat} (h : 0<n) (k : Nat) : 0<orbit n k := by
  induction k with
  | zero => exact h
  | succ k ih => exact step_pos ih

theorem survive_iff_not_clear (n K : Nat) : Survive n K ↔ ¬ Clear n K := by
  constructor
  · intro h ⟨j,hj,hd⟩
    have := h j hj
    omega
  · intro h j hj
    by_cases hlt : orbit n j < n
    · exact False.elim (h ⟨j,hj,hlt⟩)
    · omega

-- R1: a repetition in a surviving prefix is a permanent obstruction.
theorem repeat_persists {n i j : Nat} (hij : i<j)
    (he : orbit n i = orbit n j) (hs : Survive n j) :
    ∀ k, n ≤ orbit n k := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases hk : k ≤ j
    · exact hs k hk
    · have hkj : k = j + (k-j) := by omega
      have hlt : i+(k-j)<k := by omega
      have hh := ih (i+(k-j)) hlt
      rw [orbit_add, he, ← orbit_add, ← hkj] at hh
      exact hh

-- R2: count a nodup list inside any finite list.
theorem nodup_subset_length (xs ys : List Nat) (hn : xs.Nodup)
    (h : ∀ x ∈ xs, x ∈ ys) : xs.length ≤ ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    have hx := h x (by simp)
    have htail : ∀ y ∈ xs, y ∈ ys.erase x := by
      intro y hy
      apply (List.mem_erase_of_ne (by intro e; subst y; exact hn.1 hy)).2
      exact h y (by simp [hy])
    have hh := ih (ys.erase x) hn.2 htail
    rw [List.length_erase_of_mem hx] at hh
    have hp : 0 < ys.length := by
      cases ys with
      | nil => simp at hx
      | cons y ys => simp
    simp only [List.length_cons]
    omega

theorem interval_injective_bound (f : Nat → Nat) (n B K : Nat)
    (hlo : ∀ i, i≤K → n≤f i)
    (hhi : ∀ i, i≤K → f i<n+B)
    (hinj : ∀ i j, i<j → j≤K → f i≠f j) : K+1≤B := by
  let xs := (List.range (K+1)).map (fun i => f i - n)
  have hl : xs.length=K+1 := by simp [xs]
  have hn : xs.Nodup := by
    unfold xs List.Nodup
    rw [List.pairwise_map, List.pairwise_iff_getElem]
    intro i j hi hj hij
    rw [List.getElem_range, List.getElem_range]
    have hjk : j≤K := by simp at hj; omega
    have hik : i≤K := by omega
    have hli := hlo i hik
    have hlj := hlo j hjk
    have hne := hinj i j hij hjk
    omega
  have hsub : ∀ x ∈ xs, x ∈ List.range B := by
    intro x hx
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
    have hik : i≤K := by have := List.mem_range.mp hi; omega
    have hu := hhi i hik
    have hloi := hlo i hik
    exact List.mem_range.mpr (by omega)
  have hr := nodup_subset_length xs (List.range B) hn hsub
  simpa [hl] using hr

-- Exact finite alternative: descent, escape or a repeated state.
theorem finite_window_trichotomy (n B : Nat) :
    Clear n B ∨ (∃ j, j≤B ∧ n+B≤orbit n j) ∨
      (∃ i j, i<j ∧ j≤B ∧ orbit n i=orbit n j) := by
  classical
  by_cases hc : Clear n B
  · exact Or.inl hc
  · by_cases he : ∃ j, j≤B ∧ n+B≤orbit n j
    · exact Or.inr (Or.inl he)
    · by_cases hr : ∃ i j, i<j ∧ j≤B ∧ orbit n i=orbit n j
      · exact Or.inr (Or.inr hr)
      · exfalso
        have hlo := (survive_iff_not_clear n B).2 hc
        have hhi : ∀ j, j≤B → orbit n j<n+B := by
          intro j hj
          by_cases hh : n+B≤orbit n j
          · exact False.elim (he ⟨j,hj,hh⟩)
          · omega
        have hinj : ∀ i j, i<j → j≤B → orbit n i≠orbit n j := by
          intro i j hij hj hEq
          exact hr ⟨i,j,hij,hj,hEq⟩
        have := interval_injective_bound (orbit n) n B B hlo hhi hinj
        omega

-- R3: polynomial width certificate, conditional on two exact exclusions.
theorem conditional_prefix_bound (C a L : Nat)
    (hEscape : ∀ n, 2≤n → n<2^L → Survive n (C*2^(a*L)) →
      ∀ j, j≤C*2^(a*L) → orbit n j<n+C*2^(a*L))
    (hCycle : ∀ n, 2≤n → n<2^L → Survive n (C*2^(a*L)) →
      ∀ i j, i<j → j≤C*2^(a*L) → orbit n i≠orbit n j) :
    ∀ n, 2≤n → n<2^L → Clear n (C*2^(a*L)) := by
  intro n hn hL
  classical
  by_cases hc : Clear n (C*2^(a*L))
  · exact hc
  · exfalso
    have hs := (survive_iff_not_clear n _).2 hc
    have h := interval_injective_bound (orbit n) n _ _ hs
      (hEscape n hn hL hs) (hCycle n hn hL hs)
    omega

-- Universal finite descent implies Collatz by strong induction.
theorem descent_implies_collatz
    (h : ∀ n, 2≤n → ∃ k, orbit n k<n) :
    ∀ n, 0<n → ∃ k, orbit n k=1 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hp
    by_cases h1 : n=1
    · exact ⟨0,h1⟩
    · obtain ⟨k,hk⟩ := h n (by omega)
      obtain ⟨j,hj⟩ := ih (orbit n k) hk (orbit_pos hp k)
      exact ⟨k+j,(orbit_add n k j).trans hj⟩

-- R4: exact lower bound, exploiting the all-odd start 2^L-1.
theorem odd_step (m : Nat) (hm : 0<m) : T (2*m-1)=3*m-1 := by
  unfold T
  have h : (2*m-1)%2≠0 := by omega
  simp [h]
  omega

theorem odd_prefix (k m : Nat) (hm : 0<m) :
    orbit (2^k*m-1) k=3^k*m-1 := by
  induction k generalizing m with
  | zero => simp [orbit]
  | succ k ih =>
    have hpow : 0<2^k := Nat.pow_pos (by decide)
    have hz : 0<2^k*m := Nat.mul_pos hpow hm
    have hstart : 2^(k+1)*m-1 = 2*(2^k*m)-1 := by
      simp [Nat.pow_succ,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    rw [hstart, show k+1=1+k by omega, orbit_add]
    change orbit (T (2*(2^k*m)-1)) k = _
    rw [odd_step _ hz]
    have he : 3*(2^k*m)-1 = 2^k*(3*m)-1 := by
      simp [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]
    rw [he, ih (3*m) (by omega)]
    have hpoweq : 3^k*(3*m)=3^(1+k)*m := by
      rw [Nat.pow_add]
      simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    rw [hpoweq]

theorem odd_seed_survives (L : Nat) : Survive (2^L-1) L := by
  intro j hj
  have he : 2^L-1 = 2^j*2^(L-j)-1 := by
    rw [← Nat.pow_add]
    congr 2
    omega
  rw [he, odd_prefix j (2^(L-j)) (Nat.pow_pos (by decide))]
  have hp : 2^j ≤ 3^j := Nat.pow_le_pow_left (by decide) j
  have hm := Nat.mul_le_mul_right (2^(L-j)) hp
  omega

-- A survivor can fall by at most a factor of two per shortcut step.
theorem half_bound (x : Nat) : x≤2*T x := by
  unfold T
  split <;> omega

theorem fall_bound (n k r : Nat) : orbit n k≤2^r*orbit n (k+r) := by
  induction r with
  | zero => simp
  | succ r ih =>
    have hs := Nat.mul_le_mul_left (2^r) (half_bound (orbit n (k+r)))
    rw [← orbit, ← Nat.add_succ] at hs
    rw [Nat.pow_succ, Nat.mul_assoc]
    exact Nat.le_trans ih hs

theorem odd_seed_extended_survival (L h : Nat)
    (hh : 2^h*(2^L-1)≤3^L-1) : Survive (2^L-1) (L+h) := by
  intro j hj
  by_cases hlow : j≤L
  · exact odd_seed_survives L j hlow
  · have hj' : j=L+(j-L) := by omega
    have hpow := Nat.pow_le_pow_right (n:=2) (by decide) (show j-L≤h by omega)
    have hm := Nat.mul_le_mul_right (2^L-1) hpow
    have hb := fall_bound (2^L-1) L (j-L)
    have hor : orbit (2^L-1) L = 3^L-1 := by
      simpa using odd_prefix L 1 (by decide)
    rw [hor, ← hj'] at hb
    have hc := Nat.le_trans (Nat.le_trans hm hh) hb
    exact Nat.le_of_mul_le_mul_left hc (Nat.pow_pos (by decide))

theorem all_odd_linear_lower (L : Nat) :
    ¬ Clear (2^L-1) L :=
  (survive_iff_not_clear _ _).1 (odd_seed_survives L)

-- Exact executable certificate, checked against the orbit definition.
def clearB (n K : Nat) : Bool :=
  (List.range (K+1)).any (fun t => decide (orbit n t<n))

theorem clearB_correct (n K : Nat) : clearB n K = true ↔ Clear n K := by
  unfold clearB Clear
  rw [List.any_eq_true]
  simp only [List.mem_range, decide_eq_true_eq]
  constructor <;> intro ⟨j,hj,hd⟩ <;> exact ⟨j,by omega,hd⟩

def prefixB (N K : Nat) : Bool :=
  (List.range N).all (fun n => if n<2 then true else clearB n K)

theorem prefixB_correct (N K : Nat) :
    prefixB N K = true ↔ ∀ n, 2≤n → n<N → Clear n K := by
  unfold prefixB
  rw [List.all_eq_true]
  constructor
  · intro h n hn hN
    have h' := h n (List.mem_range.mpr hN)
    have hlt : ¬n<2 := by omega
    simp [hlt] at h'
    exact (clearB_correct n K).1 h'
  · intro h n hn
    by_cases hl : n<2
    · simp [hl]
    · simp [hl]
      exact (clearB_correct n K).2 (h n (by omega) (List.mem_range.mp hn))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem exact_prefix_32 : ∀ n, 2≤n → n<32 → Clear n 59 :=
  (prefixB_correct 32 59).1 (by decide)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem lower_prefix_32 : ¬ Clear 27 58 := by
  intro h
  have ht := (clearB_correct 27 58).2 h
  have hf : clearB 27 58 = false := by decide
  rw [hf] at ht
  contradiction

#print axioms clearB_correct
#print axioms prefixB_correct
#print axioms exact_prefix_32
#print axioms lower_prefix_32
#print axioms half_bound
#print axioms fall_bound
#print axioms odd_seed_extended_survival
#print axioms all_odd_linear_lower
#print axioms orbit_add
#print axioms step_pos
#print axioms orbit_pos
#print axioms survive_iff_not_clear
#print axioms repeat_persists
#print axioms nodup_subset_length
#print axioms interval_injective_bound
#print axioms finite_window_trichotomy
#print axioms conditional_prefix_bound
#print axioms descent_implies_collatz
#print axioms odd_step
#print axioms odd_prefix
#print axioms odd_seed_survives
end CSAD17
