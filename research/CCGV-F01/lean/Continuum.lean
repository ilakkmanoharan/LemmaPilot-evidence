import Mathlib

open MeasureTheory Set
open scoped Interval
noncomputable section
namespace CCGVF01

/- CCGV-07B: real dispersion, not an integer shadow. -/
def dispersion (κ c A k : ℝ) : ℝ := κ^2 + c^2*k^2 - 2*A*k

theorem dispersion_scaled_square (κ c A k : ℝ) :
    c^2 * dispersion κ c A k = (c*k*c-A)^2 + (κ*c)^2 - A^2 := by
  unfold dispersion
  ring

theorem dispersion_min_point (κ c A : ℝ) (hc : c ≠ 0) :
    dispersion κ c A (A/c^2) = κ^2 - A^2/c^2 := by
  unfold dispersion
  field_simp [hc]
  <;> ring

theorem disk_stable_range (κ c A k : ℝ) (hc : 0 < c) (hκ : 0 ≤ κ)
    (hA : 0 ≤ A) (h : A ≤ κ*c) : 0 ≤ dispersion κ c A k := by
  have hs : A^2 ≤ (κ*c)^2 := by
    have hn : 0 ≤ κ*c := mul_nonneg hκ hc.le
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (add_nonneg hn hA)]
  have he := dispersion_scaled_square κ c A k
  have hh : 0 ≤ c^2 * dispersion κ c A k := by
    rw [he]
    linarith [sq_nonneg (c*k*c-A)]
  by_contra! hn
  have hneg := mul_neg_of_pos_of_neg (sq_pos_of_pos hc) hn
  linarith

-- Exact real time-amplitude statement for the shearing-wave system.
def shearingWave (Ω q ky k0 cs G Σ : ℝ) (d u v : ℝ → ℝ) : Prop :=
  ky ≠ 0 ∧ ∀ t : ℝ,
    let kx := k0+q*Ω*ky*t
    let H := cs^2 - 2*Real.pi*G*Σ/Real.sqrt (kx^2+ky^2)
    HasDerivAt d (kx*u t+ky*v t) t ∧
    HasDerivAt u (2*Ω*v t-kx*H*d t) t ∧
    HasDerivAt v (-(2-q)*Ω*u t-ky*H*d t) t

/- CCGV-08B: real Lorentz algebra and actual measure integral. -/
structure Momentum where
  t : ℝ
  x : ℝ
  y : ℝ
  z : ℝ
def minkowski (p q : Momentum) : ℝ :=
  -p.t*q.t+p.x*q.x+p.y*q.y+p.z*q.z
def boost (γ β : ℝ) (p : Momentum) : Momentum :=
  ⟨γ*(p.t-β*p.x),γ*(p.x-β*p.t),p.y,p.z⟩

theorem boost_invariant (p q : Momentum) (γ β : ℝ)
    (h : γ^2*(1-β^2)=1) : minkowski (boost γ β p) (boost γ β q) = minkowski p q := by
  unfold minkowski boost
  dsimp only
  calc
    -(γ*(p.t-β*p.x))*(γ*(q.t-β*q.x))+
        (γ*(p.x-β*p.t))*(γ*(q.x-β*q.t))+p.y*q.y+p.z*q.z =
      (γ^2*(1-β^2))*(-p.t*q.t+p.x*q.x)+p.y*q.y+p.z*q.z := by ring
    _ = _ := by rw [h]; ring

theorem rate_scale {α : Type*} [MeasurableSpace α] (μ : Measure α)
    (f : α → ℝ) (s : ℝ) :
    (∫ x, s*f x ∂μ) = s*(∫ x, f x ∂μ) := by
  rw [MeasureTheory.integral_const_mul]

theorem workload_not_fixed_by_stress (E W s : ℝ) (hW : 0 < W) (hs : s ≠ 1) :
    (E, W) ≠ (E, s*W) := by
  intro h
  have h' : W = s*W := congrArg Prod.snd h
  have hz : (s-1)*W=0 := by nlinarith
  exact (mul_ne_zero (sub_ne_zero.mpr hs) (ne_of_gt hW)) hz

/- CCGV-11B: genuine interval integral, fundamental theorem of calculus. -/
theorem integrated_null_budget (Q F : ℝ → ℝ) (a b : ℝ)
    (h : ∀ t ∈ Set.uIcc a b, HasDerivAt Q (-F t) t)
    (hF : IntervalIntegrable F volume a b) :
    Q b = Q a - (∫ t in a..b, F t) := by
  have hft := intervalIntegral.integral_eq_sub_of_hasDerivAt h hF.neg
  rw [intervalIntegral.integral_neg] at hft
  linarith

theorem common_corner_trapping (Qu Qv Fu Fv : ℝ → ℝ) (a b c d : ℝ)
    (hu : ∀ t ∈ Set.uIcc a b, HasDerivAt Qu (-Fu t) t)
    (hv : ∀ t ∈ Set.uIcc c d, HasDerivAt Qv (-Fv t) t)
    (hFu : IntervalIntegrable Fu volume a b)
    (hFv : IntervalIntegrable Fv volume c d)
    (hU : Qu a < ∫ t in a..b, Fu t)
    (hV : Qv c < ∫ t in c..d, Fv t) : Qu b < 0 ∧ Qv d < 0 := by
  constructor
  · rw [integrated_null_budget Qu Fu a b hu hFu]; linarith
  · rw [integrated_null_budget Qv Fv c d hv hFv]; linarith

theorem weighted_integral_bound (x w : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b)
    (hw : ∀ t ∈ Icc a b, 0 < w t)
    (hx : IntervalIntegrable x volume a b)
    (hwi : IntervalIntegrable w volume a b)
    (hg : IntervalIntegrable (fun t => x t^2/w t) volume a b)
    (hJ : 0 < ∫ t in a..b, w t) :
    (∫ t in a..b, x t)^2 ≤ (∫ t in a..b, x t^2/w t)*(∫ t in a..b, w t) := by
  let J := ∫ t in a..b, w t
  let D := ∫ t in a..b, x t
  let I := ∫ t in a..b, x t^2/w t
  let c := D/J
  change 0 < J at hJ
  change D^2 ≤ I*J
  have hpt : ∀ t ∈ Icc a b, 0 ≤ x t^2/w t - (2*c)*x t + c^2*w t := by
    intro t ht
    have hw0 := hw t ht
    have he : x t^2/w t - (2*c)*x t+c^2*w t = (x t-c*w t)^2/w t := by
      field_simp [ne_of_gt hw0]
      <;> ring
    rw [he]
    exact div_nonneg (sq_nonneg _) hw0.le
  have hnon := intervalIntegral.integral_nonneg hab hpt
  have hcx := hx.const_mul (2*c)
  have hcw := hwi.const_mul (c^2)
  rw [intervalIntegral.integral_add (hg.sub hcx) hcw,
    intervalIntegral.integral_sub hg hcx,
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at hnon
  change 0 ≤ I - (2*c)*D+c^2*J at hnon
  have hcJ : c*J = D := by
    dsimp [c]
    field_simp [ne_of_gt hJ]
  have hpos := mul_nonneg hJ.le hnon
  have he : J*(I-(2*c)*D+c^2*J)=I*J-D^2 := by
    calc
      _ = I*J-2*(c*J)*D+(c*J)^2 := by ring
      _ = _ := by rw [hcJ]; ring
  rw [he] at hpos
  linarith

/- CCGV-12B: exact real SIS degeneracy. -/
def sisMass (G R σ : ℝ) : ℝ := Real.pi*σ^2*R/G

theorem sis_scale_degeneracy (G R σ k : ℝ) :
    sisMass G R (k*σ) = k^2 * sisMass G R σ := by
  unfold sisMass
  ring

/- Mathematically explicit LeftToSolve target, no claim of solution. -/
abbrev Config8 := Fin 8 → ℝ × ℝ
def distSq (p q : ℝ × ℝ) : ℝ := (p.1-q.1)^2+(p.2-q.2)^2
def normalizedVortex8 (p : Config8) : Prop :=
  Function.Injective p ∧
  (∑ i, (p i).1) = 0 ∧ (∑ i, (p i).2) = 0 ∧
  (∑ i, ((p i).1)^2+((p i).2)^2) = 1 ∧
  ∀ i, (∑ j ∈ Finset.univ.erase i, ((p i).1-(p j).1)/distSq (p i) (p j)) = 28*(p i).1 ∧
       (∑ j ∈ Finset.univ.erase i, ((p i).2-(p j).2)/distSq (p i) (p j)) = 28*(p i).2

def sameVortexShape (p q : Config8) : Prop :=
  ∃ σ : Equiv.Perm (Fin 8), ∀ i j, distSq (p i) (p j) = distSq (q (σ i)) (q (σ j))

-- Exact unknown cardinality specified without an admitted theorem.
def V8HasExactly (n : ℕ) : Prop :=
  ∃ reps : Fin n → Config8,
    (∀ i, normalizedVortex8 (reps i)) ∧
    (∀ i j, i ≠ j → ¬ sameVortexShape (reps i) (reps j)) ∧
    (∀ p, normalizedVortex8 p → ∃ i, sameVortexShape p (reps i))

def V8Finiteness : Prop := ∃ n : ℕ, V8HasExactly n

def V8CollisionGap : Prop :=
  ∀ p, normalizedVortex8 p → ∀ i j : Fin 8, i ≠ j →
    (1/(28*32^6 : ℝ))^2 ≤ distSq (p i) (p j)

-- The algebraic last mile of the cluster estimate, not the combinatorial proof.
theorem cluster_gap_last_mile (δ r : ℝ) (hr : 0 ≤ r) (hδ : 0 ≤ δ)
    (h : (1:ℝ) ≤ 784*r^2) (hscale : r ≤ 32^6*δ) :
    1/(28*32^6 : ℝ) ≤ δ := by
  have hmin : (1:ℝ)/28 ≤ r := by
    by_contra hnot
    have hlt : r < (1:ℝ)/28 := lt_of_not_ge hnot
    nlinarith [mul_pos (sub_pos.mpr hlt) (show 0 < (1:ℝ)/28+r by linarith)]
  norm_num at hscale ⊢
  linarith

#print axioms dispersion_scaled_square
#print axioms dispersion_min_point
#print axioms disk_stable_range
#print axioms boost_invariant
#print axioms rate_scale
#print axioms workload_not_fixed_by_stress
#print axioms integrated_null_budget
#print axioms common_corner_trapping
#print axioms weighted_integral_bound
#print axioms sis_scale_degeneracy
#print axioms cluster_gap_last_mile
#check shearingWave
#check V8HasExactly
#check V8Finiteness
#check V8CollisionGap

end CCGVF01
