import Std

/- UPSAM-C4: exact signed-integer reductions of a calibrated two-path model.
   Real/complex Hilbert-space and statistical assumptions are in manuscript.md. -/
namespace UPSAMC4

def dot (a b c d : Int) : Int := a*c + b*d
def wedge (a b c d : Int) : Int := a*d - b*c
def normSq (a b : Int) : Int := a*a + b*b

/-- C4-R1.H1: exact two-coordinate Lagrange/Gram determinant identity. -/
theorem gram_identity (a b c d : Int) :
    dot a b c d * dot a b c d + wedge a b c d * wedge a b c d =
      normSq a b * normSq c d := by
  unfold dot wedge normSq
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
  simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  omega

/-- C4-R1.H2: zero scalar overlap implies zero response at any quadrature. -/
def fringe (c s x y : Int) : Int := c*x + s*y

theorem orthogonal_zero_fringe (c s x y : Int) (hx : x = 0) (hy : y = 0) :
    fringe c s x y = 0 := by
  simp [fringe, hx, hy]

/-- C4-R1.H3: the normalized budget with a supplied common scale. -/
theorem duality_budget (a b c d n : Int) (h1 : normSq a b = n)
    (h2 : normSq c d = n) :
    dot a b c d * dot a b c d + wedge a b c d * wedge a b c d = n*n := by
  rw [gram_identity, h1, h2]

/-- C4-R2.H1: signed fixed-point quadrature readout; m is the common midpoint. -/
def port0 (m x : Int) : Int := m + x
def portPi (m x : Int) : Int := m - x

theorem quadrature_midpoint_contrast (m x : Int) :
    port0 m x + portPi m x = 2*m ∧
    port0 m x - portPi m x = 2*x := by
  unfold port0 portPi
  omega

/-- C4-R2.H2: both scaled output probabilities are valid under the visibility bound. -/
theorem port_valid (m x : Int) (h : 0 ≤ m) (hl : -m ≤ x) (hu : x ≤ m) :
    0 ≤ port0 m x ∧ port0 m x ≤ 2*m ∧
    0 ≤ portPi m x ∧ portPi m x ≤ 2*m := by
  unfold port0 portPi
  omega

/-- C4-R2.H3: common detector bias cancels, phase-dependent bias does not. -/
theorem common_bias_cancels (m x bias : Int) :
    (port0 m x + bias) - (portPi m x + bias) = 2*x := by
  unfold port0 portPi
  omega

theorem differential_bias (m x b0 bpi : Int) :
    (port0 m x + b0) - (portPi m x + bpi) = 2*x + b0 - bpi := by
  unfold port0 portPi
  omega

/-- C4-R3.H1: exact cancellation of equal-weight eraser branches. -/
theorem eraser_cancel (m x : Int) : (m+x)+(m-x) = 2*m := by omega

/-- C4-R3.H2: retention of both classical alternatives gives the same marginal. -/
theorem complete_marker_marginal (a b c d : Nat)
    (h0 : a + b = c) (h1 : c = d) : a + b = d := h0.trans h1

/-- C4-R4.H1: one-sided rejection cannot occur inside both stated error bounds.
    All bounds are signed integer fixed-point units. -/
theorem calibrated_witness_sound (observed truth bound measurementError calibrationError : Int)
    (hm : observed ≤ truth + measurementError)
    (hc : truth ≤ bound + calibrationError) :
    observed ≤ bound + measurementError + calibrationError := by omega

/-- C4-R4.H2: both endpoints of an interval bound the signed residual. -/
theorem two_sided_error_budget (obs truth center stat cal : Int)
    (hs1 : obs ≤ truth + stat) (hs2 : truth ≤ obs + stat)
    (hc1 : truth ≤ center + cal) (hc2 : center ≤ truth + cal) :
    -(stat+cal) ≤ obs-center ∧ obs-center ≤ stat+cal := by omega

/-- C4-R4.H3: if both coordinate limits hold, an individually larger coordinate
    contradicts the null confidence box. -/
theorem outside_calibration_box (x y boundX boundY errX errY : Int)
    (hx : x ≤ boundX + errX) (hy : y ≤ boundY + errY) :
    ¬ (boundX + errX < x ∨ boundY + errY < y) := by omega

/-- C4-R5.H1: no-click / double-click outcomes may be retained in the denominator;
    valid singles cannot outnumber all heralds. -/
theorem exhaustive_herald_count (plus minus none both n : Nat)
    (h : plus + minus + none + both = n) : plus + minus ≤ n := by omega

/-- C4-R5.H2: all-attempt signed score lies in [-n,n]. -/
theorem signed_herald_score (plus minus none both n : Int)
    (hp : 0 ≤ plus) (hm : 0 ≤ minus) (hn : 0 ≤ none) (hb : 0 ≤ both)
    (h : plus + minus + none + both = n) :
    -n ≤ plus-minus ∧ plus-minus ≤ n := by omega

/-- C4-R5.H3: a missing-event count bounds the maximum change in an otherwise
    fixed signed sum when those events are scored in [-1,1]. -/
theorem missing_score_budget (recorded completion missing : Int)
    (hl : -missing ≤ completion-recorded) (hu : completion-recorded ≤ missing) :
    recorded-missing ≤ completion ∧ completion ≤ recorded+missing := by omega

#print axioms gram_identity
#print axioms orthogonal_zero_fringe
#print axioms duality_budget
#print axioms quadrature_midpoint_contrast
#print axioms port_valid
#print axioms common_bias_cancels
#print axioms differential_bias
#print axioms eraser_cancel
#print axioms complete_marker_marginal
#print axioms calibrated_witness_sound
#print axioms two_sided_error_budget
#print axioms outside_calibration_box
#print axioms exhaustive_herald_count
#print axioms signed_herald_score
#print axioms missing_score_budget
end UPSAMC4
