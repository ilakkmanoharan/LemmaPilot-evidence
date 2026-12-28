import Std
namespace CSAD05

def T (n : Nat) : Nat := if n % 2 = 0 then n/2 else (3*n+1)/2
def orbit (n : Nat) : Nat → Nat
  | 0 => n
  | k+1 => T (orbit n k)
def a (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => (if orbit n k % 2 = 0 then 1 else 3) * a n k
def b (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => if orbit n k % 2 = 0 then b n k else 3*b n k + 2^k

theorem doubled_step (n : Nat) :
    2*T n = if n % 2 = 0 then n else 3*n+1 := by
  unfold T
  split <;> omega

theorem orbit_affine (n k : Nat) : 2^k * orbit n k = a n k * n + b n k := by
  induction k with
  | zero => simp [orbit, a, b]
  | succ k ih =>
    rw [orbit, Nat.pow_succ, Nat.mul_assoc, doubled_step]
    by_cases h : orbit n k % 2 = 0
    · simp [a,b,h,ih]
    · simp only [a,b,h,if_false]
      calc
        2^k * (3 * orbit n k + 1) = 3 * (2^k * orbit n k) + 2^k := by
          simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
        _ = 3 * (a n k * n + b n k) + 2^k := by rw [ih]
        _ = 3 * a n k * n + (3 * b n k + 2^k) := by
          simp [Nat.mul_add, Nat.mul_assoc, Nat.add_assoc]

theorem scaled_survival (n k : Nat) :
    n ≤ orbit n k ↔ 2^k*n ≤ a n k*n+b n k := by
  rw [← orbit_affine]
  exact ⟨Nat.mul_le_mul_left _, fun h => Nat.le_of_mul_le_mul_left h (Nat.pow_pos (by decide))⟩

-- Exact finite progression sums for arbitrary nonnegative integer
-- numerators. Specializing the weights with a common denominator gives
-- the finite rational progression split underlying Hurwitz-zeta reindexing.
def laneMass (w : Nat → Nat) (r m : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => laneMass w r m k + w (r + m*k)

theorem lane_duplicate (w : Nat → Nat) (r m k : Nat) :
    laneMass w r m (2*k) =
      laneMass w r (2*m) k + laneMass w (r+m) (2*m) k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have hk : 2*(k+1) = (2*k+1)+1 := by omega
    rw [hk, laneMass, laneMass, ih]
    rw [laneMass, laneMass]
    have h0 : r + m*(2*k) = r + (2*m)*k := by
      simp [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
    have h1 : r + m*(2*k+1) = r+m+(2*m)*k := by
      simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc,
        Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
    rw [h0,h1]
    omega

#print axioms lane_duplicate
#print axioms doubled_step
#print axioms orbit_affine
#print axioms scaled_survival
end CSAD05
