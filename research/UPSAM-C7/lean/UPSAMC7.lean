import Std

/- Fixed-point integer companion identities only, not a formal complex operator theorem. -/
namespace UPSAMC7
theorem weights_sum (n c : Int) : (n+c)+(n-c)=2*n := by omega

theorem weights_nonneg (n c : Int) (h : 0 ≤ c) (hc : c ≤ n) :
    0 ≤ n+c ∧ 0 ≤ n-c := by omega

theorem scaled_composition (c d y : Int) : c*(d*y)=(c*d)*y := by
  exact (Int.mul_assoc c d y).symm

theorem diagonal_marginal (x v u w c : Int) :
    (x + 0*c*u) + (v + 0*c*w) = x+v := by simp

theorem port_normalization (m q : Int) : (m+q)+(m-q)=2*m := by omega

theorem port_nonnegative (m q : Int) (hlo : -m ≤ q) (hhi : q ≤ m) :
    0 ≤ m+q ∧ 0 ≤ m-q := by omega

#print axioms weights_sum
#print axioms weights_nonneg
#print axioms scaled_composition
#print axioms diagonal_marginal
#print axioms port_normalization
#print axioms port_nonnegative
end UPSAMC7
