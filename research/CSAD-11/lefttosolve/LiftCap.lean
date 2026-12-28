import Std
namespace CSAD11

theorem cap_iff (d a m n b x : Nat) (hm : m = a+d) (hd : 0 < d)
    (he : m*x = a*n+b) :
    n ≤ x ↔ n ≤ b/d := by
  have hmpos : 0 < m := by omega
  constructor
  · intro h
    have hl := Nat.mul_le_mul_left m h
    rw [he, hm, Nat.add_mul] at hl
    exact (Nat.le_div_iff_mul_le hd).2 (by rw [Nat.mul_comm]; omega)
  · intro h
    have hl := (Nat.le_div_iff_mul_le hd).1 h
    have hl' : m*n ≤ m*x := by
      rw [he, hm, Nat.add_mul]
      rw [Nat.mul_comm n d] at hl
      omega
    exact Nat.le_of_mul_le_mul_left hl' hmpos

theorem excluded_lift (d a m r stride q b x : Nat) (hm : m = a+d)
    (hd : 0 < d) (_hs : 0 < stride) (he : m*x = a*(r+stride*q)+b)
    (h : b/d < r+stride*q) : x < r+stride*q := by
  have hiff := cap_iff d a m (r+stride*q) b x hm hd he
  by_cases hx : x < r+stride*q
  · exact hx
  · have hle : r+stride*q ≤ x := by omega
    have := hiff.mp hle
    omega

theorem lane_index_bound (d r stride q b : Nat) (hd : 0 < d) (hs : 0 < stride)
    (h : d*(r+stride*q) ≤ b) :
    q ≤ (b-d*r)/(d*stride) := by
  have hpos : 0 < d*stride := Nat.mul_pos hd hs
  apply (Nat.le_div_iff_mul_le hpos).2
  rw [Nat.mul_add, ← Nat.mul_assoc] at h
  rw [Nat.mul_comm q (d*stride)]
  omega

theorem inherited_cap (a b n : Nat) (ha : n ≤ a) (hb : n ≤ b) : n ≤ min a b := by
  exact Nat.le_min.mpr ⟨ha,hb⟩

theorem lane_index_iff (d r stride q b : Nat) (hd : 0 < d) (hs : 0 < stride)
    (hr : d*r ≤ b) :
    d*(r+stride*q) ≤ b ↔ q ≤ (b-d*r)/(d*stride) := by
  constructor
  · exact lane_index_bound d r stride q b hd hs
  · intro h
    have hpos : 0 < d*stride := Nat.mul_pos hd hs
    have hh := (Nat.le_div_iff_mul_le hpos).1 h
    rw [Nat.mul_comm q (d*stride)] at hh
    rw [Nat.mul_add, ← Nat.mul_assoc]
    omega

theorem empty_lane (d r stride b : Nat) (h : b < d*r) :
    ∀ q, b < d*(r+stride*q) := by
  intro q
  rw [Nat.mul_add]
  omega

#print axioms lane_index_iff
#print axioms empty_lane
#print axioms cap_iff
#print axioms excluded_lift
#print axioms lane_index_bound
#print axioms inherited_cap
end CSAD11
