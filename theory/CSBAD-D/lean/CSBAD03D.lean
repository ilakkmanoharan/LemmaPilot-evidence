import Std
namespace CSBAD03D
def scale (q : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => q * scale q n
theorem step (q n : Nat) : scale q (n+1) = q * scale q n := rfl
theorem positive (q n : Nat) (hq : 0 < q) : 0 < scale q n := by
  induction n with
  | zero => simp [scale]
  | succ n ih => exact Nat.mul_pos hq ih
theorem noncontracting (q n : Nat) (hq : 1 ≤ q) : scale q n ≤ scale q (n+1) := by
  rw [step]
  simpa using Nat.mul_le_mul_right (scale q n) hq
theorem curvature_numerator (a k : Int) :
    (a+2*(a*k)+a*k*k)-2*(a+a*k)+a = a*k*k := by omega
theorem curvature_nonnegative (a k : Int) (ha : 0≤a) (hk : 0≤k) :
    0 ≤ a*k*k := Int.mul_nonneg (Int.mul_nonneg ha hk) hk
theorem edge_budget (x y z u v : Int)
    (h1 : -u ≤ y-x ∧ y-x ≤ u) (h2 : -v ≤ z-y ∧ z-y ≤ v) :
    -(u+v) ≤ z-x ∧ z-x ≤ u+v := by omega
theorem rounding_floor_budget (q m r : Nat) (hr : r<q) : q*m ≤ q*m+r ∧ q*m+r < q*(m+1) := by
  rw [Nat.mul_succ]; omega
theorem duration_refine (n h : Nat) : (2*n)*h = n*(2*h) := by
  simp [Nat.mul_assoc, Nat.mul_comm 2 n]
-- Exact reachability for a 1D varying-radius interaction schedule.
def budget : List Nat → Int
  | [] => 0
  | r::rs => (r : Int) + budget rs
def Reach : List Nat → Int → Prop
  | [], x => x = 0
  | r::rs, x => ∃ y : Int, -(r : Int) ≤ y ∧ y ≤ (r : Int) ∧ Reach rs (x-y)
theorem budget_nonneg (rs : List Nat) : 0 ≤ budget rs := by
  induction rs with
  | nil => simp [budget]
  | cons r rs ih => simp [budget]; omega
theorem reach_iff (rs : List Nat) (x : Int) :
    Reach rs x ↔ -budget rs ≤ x ∧ x ≤ budget rs := by
  induction rs generalizing x with
  | nil => simp [Reach,budget]; omega
  | cons r rs ih =>
    simp only [Reach,budget]
    constructor
    · rintro ⟨y,hyl,hyu,hy⟩
      have h := (ih (x-y)).mp hy
      omega
    · intro hx
      have hb := budget_nonneg rs
      by_cases hp : x > (r : Int)
      · refine ⟨(r:Int), by omega, by omega, (ih _).mpr ?_⟩
        omega
      · by_cases hn : x < -(r : Int)
        · refine ⟨-(r:Int), by omega, by omega, (ih _).mpr ?_⟩
          omega
        · refine ⟨x, by omega, by omega, (ih _).mpr ?_⟩
          omega
#print axioms step
#print axioms positive
#print axioms noncontracting
#print axioms curvature_numerator
#print axioms curvature_nonnegative
#print axioms edge_budget
#print axioms rounding_floor_budget
#print axioms duration_refine
#print axioms budget_nonneg
#print axioms reach_iff
end CSBAD03D
