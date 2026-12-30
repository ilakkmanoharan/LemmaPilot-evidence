import Mathlib

namespace WilsonAxisFrustration

-- Exact scalar two-step telescoping Cauchy-Schwarz identity.
theorem two_step_cauchy (a b x y : ℝ) :
    (a * x + b * y)^2 ≤ (a^2 + b^2) * (x^2 + y^2) := by
  nlinarith [sq_nonneg (a*y-b*x)]

-- Determinant / largest-eigenvalue bound used for the two-cycle Haar tail.
-- Here l,m are the two nonnegative eigenvalues and S=s+t.
theorem determinant_lower (l m s t z : ℝ)
    (hl : 0 ≤ l) (hm : m ≤ s+t) (hdet : l*m = s*t*z) :
    s*t*z ≤ l*(s+t) := by
  calc
    s*t*z = l*m := hdet.symm
    _ ≤ l*(s+t) := mul_le_mul_of_nonneg_left hm hl

-- Rationalized two-axis concentration bound: 1-sqrt(1-x) ≤ x,
-- expressed with an explicit nonnegative square-root witness.
theorem spherical_cap_bound (x r : ℝ)
    (hr : 0 ≤ r) (hr1 : r ≤ 1) (hsq : r^2 = 1-x) :
    1-r ≤ x := by
  have h := mul_nonneg hr (sub_nonneg.mpr hr1)
  nlinarith

-- Two orthogonal half-turns have strictly positive common-axis defect.
theorem orthogonal_half_turns (x y z : ℝ)
    (h : x^2+y^2+z^2=1) :
    4 ≤ 4*(y^2+z^2)+4*(x^2+z^2) := by
  nlinarith [sq_nonneg z]

#print axioms two_step_cauchy
#print axioms determinant_lower
#print axioms spherical_cap_bound
#print axioms orthogonal_half_turns

end WilsonAxisFrustration
