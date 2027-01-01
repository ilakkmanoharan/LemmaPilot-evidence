import Mathlib

namespace GaugeAnchorRefresh

/-- Exact pointwise residual interval for rho-thinned common mass. -/
theorem residual_interval (x y ρ : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hρ : 0 ≤ ρ) :
    (1-ρ)*x ≤ x-ρ*min x y ∧ x-ρ*min x y ≤ x := by
  have hm : 0 ≤ min x y := le_min hx hy
  have h1 := mul_le_mul_of_nonneg_left (min_le_left x y) hρ
  have h2 := mul_nonneg hρ hm
  constructor <;> nlinarith

/-- Normalization by an actual residual mass a in [d,1] preserves
    a two-sided likelihood envelope for d>0. -/
theorem normalized_residual_interval (d a x r : ℝ) (hd : 0 < d)
    (hda : d ≤ a) (ha : a ≤ 1) (hx : 0 ≤ x)
    (hl : d*x ≤ r) (hr : r ≤ x) :
    d*x ≤ r/a ∧ r/a ≤ x/d := by
  have ha0 : 0 < a := lt_of_lt_of_le hd hda
  constructor
  · apply (le_div_iff₀ ha0).2
    calc
      (d*x)*a ≤ (d*x)*1 := mul_le_mul_of_nonneg_left ha (mul_nonneg hd.le hx)
      _ = d*x := mul_one _
      _ ≤ r := hl
  · apply (div_le_div_iff₀ ha0 hd).2
    calc
      r*d ≤ x*d := mul_le_mul_of_nonneg_right hr hd.le
      _ ≤ x*a := mul_le_mul_of_nonneg_left hda hx

/-- Pointwise domination of the diagonal likelihood term by the
    sum of the two marginal likelihood terms. -/
theorem diagonal_min_ratio (x y u v : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hu : 0 < u) (hv : 0 < v) :
    (min x y)^2 / min u v ≤ x^2/u + y^2/v := by
  have hm : 0 ≤ min x y := le_min hx hy
  have hsx : (min x y)^2 ≤ x^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr (min_le_left x y)) (add_nonneg hx hm)]
  have hsy : (min x y)^2 ≤ y^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr (min_le_right x y)) (add_nonneg hy hm)]
  rcases le_total u v with h | h
  · rw [min_eq_left h]
    have hq := (div_le_div_iff_of_pos_right hu).2 hsx
    have hnn := div_nonneg (sq_nonneg y) hv.le
    linarith
  · rw [min_eq_right h]
    have hq := (div_le_div_iff_of_pos_right hv).2 hsy
    have hnn := div_nonneg (sq_nonneg x) hu.le
    linarith

/-- Pointwise off-diagonal quadratic envelope with actual lower
    and upper residual density bounds. -/
theorem offdiag_ratio (d F G r s : ℝ) (hd : 0 < d) (hF : 0 ≤ F)
    (hG : 0 < G) (hr : 0 ≤ r) (hupper : r ≤ F/d)
    (hlower : d^2*G ≤ s) :
    r^2/s ≤ (F/d)^2/(d^2*G) := by
  have hden : 0 < d^2*G := mul_pos (sq_pos_of_pos hd) hG
  have hs : 0 < s := lt_of_lt_of_le hden hlower
  have hFd : 0 ≤ F/d := div_nonneg hF hd.le
  have hsq : r^2 ≤ (F/d)^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hupper) (add_nonneg hFd hr)]
  apply (div_le_div_iff₀ hs hden).2
  calc
    r^2*(d^2*G) ≤ (F/d)^2*(d^2*G) := mul_le_mul_of_nonneg_right hsq hden.le
    _ ≤ (F/d)^2*s := mul_le_mul_of_nonneg_left hlower (sq_nonneg _)

#print axioms residual_interval
#print axioms normalized_residual_interval
#print axioms diagonal_min_ratio
#print axioms offdiag_ratio

end GaugeAnchorRefresh
