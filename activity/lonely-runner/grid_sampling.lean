import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Round
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

namespace LonelyRunner.GridSampling

/-- A closed interval at least one grid step wide contains a grid point.
The explicit numerator is the ceiling of the scaled left endpoint. -/
theorem ceil_mem {L R q : ℝ} (hL : 0 ≤ L) (hq : 0 < q)
    (hwidth : 1 / q ≤ R - L) :
    ∃ a : ℤ, 0 ≤ a ∧ (a : ℝ) / q ∈ Set.Icc L R := by
  let a := ⌈q * L⌉
  have hleft : q * L ≤ (a : ℝ) := Int.le_ceil _
  have ha : 0 ≤ a := by exact_mod_cast (mul_nonneg hq.le hL).trans hleft
  have hright : (a : ℝ) < q * L + 1 := Int.ceil_lt_add_one _
  have hstep : 1 ≤ (R - L) * q := (div_le_iff₀ hq).mp hwidth
  refine ⟨a, ha, ⟨?_, ?_⟩⟩
  · exact (le_div_iff₀ hq).2 (by simpa [mul_comm] using hleft)
  · exact (div_le_iff₀ hq).2 (by linarith [mul_comm q L, mul_comm q R, sub_mul R L q])

theorem clears_band {x δ : ℝ} {k : ℤ} (hlo : (k : ℝ)+δ ≤ x)
    (hhi : x ≤ (k : ℝ)+1-δ) (z : ℤ) : δ ≤ |x-z| := by
  by_cases hz : z ≤ k
  · have hzR : (z : ℝ) ≤ k := by exact_mod_cast hz
    exact le_trans (by linarith) (le_abs_self _)
  · have hz' : k+1 ≤ z := by omega
    have hzR : (k : ℝ)+1 ≤ z := by exact_mod_cast hz'
    exact le_trans (by linarith) (neg_le_abs _)

/-- A free-speed window can absorb fourteen consecutive speeds by anchoring the
phase of the first speed at the lower edge of a lap band. -/
theorem anchor_fourteen {L R m δ : ℝ}
    (hm : 0 < m) (hδ : 0 ≤ δ) (hL : δ/m ≤ L) (hR : 13*R ≤ 1-2*δ)
    (hlen : 1/m ≤ R-L) :
    ∃ t ∈ Set.Icc L R, ∀ j : ℕ, j < 14 → ∀ z : ℤ, δ ≤ |t*(m+(j : ℝ))-z| := by
  obtain ⟨a, _, hleft, hright⟩ := ceil_mem
    (show 0 ≤ L-δ/m by linarith) hm
    (show 1/m ≤ (R-δ/m)-(L-δ/m) by linarith)
  let t := (a : ℝ)/m + δ/m
  have htL : L ≤ t := by dsimp [t]; linarith
  have htR : t ≤ R := by dsimp [t]; linarith
  have ht : 0 ≤ t := ((div_nonneg hδ hm.le).trans hL).trans htL
  have hphase : t*m = (a : ℝ)+δ := by
    dsimp [t]
    rw [add_mul, div_mul_cancel₀ _ hm.ne', div_mul_cancel₀ _ hm.ne']
  refine ⟨t, ⟨htL, htR⟩, ?_⟩
  intro j hj z
  have hjR : (j : ℝ) ≤ 13 := by exact_mod_cast (show j ≤ 13 by omega)
  have hlow : 0 ≤ t * (j : ℝ) := mul_nonneg ht (by positivity)
  have hhigh : t * (j : ℝ) ≤ 1-2*δ := by
    have hu := mul_le_mul htR hjR (Nat.cast_nonneg j) (ht.trans htR)
    linarith
  apply clears_band (k := a) _ _ z <;> rw [mul_add, hphase] <;> linarith

/-- Anchoring at the left edge of a lap band can leave an entire window
open to the right, provided its worst-case phase loss fits the band. -/
theorem anchor_fourteen_window {L R m δ ℓ : ℝ}
    (hm : 0 < m) (hδ : 0 ≤ δ) (hL : δ/m ≤ L) (hℓ : 0 ≤ ℓ)
    (hbudget : 13*R+(m+13)*ℓ ≤ 1-2*δ)
    (hlen : 1/m ≤ R-ℓ-L) :
    ∃ t : ℝ, L ≤ t ∧ t+ℓ ≤ R ∧
      ∀ s ∈ Set.Icc t (t+ℓ), ∀ j : ℕ, j < 14 → ∀ z : ℤ, δ ≤ |s*(m+(j : ℝ))-z| := by
  obtain ⟨a, _, hleft, hright⟩ := ceil_mem
    (show 0 ≤ L-δ/m by linarith) hm
    (show 1/m ≤ (R-ℓ-δ/m)-(L-δ/m) by linarith)
  let t := (a : ℝ)/m + δ/m
  have htL : L ≤ t := by dsimp [t]; linarith
  have htR : t+ℓ ≤ R := by dsimp [t]; linarith
  have ht : 0 ≤ t := ((div_nonneg hδ hm.le).trans hL).trans htL
  have hphase : t*m = (a : ℝ)+δ := by
    dsimp [t]
    rw [add_mul, div_mul_cancel₀ _ hm.ne', div_mul_cancel₀ _ hm.ne']
  refine ⟨t, htL, htR, ?_⟩
  intro s hs j hj z
  have hjR : (j : ℝ) ≤ 13 := by exact_mod_cast (show j ≤ 13 by omega)
  have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg _
  have hs0 : 0 ≤ s := ht.trans hs.1
  have hsm : 0 ≤ s-t := sub_nonneg.mpr hs.1
  have hlo : t*m ≤ s*m := mul_le_mul_of_nonneg_right hs.1 hm.le
  have hlowJ : 0 ≤ s*(j : ℝ) := mul_nonneg hs0 hj0
  have htime : t ≤ R := by linarith
  have hR0 : 0 ≤ R := ht.trans htime
  have hhighJ : t*(j : ℝ) ≤ R*13 := mul_le_mul htime hjR hj0 hR0
  have hshift : (s-t)*(m+(j : ℝ)) ≤ ℓ*(m+13) :=
    mul_le_mul (by linarith [hs.2]) (by linarith) (add_nonneg hm.le hj0) hℓ
  have he : s*(m+(j : ℝ)) = t*m+t*(j : ℝ)+(s-t)*(m+(j : ℝ)) := by ring
  apply clears_band (k := a) _ _ z
  · rw [mul_add]
    linarith
  · rw [he, hphase]
    linarith

/-- At clearance δ, one extra phase always clears somewhere in any closed
interval of phase length at least 2δ. -/
theorem clear_one_on_interval {x y δ : ℝ}
    (hδ : 0 ≤ δ) (hhalf : δ ≤ 1/2) (hxy : x+2*δ ≤ y) :
    ∃ s ∈ Set.Icc x y, ∀ z : ℤ, δ ≤ |s-z| := by
  let k := ⌊x⌋
  have hk : (k : ℝ) ≤ x := Int.floor_le x
  have hk' : x < (k : ℝ)+1 := Int.lt_floor_add_one x
  by_cases hlo : x < (k : ℝ)+δ
  · refine ⟨(k : ℝ)+δ, ⟨hlo.le, by linarith⟩, ?_⟩
    exact clears_band le_rfl (by linarith)
  · by_cases hhi : x ≤ (k : ℝ)+1-δ
    · refine ⟨x, ⟨le_rfl, by linarith⟩, ?_⟩
      exact clears_band (le_of_not_gt hlo) hhi
    · refine ⟨(k : ℝ)+1+δ, ⟨by linarith, by linarith⟩, ?_⟩
      apply clears_band (k := k+1) <;> push_cast <;> linarith

/-- The time strip obtained by requiring the fourth speed to stay in one lap.
The upper bound on its speed ensures the strip is at least 1/m wide. -/
theorem moderate_fourth_band_with_left {m d B : ℝ} (hm : 1018 ≤ m) (hd : 1 ≤ d)
    (hB : 1/19 ≤ B) (hroom : 1/d + 1/m ≤ 9/152-B)
    (hsize : 19*d ≤ 16*(m+13)) :
    ∃ L R : ℝ, ∃ k : ℕ, B ≤ L ∧ R ≤ 9/152 ∧ 1/m ≤ R-L ∧
      ((k : ℝ)+1/19)/d ≤ L ∧ R ≤ ((k : ℝ)+18/19)/d := by
  have hmP : 0 < m := by linarith
  have hdP : 0 < d := by linarith
  have hshift : (1:ℝ)/19/d ≤ B := ((div_le_iff₀ hdP).2 (by linarith) : (1:ℝ)/19/d ≤ 1/19).trans hB
  have hwidth : 1/d ≤ (9/152-1/m-1/19/d)-(B-1/19/d) := by linarith
  obtain ⟨a, ha, hlo, hhi⟩ := ceil_mem (sub_nonneg.mpr hshift) hdP hwidth
  let L := (a : ℝ)/d+1/19/d
  have he : (a.toNat : ℝ) = a := by
    rw [← Int.cast_natCast, Int.toNat_of_nonneg ha]
  have hL : ((a.toNat : ℝ)+1/19)/d = L := by rw [he,add_div]
  refine ⟨L,L+1/m,a.toNat,by dsimp [L]; linarith,by dsimp [L]; linarith,
    by linarith,hL.le,?_⟩
  have hdm : d/m ≤ 17/19 := (div_le_iff₀ hmP).2 (by linarith)
  apply (le_div_iff₀ hdP).2
  rw [add_mul, ← hL, div_mul_cancel₀ _ hdP.ne', div_mul_eq_mul_div, one_mul]
  linarith

theorem moderate_fourth_band {m d : ℝ} (hm : 1018 ≤ m) (hd : 200 ≤ d)
    (hsize : 19*d ≤ 16*(m+13)) :
    ∃ L R : ℝ, ∃ k : ℕ, (1:ℝ)/19 ≤ L ∧ R ≤ 9/152 ∧ 1/m ≤ R-L ∧
      ((k : ℝ)+1/19)/d ≤ L ∧ R ≤ ((k : ℝ)+18/19)/d := by
  have hmP : 0 < m := by linarith
  have hdP : 0 < d := by linarith
  have hmI : 1/m ≤ 1/1018 := (div_le_iff₀ hmP).2 (by linarith)
  have hdI : 1/d ≤ 1/200 := (div_le_iff₀ hdP).2 (by linarith)
  exact moderate_fourth_band_with_left hm (by linarith) le_rfl (by linarith) hsize

/-- A fast fourth speed crosses a full bad arc while the block remains clear
in the common strip [1/19, 9/152]. -/
theorem fast_fourth_in_strip_with_left {m d B : ℝ} (hm : 1018 ≤ m)
    (hB : 1/19 ≤ B) (hB' : B ≤ 20/361)
    (hd : 16*(m+13) ≤ 19*d) :
    ∃ t ∈ Set.Icc B (9/152),
      (∀ j : ℕ, j < 14 → ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(m+(j : ℝ))-z|) ∧
      ∀ z : ℤ, (1:ℝ)/19 ≤ |t*d-z| := by
  let M := m+13
  let ℓ := 1/(8*M)
  have hmP : 0 < m := by linarith
  have hM : 0 < M := by dsimp [M]; linarith
  have hdP : 0 < d := by linarith
  have hℓ : 0 ≤ ℓ := by dsimp [ℓ]; positivity
  have hproduct : M*ℓ = 1/8 := by dsimp [ℓ]; field_simp
  have hmI : 1/m ≤ 1/1018 := (div_le_iff₀ hmP).2 (by linarith)
  have hℓI : ℓ ≤ 1/8144 := by
    dsimp [ℓ]
    apply (div_le_iff₀ (show 0 < 8*M by positivity)).2
    dsimp [M]
    linarith
  obtain ⟨a, haL, haR, hblock⟩ := anchor_fourteen_window hmP
    (show 0 ≤ (1:ℝ)/19 by norm_num) (((div_le_iff₀ hmP).2 (by linarith) : (1:ℝ)/19/m ≤ 1/19).trans hB) hℓ
    (show 13*(9/152:ℝ)+M*ℓ ≤ 1-2*(1/19) by rw [hproduct]; norm_num)
    (show 1/m ≤ 9/152-ℓ-B by linarith)
  have hp : 16*(M*ℓ) ≤ 19*(d*ℓ) := by
    simpa only [mul_assoc] using mul_le_mul_of_nonneg_right hd hℓ
  rw [hproduct] at hp
  have hphaseLen : a*d+2*(1/19:ℝ) ≤ (a+ℓ)*d := by
    rw [add_mul]
    linarith
  obtain ⟨x, hx, hnew⟩ := clear_one_on_interval
    (show 0 ≤ (1:ℝ)/19 by norm_num) (by norm_num) hphaseLen
  let t := x/d
  have ht : t ∈ Set.Icc a (a+ℓ) :=
    ⟨(le_div_iff₀ hdP).2 hx.1, (div_le_iff₀ hdP).2 hx.2⟩
  refine ⟨t, ⟨haL.trans ht.1, ht.2.trans haR⟩, hblock t ht, ?_⟩
  intro z
  have hphase : t*d = x := div_mul_cancel₀ _ hdP.ne'
  rw [hphase]
  exact hnew z

theorem fast_fourth_in_strip {m d : ℝ} (hm : 1018 ≤ m)
    (hd : 16*(m+13) ≤ 19*d) :
    ∃ t ∈ Set.Icc ((1:ℝ)/19) (9/152),
      (∀ j : ℕ, j < 14 → ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(m+(j : ℝ))-z|) ∧
      ∀ z : ℤ, (1:ℝ)/19 ≤ |t*d-z| :=
  fast_fourth_in_strip_with_left hm le_rfl (by norm_num) hd

/-- The common strip used for speeds 1 through 16 does not extend to
arbitrary triples: speeds 17, 18, and 19 cannot all clear there. -/
theorem common_strip_barrier {t : ℝ} (ht : t ∈ Set.Icc ((1:ℝ)/19) (9/152)) :
    ¬ ((1:ℝ)/19 ≤ |17*t-1| ∧ (1:ℝ)/19 ≤ |18*t-1| ∧ (1:ℝ)/19 ≤ |19*t-1|) := by
  rintro ⟨h17,h18,h19⟩
  by_cases h : 0 ≤ 18*t-1
  · rw [abs_of_nonneg h] at h18
    have hbad : |17*t-1| < (1:ℝ)/19 := abs_lt.mpr ⟨by linarith, by linarith [ht.2]⟩
    exact (not_lt_of_ge h17) hbad
  · rw [abs_of_nonpos (le_of_not_ge h)] at h18
    have he : 19*t-1 = 0 := by linarith [ht.1]
    rw [he, abs_zero] at h19
    norm_num at h19

end LonelyRunner.GridSampling
