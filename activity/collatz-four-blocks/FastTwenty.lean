import CollatzFourBlocks

namespace CollatzFourBlocks

/-- A bounded search may stop when the modulus exceeds the cutoff: only the
canonical representative can be below the cutoff. -/
def excludesBelowFast (bound : ℕ) : ℕ → ℕ → ℕ → ℕ → ℕ → Bool
  | 0, _, _, r, _ => bound ≤ r
  | k+1, q, p, r, y =>
    if bound ≤ r then true
    else if bound ≤ q then !(follows (k+1) y)
    else pairs.all fun (a,c) =>
      let t := liftDigit p y a
      let r' := r+q*t
      if bound ≤ r' then true
      else excludesBelowFast bound k (32*q) (81*p) r' ((81*(y+p*t)+c)/32)

theorem excludesBelowFast_sound (bound k j r y t : ℕ)
    (h : excludesBelowFast bound k (32^j) (81^j) r y = true)
    (hf : follows k (y + 81^j*t) = true) : bound ≤ r+32^j*t := by
  induction k generalizing j r y t with
  | zero => simp [excludesBelowFast] at h; omega
  | succ k ih =>
    by_cases hb : bound ≤ r
    · omega
    by_cases hq : bound ≤ 32^j
    · by_cases ht : t = 0
      · subst t
        simp only [Nat.mul_zero, Nat.add_zero] at hf
        simp [excludesBelowFast, if_neg hb, if_pos hq, hf] at h
      · have ht1 : 1 ≤ t := by omega
        calc
          bound ≤ 32^j := hq
          _ = 32^j * 1 := by simp
          _ ≤ 32^j*t := Nat.mul_le_mul_left _ ht1
          _ ≤ r+32^j*t := Nat.le_add_left _ _
    · simp only [excludesBelowFast, if_neg hb, if_neg hq, List.all_eq_true] at h
      simp only [follows, Bool.and_eq_true, List.any_eq_true, beq_iff_eq] at hf
      obtain ⟨⟨a,c⟩, hp, ha⟩ := hf.1
      have hd := digit_correct j y t a ha
      have hh := h (a,c) hp
      simp only at hh
      rw [hd] at hh
      by_cases hc : bound ≤ r+32^j*(t%32)
      · have hm := Nat.mul_le_mul_left (32^j) (Nat.mod_le t 32)
        omega
      · rw [if_neg hc] at hh
        have hx : y + 81^j*t = a + 32*((y + 81^j*t)/32) := by omega
        have he := step_five_on_class a c ((y+81^j*t)/32) hp
        rw [← hx] at he
        have hsplit : t % 32 + 32*(t/32) = t := by omega
        let v := y+81^j*(t%32)
        have heq : 32 * (step^[5]) (y+81^j*t) =
            81*v+c + 32*(81^(j+1)*(t/32)) := by
          rw [he, pow_succ]
          nth_rw 1 [← hsplit]
          simp only [Nat.mul_add, v]
          ring
        have hstep : (step^[5]) (y+81^j*t) = (81*v+c)/32 + 81^(j+1)*(t/32) := by omega
        have htail := hf.2
        rw [hstep] at htail
        have hh' : excludesBelowFast bound k (32^(j+1)) (81^(j+1))
              (r+32^j*(t%32)) ((81*v+c)/32) = true := by
          rw [pow_succ, pow_succ, Nat.mul_comm (32^j), Nat.mul_comm (81^j)]
          exact hh
        have result := ih (j+1) _ _ (t/32) hh' htail
        convert result using 1
        rw [pow_succ, Nat.mul_assoc, Nat.add_assoc, ← Nat.mul_add, hsplit]

abbrev exactBound20Fast : ℕ := 3192207524617274395

theorem cutoff_witness20Fast : follows 20 exactBound20Fast = true := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exactCertificate20Fast : excludesBelowFast exactBound20Fast 20 1 1 0 0 = true := by
  native_decide

theorem exactMinimum20Fast : IsLeast {n : ℕ | follows 20 n = true} exactBound20Fast :=
  ⟨cutoff_witness20Fast, fun n h => by
    simpa using excludesBelowFast_sound exactBound20Fast 20 0 0 0 n exactCertificate20Fast (by simpa)⟩

#print axioms excludesBelowFast_sound
#print axioms cutoff_witness20Fast
#print axioms exactCertificate20Fast
#print axioms exactMinimum20Fast

end CollatzFourBlocks
