import Mathlib

namespace WilsonTwist

/-- Scalar orientation accounting once each active parallel-plane quota is proved. -/
theorem quota_le_total {n : Nat} (quota count : Fin n → Nat)
    (h : ∀ i, quota i ≤ count i) :
    (∑ i, quota i) ≤ ∑ i, count i := by
  exact Finset.sum_le_sum (fun i _ => h i)

/-- An attaining count vector and the componentwise lower bound give a minimum. -/
theorem quota_attained {n : Nat} (quota : Fin n → Nat)
    (admissible : (Fin n → Nat) → Prop) (hq : admissible quota)
    (h : ∀ c, admissible c → ∀ i, quota i ≤ c i) :
    ∃ c, admissible c ∧ ∀ d, admissible d → (∑ i, c i) ≤ ∑ i, d i := by
  refine ⟨quota, hq, ?_⟩
  intro d hd
  exact quota_le_total quota d (h d hd)

end WilsonTwist
#print axioms WilsonTwist.quota_le_total
#print axioms WilsonTwist.quota_attained
