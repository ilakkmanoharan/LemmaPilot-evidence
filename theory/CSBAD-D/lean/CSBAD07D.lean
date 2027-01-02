import Std
namespace CSBAD07D
def contrast (a b c d : Int) : Int := a - b - c + d
theorem constant_cancel (b : Int) : contrast b b b b = 0 := by simp [contrast]; omega
theorem affine_cancel (b t : Int) : contrast b (b+t) (b+2*t) (b+3*t) = 0 := by simp [contrast]; omega
theorem alternating_response (b t s : Int) :
    contrast (b+s) (b+t-s) (b+2*t-s) (b+3*t+s) = 4*s := by simp [contrast]; omega
theorem error_bound (a b c d e : Int)
    (ha : -e ≤ a ∧ a ≤ e) (hb : -e ≤ b ∧ b ≤ e)
    (hc : -e ≤ c ∧ c ≤ e) (hd : -e ≤ d ∧ d ≤ e) :
    -4*e ≤ contrast a b c d ∧ contrast a b c d ≤ 4*e := by simp [contrast]; omega
theorem contrast_add (a b c d x y z w : Int) :
    contrast (a+x) (b+y) (c+z) (d+w) = contrast a b c d + contrast x y z w := by simp [contrast]; omega
theorem signal_interval (k y e : Int) (h : -e ≤ y-4*k ∧ y-4*k ≤ e) :
    y-e ≤ 4*k ∧ 4*k ≤ y+e := by omega
theorem no_signal_if_identical (f : Int → Int) (a b : Int) (h : a=b) : f a=f b := by rw [h]
theorem contrast_ledger (a b c d r s t u : Int) :
    contrast (a+r-r) (b+s-s) (c+t-t) (d+u-u) = contrast a b c d := by simp
#print axioms constant_cancel
#print axioms affine_cancel
#print axioms alternating_response
#print axioms error_bound
#print axioms contrast_add
#print axioms signal_interval
#print axioms no_signal_if_identical
#print axioms contrast_ledger
end CSBAD07D
