import Mathlib

namespace W654R2H2

/-- Final scalar rotation implication only. Candidate: kernel execution pending. -/
theorem sharpProbeInversion
    (u v d b r s : ℝ)
    (huv : u^2 + v^2 = 1) (hdb : d^2 + b^2 = 1)
    (hrs : r^2 + s^2 = 1)
    (hd : 0 ≤ d) (hb : 0 ≤ b) (hr : 0 ≤ r) (hs : 0 ≤ s)
    (hw : r ≤ u*d + v*b) (hz : 0 ≤ v*d - u*b) :
    d*r - b*s ≤ u := by
  let w := u*d + v*b
  let z := v*d - u*b
  have hrot : w^2 + z^2 = 1 := by
    dsimp [w, z]
    calc
      (u*d + v*b)^2 + (v*d - u*b)^2 = (u^2 + v^2)*(d^2 + b^2) := by ring
      _ = 1 := by rw [huv, hdb]; norm_num
  have hrw : r ≤ w := hw
  have hzw : 0 ≤ z := hz
  have hwsq : r^2 ≤ w^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hrw) (show 0 ≤ w + r by linarith)]
  have hzsq : z^2 ≤ s^2 := by linarith
  have hzs : z ≤ s := by
    by_contra hn
    have hlt : s < z := lt_of_not_ge hn
    have hpos : 0 < z + s := by linarith
    nlinarith [mul_pos (sub_pos.mpr hlt) hpos]
  have hu : d*w - b*z = u := by
    dsimp [w,z]
    calc
      d*(u*d+v*b) - b*(v*d-u*b) = u*(d^2+b^2) := by ring
      _ = u := by rw [hdb]; ring
  rw [← hu]
  have h1 := mul_le_mul_of_nonneg_left hrw hd
  have h2 := mul_le_mul_of_nonneg_left hzs hb
  linarith

/-- Algebraic equality pair identities; no spectral statement. -/
theorem equalityPair (r s d b : ℝ)
    (hr : r^2+s^2=1) (hd : d^2+b^2=1) :
    (r*d-s*b)^2+(r*b+s*d)^2=1 ∧
    (r*d-s*b)*d+(r*b+s*d)*b=r := by
  constructor
  · calc
      (r*d-s*b)^2+(r*b+s*d)^2=(r^2+s^2)*(d^2+b^2) := by ring
      _ = 1 := by rw [hr,hd]; norm_num
  · calc
      (r*d-s*b)*d+(r*b+s*d)*b=r*(d^2+b^2) := by ring
      _ = r := by rw [hd]; ring

#print axioms sharpProbeInversion
#print axioms equalityPair
end W654R2H2
