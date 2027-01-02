import Std
namespace CSBAD04D
-- Integer-scaled probabilities/counts only, not quantum-channel semantics.
theorem total_routes (accessible inaccessible : Nat) :
    accessible + inaccessible = inaccessible + accessible := Nat.add_comm _ _
theorem nested_access (total a b : Nat) (h : b≤a) :
    total-a ≤ total-b := by omega
theorem loss_upper (a total : Nat) : total-a ≤ total := by omega
theorem flag_balance (a b k : Nat) : a*k+b*k=(a+b)*k := by rw [Nat.add_mul]
theorem fidelity_numerator (a b d : Nat) (hd : 1≤d) :
    a*d+b ≤ (a+b)*d := by
  rw [Nat.add_mul]
  have hb : b ≤ b*d := by
    simpa using Nat.mul_le_mul_left b hd
  omega
theorem inaccessible_penalty (a b d : Nat) :
    (a+b)*d - (a*d+b) = b*d-b := by rw [Nat.add_mul]; omega
theorem distance_upper (p q e : Int)
    (hp : p≤e) (hq : q≤e) : p+q≤2*e := by omega
theorem recovery_obstruction (d p e : Int)
    (h : d=p) (ht : d≤2*e) : p≤2*e := by omega
-- Composition of two erasure flags, using integer route products.
theorem sequential_survival (a b c d : Nat) :
    (a+b)*(c+d) = a*c + (a*d+b*c+b*d) := by
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]; omega
#print axioms total_routes
#print axioms nested_access
#print axioms loss_upper
#print axioms flag_balance
#print axioms fidelity_numerator
#print axioms inaccessible_penalty
#print axioms distance_upper
#print axioms recovery_obstruction
#print axioms sequential_survival
end CSBAD04D
