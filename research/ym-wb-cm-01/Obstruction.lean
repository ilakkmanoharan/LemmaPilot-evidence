import Mathlib.MeasureTheory.Integral.MeanInequalities
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Topology.Instances.ENNReal.Lemmas
import Mathlib.Tactic

open MeasureTheory Filter Set
open scoped ENNReal Topology

namespace WilsonBridgeObstruction

/-- Nonnegative transverse coordinate and chord length for a unit quaternion. -/
def Geometry (x z r : ℝ) : Prop :=
  -1 ≤ x ∧ x ≤ 1 ∧ 0 ≤ z ∧ z^2 ≤ 1-x^2 ∧ 0 ≤ r ∧ r^2 = 2+2*x

noncomputable def exponent (x z r : ℝ) : ℝ := x/10 + z - r

/-- The conditional scalar coefficient from five unshared staples and the initial link. -/
theorem first_field_coefficient : (-1 + 1/20 + 1/20 + 1 - 1 + 1 : ℝ) = 1/10 := by
  norm_num

theorem signed_positive_upper {x z r : ℝ} (h : Geometry x z r) (hx : 0 ≤ x) :
    exponent x z r ≤ -3/10 := by
  rcases h with ⟨_, hxu, hz, hzs, hr, hrs⟩
  have hz1 : z ≤ 1 := by
    by_contra! hh
    have hh' : 0 < (z-1)*(z+1) :=
      mul_pos (sub_pos.mpr hh) (by linarith)
    nlinarith [sq_nonneg x]
  have hr1 : 7/5 ≤ r := by
    by_contra! hh
    have hh' : (r-7/5)*(r+7/5) < 0 :=
      mul_neg_of_neg_of_pos (sub_neg.mpr hh) (by linarith)
    nlinarith
  unfold exponent
  linarith

theorem near_negative_cap_lower {x z r δ : ℝ} (h : Geometry x z r) (hr : r ≤ δ) :
    -1/10-δ ≤ exponent x z r := by
  rcases h with ⟨hx, _, hz, _, _, _⟩
  unfold exponent
  linarith

/-- On the ordinary sign-invariant event, the chord minus transverse coordinate
is at least one quarter of 1+x. No square-root rewrite is needed. -/
theorem chord_transverse_gap {x z r : ℝ} (h : Geometry x z r) (hx : -1/2 ≤ x) :
    (1+x)/4 ≤ r-z := by
  rcases h with ⟨_, _, hz, hzs, hr, hrs⟩
  have hr1 : 1 ≤ r := by
    by_contra! hh
    have hp : (r-1)*(r+1) < 0 :=
      mul_neg_of_neg_of_pos (sub_neg.mpr hh) (by linarith)
    nlinarith
  have hzr : z ≤ r := by
    by_contra! hh
    have hp : 0 < (z-r)*(z+r) :=
      mul_pos (sub_pos.mpr hh) (by linarith)
    nlinarith [sq_nonneg (1+x)]
  have hrr : r ≤ 2*(1+x) := by
    have hp := mul_nonneg hr (sub_nonneg.mpr hr1)
    nlinarith
  have hrsum : 0 < r+z := by linarith
  have hfactor : (1+x)^2 ≤ (r-z)*(r+z) := by nlinarith
  have hprod : (1+x)/4 * (r+z) ≤ (1+x)^2 := by
    have hu : r+z ≤ 4*(1+x) := by linarith
    have ht : 0 ≤ (1+x)/4 := by linarith
    have hp := mul_le_mul_of_nonneg_left hu ht
    nlinarith
  exact le_of_not_gt (fun hc => by
    have hp := mul_lt_mul_of_pos_right hc hrsum
    linarith)

theorem orbit_event_upper {x z r : ℝ} (h : Geometry x z r) (hx : -1/2 ≤ x) :
    exponent x z r ≤ -7/40 := by
  have hg := chord_transverse_gap h hx
  unfold exponent
  linarith

theorem residual_far_upper {x z r : ℝ} (h : Geometry x z r) (hx : 1/2 ≤ x) :
    exponent x z r ≤ -29/40 := by
  rcases h with ⟨_, hxu, hz, hzs, hr, hrs⟩
  have hx2 : (1/2 : ℝ)^2 ≤ x^2 := by
    have hp := mul_nonneg (sub_nonneg.mpr hx) (show 0 ≤ x+1/2 by linarith)
    nlinarith
  have hz1 : z ≤ 7/8 := by
    by_contra! hh
    have hp : 0 < (z-7/8)*(z+7/8) :=
      mul_pos (sub_pos.mpr hh) (by linarith)
    nlinarith
  have hr1 : 17/10 ≤ r := by
    by_contra! hh
    have hp : (r-17/10)*(r+17/10) < 0 :=
      mul_neg_of_neg_of_pos (sub_neg.mpr hh) (by linarith)
    nlinarith
  unfold exponent
  linarith

theorem witness_exponent_lower (z r : ℝ) (hz : 0 ≤ z) (hr : 0 ≤ r)
    (hzsq : z^2 = 15/16) (hrsq : r^2 = 5/2) :
    -5/8 ≤ exponent (1/4) z r := by
  have hz1 : 19/20 ≤ z := by
    by_contra! hh
    have hp : (z-19/20)*(z+19/20) < 0 :=
      mul_neg_of_neg_of_pos (sub_neg.mpr hh) (by linarith)
    nlinarith
  have hr1 : r ≤ 8/5 := by
    by_contra! hh
    have hp : 0 < (r-8/5)*(r+8/5) :=
      mul_pos (sub_pos.mpr hh) (by linarith)
    nlinarith
  unfold exponent
  linarith

/-- Strict rational exponent separations for all three analytic estimates. -/
theorem gaps :
    (-3/10 : ℝ) < -3/20 ∧ (-7/40 : ℝ) < -1/8 ∧ (-29/40 : ℝ) < -5/8 := by
  norm_num

/-- Exact event Hölder bound for the entire p-moment of a nonnegative density. -/
theorem event_holder {α : Type*} [MeasurableSpace α] (μ : Measure α) (E : Set α)
    {p q : ℝ} (hpq : p.HolderConjugate q) (D : α → ℝ≥0∞) (hD : Measurable D) :
    (∫⁻ a in E, D a ∂μ) ≤
      (∫⁻ a, D a ^ p ∂μ) ^ (1/p) * (μ E) ^ (1/q) := by
  have h := ENNReal.lintegral_mul_le_Lp_mul_Lq (μ.restrict E) hpq
    (f := D) (g := fun _ => (1 : ℝ≥0∞)) hD.aemeasurable aemeasurable_const
  have h' : (∫⁻ a in E, D a ∂μ) ≤
      (∫⁻ a in E, D a ^ p ∂μ) ^ (1/p) * (μ E) ^ (1/q) := by
    simpa only [Pi.mul_apply, mul_one, ENNReal.one_rpow, lintegral_const,
      one_mul, Measure.restrict_apply_univ] using h
  have hm : (∫⁻ a in E, D a ^ p ∂μ) ≤ (∫⁻ a, D a ^ p ∂μ) :=
    lintegral_mono' Measure.restrict_le_self le_rfl
  exact h'.trans (mul_le_mul_right' (ENNReal.rpow_le_rpow hm (one_div_nonneg.mpr hpq.pos.le)) _)

/-- Exact conditional non-uniformity: if ordinary event mass tends to zero but
the density assigns it at least one half eventually, no finite p-moment bound exists.
The geometric and probabilistic prerequisites are separate obligations. -/
theorem no_uniform_moment_bound {α : Type*} [MeasurableSpace α]
    (μ : ℕ → Measure α) (E : ℕ → Set α) (D : ℕ → α → ℝ≥0∞)
    {p q : ℝ} (hpq : p.HolderConjugate q) (hD : ∀ n, Measurable (D n))
    (hsmall : Tendsto (fun n => μ n (E n)) atTop (𝓝 0))
    (hlarge : ∀ᶠ n in atTop, (1/2 : ℝ≥0∞) ≤ ∫⁻ a in E n, D n a ∂μ n) :
    ¬ ∃ K : ℝ≥0∞, K ≠ ⊤ ∧ ∀ n, (∫⁻ a, D n a ^ p ∂μ n) ≤ K := by
  rintro ⟨K, hK, hbound⟩
  have hp0 : 0 < 1/p := one_div_pos.mpr hpq.pos
  have hq0 : 0 < 1/q := one_div_pos.mpr hpq.symm.pos
  have hKpow : K ^ (1/p) ≠ ⊤ := ENNReal.rpow_ne_top_of_nonneg hp0.le hK
  have hpows : Tendsto (fun n => (μ n (E n)) ^ (1/q)) atTop (𝓝 0) := by
    simpa only [ENNReal.zero_rpow_of_pos hq0] using
      ((ENNReal.continuous_rpow_const (y := 1/q)).tendsto (0 : ℝ≥0∞)).comp hsmall
  have ht : Tendsto (fun n => K ^ (1/p) * (μ n (E n)) ^ (1/q)) atTop (𝓝 0) := by
    simpa only [mul_zero] using
      ((ENNReal.continuous_const_mul hKpow).tendsto (0 : ℝ≥0∞)).comp hpows
  have hevent : ∀ᶠ n in atTop, K ^ (1/p) * (μ n (E n)) ^ (1/q) < (1/2 : ℝ≥0∞) :=
    (tendsto_order.1 ht).2 _ (ENNReal.div_pos (by norm_num) (by simp))
  obtain ⟨n, hn⟩ := (hlarge.and hevent).exists
  have hb := event_holder (μ n) (E n) hpq (D n) (hD n)
  have hm := mul_le_mul_right' (ENNReal.rpow_le_rpow (hbound n) hp0.le) ((μ n (E n)) ^ (1/q))
  exact (not_lt_of_ge (hn.1.trans (hb.trans hm))) hn.2

/-- The conditional non-uniformity theorem for every fixed real p > 1. -/
theorem no_uniform_moment_bound_of_one_lt {α : Type*} [MeasurableSpace α]
    (μ : ℕ → Measure α) (E : ℕ → Set α) (D : ℕ → α → ℝ≥0∞)
    {p : ℝ} (hp : 1 < p) (hD : ∀ n, Measurable (D n))
    (hsmall : Tendsto (fun n => μ n (E n)) atTop (𝓝 0))
    (hlarge : ∀ᶠ n in atTop, (1/2 : ℝ≥0∞) ≤ ∫⁻ a in E n, D n a ∂μ n) :
    ¬ ∃ K : ℝ≥0∞, K ≠ ⊤ ∧ ∀ n, (∫⁻ a, D n a ^ p ∂μ n) ≤ K :=
  no_uniform_moment_bound μ E D (Real.HolderConjugate.conjExponent hp) hD hsmall hlarge

end WilsonBridgeObstruction

#print axioms WilsonBridgeObstruction.first_field_coefficient
#print axioms WilsonBridgeObstruction.signed_positive_upper
#print axioms WilsonBridgeObstruction.near_negative_cap_lower
#print axioms WilsonBridgeObstruction.chord_transverse_gap
#print axioms WilsonBridgeObstruction.orbit_event_upper
#print axioms WilsonBridgeObstruction.residual_far_upper
#print axioms WilsonBridgeObstruction.witness_exponent_lower
#print axioms WilsonBridgeObstruction.gaps
#print axioms WilsonBridgeObstruction.event_holder
#print axioms WilsonBridgeObstruction.no_uniform_moment_bound
#print axioms WilsonBridgeObstruction.no_uniform_moment_bound_of_one_lt
