import KernelFast
namespace CollatzFourBlocks

theorem block_eval_of_residue (n a c : Nat) (ha : n % 32 = a) (hp : (a,c) ∈ pairs) :
    (step^[5]) n = (81*n+c)/32 := by
  have hx : n = a + 32*(n/32) := by omega
  have he := step_five_on_class a c (n/32) hp
  rw [← hx] at he
  omega

theorem followKernel_eq (k n : Nat) : followKernel k n = follows k n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    rw [followKernel, follows]
    split
    · rename_i h
      have he := block_eval_of_residue n 15 65 h (by decide)
      simp [pairs,h,he,ih]
    · rename_i h
      have he := block_eval_of_residue n 7 73 h (by decide)
      simp [pairs,h,he,ih]
    · rename_i h
      have he := block_eval_of_residue n 27 85 h (by decide)
      simp [pairs,h,he,ih]
    · rename_i h
      have he := block_eval_of_residue n 9 103 h (by decide)
      simp [pairs,h,he,ih]
    · rename_i h₁ h₂ h₃ h₄
      simp [pairs, Ne.symm h₁, Ne.symm h₂, Ne.symm h₃, Ne.symm h₄]

theorem ble_decide (a b : Nat) : Nat.ble a b = decide (a ≤ b) := by
  apply Bool.eq_iff_iff.mpr
  simp [Nat.ble_eq]

theorem liftDigit_small (p y a : Nat) :
    ((p % 32) * (a+32-y%32)) % 32 = liftDigit p y a := by
  unfold liftDigit
  rw [Nat.mul_mod (p%32), Nat.mul_mod p, Nat.mod_mod]

theorem branchBool (b x : Bool) :
    (match b with | true => true | false => x) = (b || x) := by cases b <;> rfl

theorem branchDecide (P : Prop) [Decidable P] (x : Bool) :
    (match decide P with | true => true | false => x) = (if P then true else x) := by
  by_cases h : P <;> simp [h]

theorem kernelSearch_eq (bound k q p r y : Nat) :
    kernelSearch bound k q p r y = excludesBelowFast bound k q p r y := by
  induction k generalizing q p r y with
  | zero => simp [kernelSearch, excludesBelowFast, ble_decide]
  | succ k ih =>
    simp only [kernelSearch, excludesBelowFast, ble_decide]
    by_cases hb : bound ≤ r
    · simp [hb]
    · by_cases hq : bound ≤ q
      · simp [hb, hq, followKernel_eq]
      · simp only [hb, hq, decide_false, if_false, pairs, List.all_cons, List.all_nil, Bool.and_true, liftDigit_small, ih, Bool.and_assoc]
        by_cases h1 : bound ≤ r + q * liftDigit p y 15 <;>
          by_cases h2 : bound ≤ r + q * liftDigit p y 7 <;>
          by_cases h3 : bound ≤ r + q * liftDigit p y 27 <;>
          by_cases h4 : bound ≤ r + q * liftDigit p y 9 <;>
          simp [h1, h2, h3, h4]

#print axioms followKernel_eq
#print axioms kernelSearch_eq
end CollatzFourBlocks
