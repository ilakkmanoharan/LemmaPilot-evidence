import Lean

/-! Division-free arithmetic implications of the weak-coupling chart and
square-leakage certificates. Not a formalization of Wilson measures. -/
namespace LemmaPilot.WeakCoupling

theorem chart_screen_strict (n d : Nat) (h : 28*n < d) :
    14*n < d-14*n := by omega

theorem quadratic_pivot (q r d delta g e : Nat)
    (hOld : r+delta ≤ q) (hFine : d+g ≤ q)
    (hLeak : e*e ≤ delta*g) :
    e*e ≤ (q-r)*(q-d) := by
  have h1 : delta ≤ q-r := by omega
  have h2 : g ≤ q-d := by omega
  exact Nat.le_trans hLeak (Nat.mul_le_mul h1 h2)

theorem combined_slack (g q s one : Nat)
    (h : q < one) (hg : 0 < g) (hs : s < g*(one-q)) :
    g*q+s < g*one := by
  have hq : q ≤ one := Nat.le_of_lt h
  calc
    g*q+s < g*q+g*(one-q) := Nat.add_lt_add_left hs _
    _ = g*(q+(one-q)) := by rw [Nat.mul_add]
    _ = g*one := by
      have hc : q+(one-q) = one := by omega
      rw [hc]

theorem mixture_weighted_max (r c u v q : Nat)
    (hr : r ≤ q) (hc : c ≤ q) :
    r*u+c*v ≤ q*(u+v) := by
  calc
    r*u+c*v ≤ q*u+q*v :=
      Nat.add_le_add (Nat.mul_le_mul_right u hr) (Nat.mul_le_mul_right v hc)
    _ = q*(u+v) := by rw [Nat.mul_add]

#print axioms chart_screen_strict
#print axioms quadratic_pivot
#print axioms combined_slack
#print axioms mixture_weighted_max

end LemmaPilot.WeakCoupling
