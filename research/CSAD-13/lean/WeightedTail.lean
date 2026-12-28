import Std
namespace CSAD13

def spanSum (w : Nat → Nat) (a : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => w a + spanSum w (a+1) k

-- Finite summation by parts without division: any discrete tail budget
-- paying for the next weight bounds every finite stretch.
theorem tail_budget (w b : Nat → Nat) (h : ∀ n, w n + b (n+1) ≤ b n)
    (a k : Nat) : spanSum w a k + b (a+k) ≤ b a := by
  induction k generalizing a with
  | zero => simp [spanSum]
  | succ k ih =>
    have hs := ih (a+1)
    have hb := h a
    have he : a+1+k = a+(k+1) := by omega
    rw [he] at hs
    simp only [spanSum]
    omega

theorem exact_tail_telescope (w b : Nat → Nat) (h : ∀ n, w n + b (n+1) = b n)
    (a k : Nat) : spanSum w a k + b (a+k) = b a := by
  induction k generalizing a with
  | zero => simp [spanSum]
  | succ k ih =>
    have hs := ih (a+1)
    have hb := h a
    have he : a+1+k = a+(k+1) := by omega
    rw [he] at hs
    simp only [spanSum]
    omega

theorem spanSum_mono (w v : Nat → Nat) (h : ∀ n, w n ≤ v n) (a k : Nat) :
    spanSum w a k ≤ spanSum v a k := by
  induction k generalizing a with
  | zero => simp [spanSum]
  | succ k ih =>
    simp only [spanSum]
    exact Nat.add_le_add (h a) (ih (a+1))

-- Pointwise deletion never increases the sum.
theorem masked_tail_bound (w b : Nat → Nat) (keep : Nat → Bool)
    (h : ∀ n, w n + b (n+1) ≤ b n) (a k : Nat) :
    spanSum (fun n => if keep n then w n else 0) a k + b (a+k) ≤ b a := by
  apply tail_budget
  intro n
  have hn := h n
  split <;> omega

theorem split_span (w : Nat → Nat) (a k l : Nat) :
    spanSum w a (k+l) = spanSum w a k + spanSum w (a+k) l := by
  induction k generalizing a with
  | zero => simp [spanSum]
  | succ k ih =>
    have he : k+1+l = (k+l)+1 := by omega
    rw [he]
    simp only [spanSum]
    rw [ih]
    have hindex : a+1+k = a+(k+1) := by omega
    rw [hindex]
    omega

#print axioms tail_budget
#print axioms exact_tail_telescope
#print axioms spanSum_mono
#print axioms masked_tail_bound
#print axioms split_span
end CSAD13
