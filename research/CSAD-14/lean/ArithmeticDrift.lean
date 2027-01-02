import Std
namespace CSAD14

def T (n : Nat) : Nat := if n % 2 = 0 then n/2 else (3*n+1)/2

theorem even_step (n : Nat) (he : n % 2 = 0) : 8*T n = 4*n := by
  simp [T,he]
  omega

theorem odd_step_upper (n : Nat) (hn : 4 ≤ n) (ho : n % 2 ≠ 0) : 8*T n ≤ 13*n := by
  simp [T,ho]
  omega

def iter (n : Nat) : Nat → Nat
  | 0 => n
  | k+1 => T (iter n k)
def oddCount (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => oddCount n k + if iter n k % 2 = 0 then 0 else 1
def factor (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => factor n k * (if iter n k % 2 = 0 then 4 else 13)

theorem trajectory_factor (n k : Nat) (h : ∀ j, j < k → 4 ≤ iter n j) :
    8^k * iter n k ≤ factor n k * n := by
  induction k with
  | zero => simp [iter,factor]
  | succ k ih =>
    have hi := ih (fun j hj => h j (by omega))
    have hj := h k (by omega)
    rw [Nat.pow_succ, Nat.mul_assoc]
    simp only [iter,factor]
    by_cases hp : iter n k % 2 = 0
    · rw [if_pos hp, even_step _ hp]
      calc
        8^k * (4*iter n k) = 4*(8^k*iter n k) := by ac_rfl
        _ ≤ 4*(factor n k*n) := Nat.mul_le_mul_left _ hi
        _ = factor n k*4*n := by ac_rfl
    · rw [if_neg hp]
      calc
        8^k * (8*T (iter n k)) ≤ 8^k * (13*iter n k) :=
          Nat.mul_le_mul_left _ (odd_step_upper _ hj hp)
        _ = 13*(8^k*iter n k) := by ac_rfl
        _ ≤ 13*(factor n k*n) := Nat.mul_le_mul_left _ hi
        _ = factor n k*13*n := by ac_rfl

theorem factor_scaled (n k : Nat) : factor n k * 4^oddCount n k = 4^k * 13^oddCount n k := by
  induction k with
  | zero => simp [factor,oddCount]
  | succ k ih =>
    simp only [factor,oddCount]
    by_cases hp : iter n k % 2 = 0
    · simp only [hp,if_true,Nat.add_zero,Nat.pow_succ]
      calc
        factor n k * 4 * 4^oddCount n k = 4 * (factor n k * 4^oddCount n k) := by ac_rfl
        _ = 4 * (4^k * 13^oddCount n k) := by rw [ih]
        _ = 4^k * 4 * 13^oddCount n k := by ac_rfl
    · simp only [hp,if_false,Nat.pow_succ]
      calc
        factor n k * 13 * (4^oddCount n k * 4) = 13*4*(factor n k*4^oddCount n k) := by ac_rfl
        _ = 13*4*(4^k*13^oddCount n k) := by rw [ih]
        _ = 4^k*4*(13^oddCount n k*13) := by ac_rfl

theorem survivor_factor {n k : Nat} (hn : 4 ≤ n)
    (h : ∀ j, j ≤ k → n ≤ iter n j) : 8^k ≤ factor n k := by
  have hb := trajectory_factor n k (fun j hj => Nat.le_trans hn (h j (by omega)))
  have hc := Nat.mul_le_mul_left (8^k) (h k (Nat.le_refl _))
  have hd := Nat.le_trans hc hb
  apply Nat.le_of_mul_le_mul_left (c := n) _ (by omega)
  simpa [Nat.mul_comm] using hd

-- Strict integer certificate for the threshold and moment ratio.
theorem seven_step_threshold_constant : 13^4 < 2^7*4^4 := by decide
theorem tilted_count_constant : 7^7 < 2^7*4^4*3^3 := by decide

theorem scaled_odd_requirement {n k : Nat} (hn : 4 ≤ n)
    (h : ∀ j, j ≤ k → n ≤ iter n j) :
    2^k * 4^oddCount n k ≤ 13^oddCount n k := by
  have h1 := Nat.mul_le_mul_right (4^oddCount n k) (survivor_factor hn h)
  rw [factor_scaled] at h1
  have h8 : 8^k = 4^k * 2^k := by rw [← Nat.mul_pow]
  rw [h8, Nat.mul_assoc] at h1
  exact Nat.le_of_mul_le_mul_left h1 (Nat.pow_pos (by decide))

theorem block_odd_threshold {o m : Nat} (hm : 0 < m)
    (h : 2^(7*m)*4^o ≤ 13^o) : 4*m < o := by
  by_cases ho : 4*m < o
  · exact ho
  · exfalso
    have hb : o ≤ 4*m := by omega
    let r := 4*m-o
    have hr : o+r = 4*m := by dsimp [r]; omega
    have hp : (4:Nat)^r ≤ 13^r := Nat.pow_le_pow_left (by decide) _
    have hmul := Nat.mul_le_mul h hp
    have hbig : 2^(7*m)*4^(4*m) ≤ 13^(4*m) := by
      rw [←hr, Nat.pow_add, Nat.pow_add, ← Nat.mul_assoc]
      exact hmul
    have hsmall : 13^(4*m) < 2^(7*m)*4^(4*m) := by
      rw [Nat.pow_mul 13 4 m, Nat.pow_mul 2 7 m, Nat.pow_mul 4 4 m, ← Nat.mul_pow]
      exact Nat.pow_lt_pow_left seven_step_threshold_constant (by omega)
    omega

theorem survivor_block_threshold {n m : Nat} (hn : 4 ≤ n) (hm : 0 < m)
    (h : ∀ j, j ≤ 7*m → n ≤ iter n j) : 4*m < oddCount n (7*m) :=
  block_odd_threshold hm (scaled_odd_requirement hn h)

-- Each parity word has weight 3^(even count) 4^(odd count).
def wordWeights : Nat → List Nat
  | 0 => [1]
  | k+1 => (wordWeights k).map (3* ·) ++ (wordWeights k).map (4* ·)

def total : List Nat → Nat
  | [] => 0
  | x::xs => x+total xs

theorem total_append (xs ys : List Nat) : total (xs++ys) = total xs+total ys := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp [total,ih,Nat.add_assoc]

theorem total_scale (c : Nat) (xs : List Nat) : total (xs.map (c* ·)) = c*total xs := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp [total,ih,Nat.mul_add]

theorem wordWeights_total (k : Nat) : total (wordWeights k) = 7^k := by
  induction k with
  | zero => simp [wordWeights,total]
  | succ k ih =>
    simp only [wordWeights,total_append,total_scale,ih,Nat.pow_succ]
    omega

def countAbove (u : Nat) : List Nat → Nat
  | [] => 0
  | x::xs => (if u ≤ x then 1 else 0)+countAbove u xs

theorem count_weight_bound (u : Nat) (xs : List Nat) :
    u*countAbove u xs ≤ total xs := by
  induction xs with
  | nil => simp [countAbove,total]
  | cons x xs ih =>
    simp only [countAbove,total,Nat.mul_add]
    split <;> simp_all <;> omega

theorem tilted_word_count_bound (m : Nat) :
    (4^(4*m)*3^(3*m))*countAbove (4^(4*m)*3^(3*m)) (wordWeights (7*m)) ≤ 7^(7*m) := by
  rw [← wordWeights_total]
  exact count_weight_bound _ _

#print axioms total_append
#print axioms total_scale
#print axioms wordWeights_total
#print axioms count_weight_bound
#print axioms tilted_word_count_bound
#print axioms scaled_odd_requirement
#print axioms block_odd_threshold
#print axioms survivor_block_threshold
#print axioms even_step
#print axioms odd_step_upper
#print axioms trajectory_factor
#print axioms factor_scaled
#print axioms survivor_factor
#print axioms seven_step_threshold_constant
#print axioms tilted_count_constant
end CSAD14
