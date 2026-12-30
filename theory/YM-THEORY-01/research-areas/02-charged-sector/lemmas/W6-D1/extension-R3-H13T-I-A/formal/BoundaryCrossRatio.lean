import Mathlib

namespace WilsonBoundaryCrossRatio

/-- A simultaneous order-two twist turns the rectangular log cross-ratio
    into twice the single endpoint log odds. -/
theorem twist_double (a b c d : ℝ) (hd : d = a) (hc : c = b) :
    a + d - b - c = 2 * (a - b) := by rw [hd, hc]; ring

/-- A complete finite weighted kernel minorization from rectangular
    cross-product bounds and both normalized marginals. -/
theorem finite_cross_ratio_minorization {ι κ : Type*}
    (s : Finset ι) (t : Finset κ)
    (w : ι → ℝ) (v : κ → ℝ) (K : ι → κ → ℝ) (c : ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hv : ∀ j ∈ t, 0 ≤ v j)
    (hmass : ∑ i ∈ s, w i = 1)
    (hrow : ∀ i ∈ s, ∑ j ∈ t, v j * K i j = 1)
    (hcol : ∀ j ∈ t, ∑ i ∈ s, w i * K i j = 1)
    (hcross : ∀ i ∈ s, ∀ i' ∈ s, ∀ j ∈ t, ∀ j' ∈ t,
      c * K i j' * K i' j ≤ K i j * K i' j')
    (x : ι) (hx : x ∈ s) (y : κ) (hy : y ∈ t) :
    c ≤ K x y := by
  have hstep : ∀ i ∈ s, c * K i y ≤ K x y := by
    intro i hi
    calc
      c * K i y = (c * K i y) * (∑ j ∈ t, v j * K x j) := by rw [hrow x hx, mul_one]
      _ = ∑ j ∈ t, v j * (c * K x j * K i y) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j hj
        ring
      _ ≤ ∑ j ∈ t, v j * (K x y * K i j) :=
        Finset.sum_le_sum (fun j hj => mul_le_mul_of_nonneg_left (hcross x hx i hi y hy j hj) (hv j hj))
      _ = K x y * (∑ j ∈ t, v j * K i j) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j hj
        ring
      _ = K x y := by rw [hrow i hi, mul_one]
  calc
    c = c * (∑ i ∈ s, w i * K i y) := by rw [hcol y hy, mul_one]
    _ = ∑ i ∈ s, w i * (c * K i y) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    _ ≤ ∑ i ∈ s, w i * K x y :=
      Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left (hstep i hi) (hw i hi))
    _ = K x y := by rw [← Finset.sum_mul, hmass, one_mul]

/-- Jensen's squared-mean inequality for normalized nonnegative finite weights. -/
theorem weighted_square {ι : Type*} (s : Finset ι) (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hmass : ∑ i ∈ s, w i = 1) :
    (∑ i ∈ s, w i * z i)^2 ≤ ∑ i ∈ s, w i * (z i)^2 := by
  let m := ∑ i ∈ s, w i * z i
  have hnonneg : 0 ≤ ∑ i ∈ s, w i * (z i - m)^2 :=
    Finset.sum_nonneg (fun i hi => mul_nonneg (hw i hi) (sq_nonneg _))
  have heq : (∑ i ∈ s, w i * (z i - m)^2) =
      (∑ i ∈ s, w i * (z i)^2) - 2*m*(∑ i ∈ s, w i*z i) + m^2*(∑ i ∈ s, w i) := by
    calc
      (∑ i ∈ s, w i * (z i - m)^2) =
          ∑ i ∈ s, (w i * (z i)^2 - (2*m)*(w i*z i) + m^2*w i) := by
        apply Finset.sum_congr rfl
        intro i hi
        ring
      _ = _ := by simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.mul_sum]
  rw [heq, hmass] at hnonneg
  change m^2 ≤ _
  change 0 ≤ (∑ i ∈ s, w i * (z i)^2) - 2*m*m + m^2*1 at hnonneg
  nlinarith

/-- A finite stationary nonnegative kernel is an L2 contraction. -/
theorem finite_stationary_L2 {ι : Type*} (s : Finset ι)
    (w : ι → ℝ) (R : ι → ι → ℝ) (f : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hR : ∀ i ∈ s, ∀ j ∈ s, 0 ≤ R i j)
    (hrow : ∀ i ∈ s, ∑ j ∈ s, w j * R i j = 1)
    (hcol : ∀ j ∈ s, ∑ i ∈ s, w i * R i j = 1) :
    (∑ i ∈ s, w i * (∑ j ∈ s, w j * R i j * f j)^2) ≤
      ∑ j ∈ s, w j * (f j)^2 := by
  calc
    (∑ i ∈ s, w i * (∑ j ∈ s, w j * R i j * f j)^2)
        ≤ ∑ i ∈ s, w i * (∑ j ∈ s, w j * R i j * (f j)^2) := by
          apply Finset.sum_le_sum
          intro i hi
          apply mul_le_mul_of_nonneg_left _ (hw i hi)
          exact weighted_square s (fun j => w j * R i j) f
            (fun j hj => mul_nonneg (hw j hj) (hR i hi j hj)) (hrow i hi)
    _ = ∑ i ∈ s, ∑ j ∈ s, (w i * R i j) * (w j * (f j)^2) := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j hj
      ring
    _ = ∑ j ∈ s, ∑ i ∈ s, (w i * R i j) * (w j * (f j)^2) := by
      rw [Finset.sum_comm]
    _ = ∑ j ∈ s, w j * (f j)^2 := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [← Finset.sum_mul, hcol j hj, one_mul]

/-- The constant part cancels for a centered function. -/
theorem centered_action {ι : Type*} (s : Finset ι) (w k r f : ι → ℝ)
    (c : ℝ) (h : ∀ j ∈ s, k j = c+(1-c)*r j)
    (hcenter : ∑ j ∈ s, w j * f j = 0) :
    (∑ j ∈ s, w j * k j * f j) = (1-c)*(∑ j ∈ s, w j*r j*f j) := by
  calc
    (∑ j ∈ s, w j * k j * f j) =
        c*(∑ j ∈ s, w j*f j)+(1-c)*(∑ j ∈ s, w j*r j*f j) := by
      rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro j hj
      rw [h j hj]
      ring
    _ = _ := by rw [hcenter, mul_zero, zero_add]

/-- Finite centered squared-norm contraction for a stationary residual kernel. -/
theorem finite_centered_contraction {ι : Type*} (s : Finset ι)
    (w f : ι → ℝ) (K R : ι → ι → ℝ) (c : ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hR : ∀ i ∈ s, ∀ j ∈ s, 0 ≤ R i j)
    (hrow : ∀ i ∈ s, ∑ j ∈ s, w j * R i j = 1)
    (hcol : ∀ j ∈ s, ∑ i ∈ s, w i * R i j = 1)
    (hK : ∀ i ∈ s, ∀ j ∈ s, K i j = c+(1-c)*R i j)
    (hcenter : ∑ j ∈ s, w j*f j = 0) :
    (∑ i ∈ s, w i * (∑ j ∈ s, w j*K i j*f j)^2) ≤
      (1-c)^2 * (∑ j ∈ s, w j*(f j)^2) := by
  calc
    (∑ i ∈ s, w i * (∑ j ∈ s, w j*K i j*f j)^2) =
      (1-c)^2*(∑ i ∈ s, w i*(∑ j ∈ s, w j*R i j*f j)^2) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i hi
      rw [centered_action s w (K i) (R i) f c (hK i hi) hcenter]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (finite_stationary_L2 s w R f hw hR hrow hcol) (sq_nonneg _)

/-- Exact normalization of the residual obtained by removing a constant density. -/
theorem normalized_residual {ι : Type*} (s : Finset ι) (w k : ι → ℝ)
    (c : ℝ) (hc : c < 1) (hmass : ∑ j ∈ s, w j = 1)
    (hrow : ∑ j ∈ s, w j*k j = 1) :
    (∑ j ∈ s, w j*((k j-c)/(1-c))) = 1 := by
  have hd : 1-c ≠ 0 := ne_of_gt (sub_pos.mpr hc)
  calc
    (∑ j ∈ s, w j*((k j-c)/(1-c))) =
        (∑ j ∈ s, w j*(k j-c))/(1-c) := by
      rw [Finset.sum_div]
      apply Finset.sum_congr rfl
      intro j hj
      ring
    _ = ((∑ j ∈ s, w j*k j)-c*(∑ j ∈ s, w j))/(1-c) := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      congr 1
      apply Finset.sum_congr rfl
      intro j hj
      ring
    _ = 1 := by rw [hrow, hmass, mul_one, div_self hd]

/-- End-to-end finite stationary weighted cross-ratio-to-centered-L2
    theorem, constructing and normalizing the residual inside the proof. -/
theorem finite_cross_ratio_L2 {ι : Type*} (s : Finset ι)
    (w f : ι → ℝ) (K : ι → ι → ℝ) (c : ℝ)
    (hc : c < 1) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hmass : ∑ i ∈ s, w i = 1)
    (hrow : ∀ i ∈ s, ∑ j ∈ s, w j*K i j = 1)
    (hcol : ∀ j ∈ s, ∑ i ∈ s, w i*K i j = 1)
    (hcross : ∀ i ∈ s, ∀ i' ∈ s, ∀ j ∈ s, ∀ j' ∈ s,
      c * K i j' * K i' j ≤ K i j * K i' j')
    (hcenter : ∑ j ∈ s, w j*f j = 0) :
    (∑ i ∈ s, w i * (∑ j ∈ s, w j*K i j*f j)^2) ≤
      (1-c)^2 * (∑ j ∈ s, w j*(f j)^2) := by
  let R := fun i j => (K i j-c)/(1-c)
  have hmin : ∀ i ∈ s, ∀ j ∈ s, c ≤ K i j := by
    intro i hi j hj
    exact finite_cross_ratio_minorization s s w w K c hw hw hmass hrow hcol hcross i hi j hj
  have hR : ∀ i ∈ s, ∀ j ∈ s, 0 ≤ R i j := by
    intro i hi j hj
    exact div_nonneg (sub_nonneg.mpr (hmin i hi j hj)) (sub_nonneg.mpr hc.le)
  have hr : ∀ i ∈ s, ∑ j ∈ s, w j*R i j = 1 := by
    intro i hi
    exact normalized_residual s w (K i) c hc hmass (hrow i hi)
  have hcolR : ∀ j ∈ s, ∑ i ∈ s, w i*R i j = 1 := by
    intro j hj
    exact normalized_residual s w (fun i => K i j) c hc hmass (hcol j hj)
  have hK : ∀ i ∈ s, ∀ j ∈ s, K i j = c+(1-c)*R i j := by
    intro i hi j hj
    dsimp [R]
    have hd : 1-c ≠ 0 := ne_of_gt (sub_pos.mpr hc)
    field_simp [hd]
    <;> ring
  exact finite_centered_contraction s w f K R c hw hR hr hcolR hK hcenter

#print axioms twist_double
#print axioms finite_cross_ratio_minorization
#print axioms weighted_square
#print axioms finite_stationary_L2
#print axioms centered_action
#print axioms finite_centered_contraction
#print axioms normalized_residual
#print axioms finite_cross_ratio_L2
end WilsonBoundaryCrossRatio
