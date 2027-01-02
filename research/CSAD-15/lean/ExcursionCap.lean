import Std
namespace CSAD15

-- Scaled prefix n → x and suffix x → y, with positive integer scales.
-- The proof uses an exact bound, not a stochastic parity law.
theorem compose_affine {n x y d e a b c f : Nat}
    (hp : d*x = a*n+b) (hs : e*y = c*x+f) :
    d*e*y = c*a*n + c*b + d*f := by
  calc
    d*e*y = d*(e*y) := by ac_rfl
    _ = d*(c*x+f) := by rw [hs]
    _ = c*(d*x)+d*f := by rw [Nat.mul_add]; congr 1; ac_rfl
    _ = c*(a*n+b)+d*f := by rw [hp]
    _ = c*a*n+c*b+d*f := by rw [Nat.mul_add, Nat.mul_assoc]

theorem scaled_excursion_cap {n x y e c f H : Nat}
    (hx : x ≤ H*n) (hs : e*y = c*x+f) (hy : n ≤ y) :
    (e-c*H)*n ≤ f := by
  have h1 : e*n ≤ e*y := Nat.mul_le_mul_left _ hy
  have h2 : c*x ≤ c*H*n := by
    simpa [Nat.mul_assoc] using Nat.mul_le_mul_left c hx
  have h3 : e*n ≤ c*H*n+f := by omega
  rw [Nat.mul_sub_right_distrib]
  omega

theorem strict_excursion_descent {n x y e c f H : Nat}
    (hx : x ≤ H*n) (hs : e*y = c*x+f)
    (hgap : f < (e-c*H)*n) : y < n := by
  by_cases h : n ≤ y
  · have hc := scaled_excursion_cap hx hs h
    omega
  · omega

theorem lift_reset {r m q n x y e c f H : Nat}
    (hn : n = r+m*q) (hx : x ≤ H*n) (hs : e*y = c*x+f)
    (hgap : f < (e-c*H)*r) : y < n := by
  apply strict_excursion_descent hx hs
  have hr : r ≤ n := by omega
  exact Nat.lt_of_lt_of_le hgap (Nat.mul_le_mul_left _ hr)

theorem cap_index_monotone {r m q q' : Nat} (h : q ≤ q') :
    r+m*q ≤ r+m*q' := Nat.add_le_add_left (Nat.mul_le_mul_left m h) r

theorem prefix_excursion_upper {n r x d a b H : Nat}
    (hd : 0 < d) (hr : r ≤ n) (hp : d*x = a*n+b)
    (hs : a ≤ d*H) (hb : b ≤ (d*H-a)*r) : x ≤ H*n := by
  have hm := Nat.le_trans hb (Nat.mul_le_mul_left (d*H-a) hr)
  rw [Nat.mul_sub_right_distrib] at hm
  have hc : a*n ≤ d*H*n := Nat.mul_le_mul_right n hs
  have ht : d*x ≤ d*H*n := by omega
  apply Nat.le_of_mul_le_mul_left (c := d) _ hd
  simpa [Nat.mul_assoc] using ht

theorem composed_lift_certificate {n r x y d e a b c f H : Nat}
    (hd : 0 < d) (hr : r ≤ n) (hp : d*x = a*n+b)
    (hs : a ≤ d*H) (hb : b ≤ (d*H-a)*r)
    (hpost : e*y = c*x+f) (hgap : f < (e-c*H)*r) : y < n := by
  have hx := prefix_excursion_upper hd hr hp hs hb
  exact strict_excursion_descent hx hpost
    (Nat.lt_of_lt_of_le hgap (Nat.mul_le_mul_left _ hr))

#print axioms prefix_excursion_upper
#print axioms composed_lift_certificate
#print axioms compose_affine
#print axioms scaled_excursion_cap
#print axioms strict_excursion_descent
#print axioms lift_reset
#print axioms cap_index_monotone
end CSAD15
