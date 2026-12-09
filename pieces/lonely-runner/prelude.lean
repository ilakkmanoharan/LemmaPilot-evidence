namespace LemmaPilotLonelyRunner

def Seed {m : ℕ} (v : Fin (m+1) → ℝ) (c : ℝ) : Prop :=
  ∃ t : ℝ, 0 ≤ t ∧ ∀ i (z : ℤ), c ≤ |t*v i-z|

def Clears {m : ℕ} (v : Fin (m+1) → ℝ) (V δ t : ℝ) : Prop :=
  (∀ i (z : ℤ), δ < |t*v i-z|) ∧ ∀ z : ℤ, δ < |t*V-z|

def Window {m : ℕ} (v : Fin (m+1) → ℝ) (V δ : ℝ) : Prop :=
  ∃ L R : ℝ, 0 ≤ L ∧ L < R ∧ ∀ t ∈ Set.Icc L R, Clears v V δ t

def IntervalTransfer : Prop :=
  ∀ (m : ℕ) (v : Fin (m+1) → ℝ) (M V c δ : ℝ),
    0 < M → M ≤ V → (∀ i, 0 ≤ v i ∧ v i ≤ M) → 0 ≤ δ → δ < 1/2 → δ < c →
    δ*M < (c-δ)*V → Seed v c → Window v V δ

def PointTransfer : Prop :=
  ∀ (m : ℕ) (v : Fin (m+1) → ℝ) (M V c δ : ℝ),
    0 < M → M ≤ V → (∀ i, 0 ≤ v i ∧ v i ≤ M) → 0 ≤ δ → δ < 1/2 → δ < c →
    δ*M < (c-δ)*V → Seed v c → ∃ t, 0 ≤ t ∧ Clears v V δ t

def IntervalSampling : Prop :=
  ∀ L R q : ℝ, 0 ≤ L → 0 < q → 1/q ≤ R-L →
    ∃ a : ℤ, 0 ≤ a ∧ (a : ℝ)/q ∈ Set.Icc L R

def FineGridTransfer : Prop :=
  ∀ (m : ℕ) (v : Fin (m+1) → ℝ) (M V c δ : ℝ),
    0 < M → M ≤ V → (∀ i, 0 ≤ v i ∧ v i ≤ M) → 0 ≤ δ → δ < 1/2 → δ < c →
    δ*M < (c-δ)*V → Seed v c →
    ∃ Q : ℝ, 0 < Q ∧ ∀ q ≥ Q, ∃ a : ℤ, 0 ≤ a ∧ Clears v V δ ((a : ℝ)/q)

def CircleTransfer : Prop :=
  ∀ (m : ℕ) (v : Fin (m+1) → ℝ) (M V c δ : ℝ),
    0 < M → M ≤ V → (∀ i, 0 ≤ v i ∧ v i ≤ M) → 0 ≤ δ → δ < 1/2 → δ < c →
    δ*M < (c-δ)*V → Seed v c →
    ∃ t : ℝ, 0 ≤ t ∧
      (∀ i, δ < dist ((t*v i : ℝ) : UnitAddCircle) 0) ∧
      δ < dist ((t*V : ℝ) : UnitAddCircle) 0

def PairSumTransfer : Prop :=
  ∀ (S : Set ℝ) (V s M t d δ : ℝ), s ∈ S → 0 < V+s → 0 ≤ t →
    (∀ w ∈ S, |w| ≤ M) → (∀ w ∈ S, ∀ z : ℤ, d ≤ |t*w-z|) →
    M/(2*(V+s)) ≤ d-δ →
    ∃ a : ℤ, 0 ≤ a ∧ ∀ w ∈ insert V S, ∀ z : ℤ, δ ≤ |((a : ℝ)/(V+s))*w-z|

end LemmaPilotLonelyRunner

open LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def ResidueFamily : Prop :=
  ∀ k : ℕ, ResidueCertificate (block (1018+35*k) 1 2 3 19) 2 35

def WitnessFamily : Prop :=
  ∀ k : ℕ, CircleWitness (block (1018+35*k) 1 2 3 19)

def NoShortGrid : Prop :=
  ∀ q : ℕ, 0 < q → q ≤ 19 → ∀ a : ℕ,
    ¬ ∀ v ∈ block 1018 1 2 3 19, 1/19 ≤
      dist ((((a : ℝ)/q) * (v : ℝ) : ℝ) : UnitAddCircle) 0

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def NoUniformGridBound : Prop :=
  ∀ B : ℕ, ∃ m : ℕ, 1018 ≤ m ∧ ∀ q : ℕ, 0 < q → q ≤ B → ∀ a : ℕ,
    ¬ ∀ v ∈ block m 1 2 3 19, 1/19 ≤
      dist ((((a : ℝ)/q) * (v : ℝ) : ℝ) : UnitAddCircle) 0

def ShortGridCriterion : Prop :=
  ∀ m a b c d : ℕ,
    (∃ q n : ℕ, 0 < q ∧ q ≤ 19 ∧ ResidueCertificate (block m a b c d) n q) ↔
    ∃ q : ℕ, 15 ≤ q ∧ q ≤ 19 ∧ ∀ v ∈ block m a b c d, ¬ q ∣ v

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def AnchorFourteen : Prop :=
  ∀ L R m δ : ℝ, 0 < m → 0 ≤ δ → δ/m ≤ L → 13*R ≤ 1-2*δ → 1/m ≤ R-L →
    ∃ t ∈ Set.Icc L R, ∀ j : ℕ, j < 14 → ∀ z : ℤ, δ ≤ |t*(m+(j : ℝ))-z|

def FixedFreeWindow : Prop :=
  ∀ t ∈ Set.Icc ((1 : ℝ)/18) (1/17), ∀ v ∈ ([1,2,3,19] : List ℕ),
    (1 : ℝ)/19 ≤ dist ((t * (v : ℝ) : ℝ) : UnitAddCircle) 0

def FixedExtrasAllStarts : Prop :=
  ∀ m : ℕ, 1018 ≤ m → CircleWitness (block m 1 2 3 19)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def AnchoredSeed : Prop :=
  ∀ (m : ℕ) (extra : List ℕ) (L R c : ℝ),
    0 < m → 0 ≤ c → c/(m : ℝ) ≤ L → 13*R ≤ 1-2*c → 1/(m : ℝ) ≤ R-L →
    (∀ t ∈ Set.Icc L R, ∀ v ∈ extra, ∀ z : ℤ, c ≤ |t*(v : ℝ)-z|) →
    ∃ t : ℝ, 0 ≤ t ∧ ∀ v ∈ List.range' m 14 ++ extra, ∀ z : ℤ, c ≤ |t*(v : ℝ)-z|

def ListSlackTransfer : Prop :=
  ∀ (vs : List ℕ) (d : ℕ) (M c : ℝ), vs ≠ [] → 0 < M → M ≤ (d : ℝ) →
    (∀ v ∈ vs, (v : ℝ) ≤ M) → (1 : ℝ)/19 < c →
    M/19 < (c-1/19)*(d : ℝ) →
    (∃ t : ℝ, 0 ≤ t ∧ ∀ v ∈ vs, ∀ z : ℤ, c ≤ |t*(v : ℝ)-z|) →
    CircleWitness (vs ++ [d])

def BoundedThreeWindow : Prop :=
  ∀ (extra : List ℕ), (∀ v ∈ extra, 1 ≤ v ∧ v ≤ 16) →
    ∀ t ∈ Set.Icc ((1 : ℝ)/18) (1/17),
      ∀ v ∈ extra, ∀ z : ℤ, (1 : ℝ)/18 ≤ |t*(v : ℝ)-z|

def FarFourth : Prop :=
  ∀ (m a b c d : ℕ), 1018 ≤ m →
    (∀ v ∈ [a,b,c], 1 ≤ v ∧ v ≤ 16) → 18*(m+13) < d →
    CircleWitness (block m a b c d)

def EndpointCertificate (vs : List ℕ) : Prop :=
  ∃ w ∈ vs, ∃ a < 19*w, a % 19 = 1 ∧
    ∀ v ∈ vs, 19*w ≤ 19*((a*v)%(19*w)) ∧ 19*((a*v)%(19*w)) ≤ 18*(19*w)

def EndpointCriterion : Prop :=
  ∀ vs : List ℕ, vs ≠ [] → (∀ v ∈ vs, 0 < v) → (CircleWitness vs ↔ EndpointCertificate vs)

def BlockEndpointCriterion : Prop :=
  ∀ m a b c d : ℕ, 0 < m → 0 < a → 0 < b → 0 < c → 0 < d →
    (CircleWitness (block m a b c d) ↔ EndpointCertificate (block m a b c d))

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def AnchoredBlockWindow : Prop :=
  ∀ L R m δ ℓ : ℝ, 0 < m → 0 ≤ δ → δ/m ≤ L → 0 ≤ ℓ →
    13*R+(m+13)*ℓ ≤ 1-2*δ → 1/m ≤ R-ℓ-L →
    ∃ t : ℝ, L ≤ t ∧ t+ℓ ≤ R ∧
      ∀ s ∈ Set.Icc t (t+ℓ), ∀ j : ℕ, j < 14 → ∀ z : ℤ, δ ≤ |s*(m+(j : ℝ))-z|

def OnePhaseWindow : Prop :=
  ∀ x y δ : ℝ, 0 ≤ δ → δ ≤ 1/2 → x+2*δ ≤ y →
    ∃ s ∈ Set.Icc x y, ∀ z : ℤ, δ ≤ |s-z|

def LargestFourth : Prop :=
  ∀ (m a b c d : ℕ), 1018 ≤ m →
    (∀ v ∈ [a,b,c], 1 ≤ v ∧ v ≤ 16) → m+13 ≤ d →
    CircleWitness (block m a b c d)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def FastStrip : Prop :=
  ∀ m d : ℝ, 1018 ≤ m → 16*(m+13) ≤ 19*d →
    ∃ t ∈ Set.Icc ((1:ℝ)/19) (9/152),
      (∀ j : ℕ, j < 14 → ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(m+(j : ℝ))-z|) ∧
      ∀ z : ℤ, (1:ℝ)/19 ≤ |t*d-z|

def ModerateFourthBand : Prop :=
  ∀ m d : ℝ, 1018 ≤ m → 200 ≤ d → 19*d ≤ 16*(m+13) →
    ∃ L R : ℝ, ∃ k : ℕ, (1:ℝ)/19 ≤ L ∧ R ≤ 9/152 ∧ 1/m ≤ R-L ∧
      ((k : ℝ)+1/19)/d ≤ L ∧ R ≤ ((k : ℝ)+18/19)/d

def SmallFourthBand : Prop :=
  ∀ d : ℕ, 0 < d → d < 200 → d ≠ 18 →
    ∃ L R : ℝ, ∃ k : ℕ, (1:ℝ)/19 ≤ L ∧ R ≤ 9/152 ∧ 1/1018 ≤ R-L ∧
      ((k : ℝ)+1/19)/(d : ℝ) ≤ L ∧ R ≤ ((k : ℝ)+18/19)/(d : ℝ)

def ExceptionalFourthCertificate : Prop :=
  ∀ m a b c : ℕ, 1018 ≤ m → m < 1368 → (∀ v ∈ [a,b,c], 1 ≤ v ∧ v ≤ 16) →
    ∃ n q : ℕ, ResidueCertificate (block m a b c 18) n q

def BoundedThreeAnyFourth : Prop :=
  ∀ m a b c d : ℕ, 1018 ≤ m → (∀ v ∈ [a,b,c], 1 ≤ v ∧ v ≤ 16) → 0 < d →
    CircleWitness (block m a b c d)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def OutsideBoundedThreeProbe : Prop := EndpointCertificate (block 1018 1 20 37 100000)

def OutsideBoundedThreeWitness : Prop := CircleWitness (block 1018 1 20 37 100000)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

def CommonStripBarrier : Prop :=
  ∀ t ∈ Set.Icc ((1:ℝ)/19) (9/152),
    ¬ ((1:ℝ)/19 ≤ |17*t-1| ∧ (1:ℝ)/19 ≤ |18*t-1| ∧ (1:ℝ)/19 ≤ |19*t-1|)

end LemmaPilotLonelyRunner


namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def StripClearance (P : ℕ → Prop) : Prop :=
  ∀ v, P v → ∀ t ∈ Set.Icc ((1:ℝ)/19) (9/152), ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(v : ℝ)-z|

def StripException (P : ℕ → Prop) : Prop :=
  ∀ m a b c : ℕ, 1018 ≤ m → m < 1368 → (∀ v ∈ [a,b,c], P v) →
    CircleWitness (block m a b c 18)

def StripAnyFourth (P : ℕ → Prop) : Prop :=
  ∀ m a b c d : ℕ, 1018 ≤ m → (∀ v ∈ [a,b,c], P v) → 0 < d →
    CircleWitness (block m a b c d)

def FourthCaseGeometry : Prop :=
  ∀ P : ℕ → Prop, StripClearance P → StripException P → StripAnyFourth P

def WideStripClearance : Prop := StripClearance LonelyRunner.WiderExtras.StripSpeed

def WideStripException : Prop := StripException LonelyRunner.WiderExtras.StripSpeed

def WideStripAnyFourth : Prop := StripAnyFourth LonelyRunner.WiderExtras.StripSpeed

theorem strip_clearance_wide : WideStripClearance := by
  intro v hv t ht z
  have ht0 : 0 ≤ t := (by norm_num : (0:ℝ) ≤ 1/19).trans ht.1
  rcases hv with ⟨hl,hr⟩ | ⟨hl,hr⟩
  · have hlR : (1 : ℝ) ≤ v := by exact_mod_cast hl
    have hrR : (v : ℝ) ≤ 16 := by exact_mod_cast hr
    have hlo := mul_le_mul ht.1 hlR (by norm_num) ht0
    have hhi := mul_le_mul ht.2 hrR (Nat.cast_nonneg v) (by norm_num : (0:ℝ) ≤ 9/152)
    exact LonelyRunner.GridSampling.clears_band (k := 0) (by norm_num at *; linarith)
      (by norm_num at *; linarith) z
  · have hlR : (20 : ℝ) ≤ v := by exact_mod_cast hl
    have hrR : (v : ℝ) ≤ 32 := by exact_mod_cast hr
    have hlo := mul_le_mul ht.1 hlR (by norm_num) ht0
    have hhi := mul_le_mul ht.2 hrR (Nat.cast_nonneg v) (by norm_num : (0:ℝ) ≤ 9/152)
    exact LonelyRunner.GridSampling.clears_band (k := 1) (by norm_num at *; linarith)
      (by norm_num at *; linarith) z

theorem strip_transfer (anchor : AnchorFourteen) (fast : FastStrip)
    (moderate : ModerateFourthBand) (small : SmallFourthBand) (P : ℕ → Prop)
    (strip : StripClearance P) (exceptional : StripException P) : StripAnyFourth P := by
  intro m a b c d hm hsmall hd
  have hmR : (1018 : ℝ) ≤ m := by exact_mod_cast hm
  have hmP : (0 : ℝ) < m := by linarith
  have hdP : (0 : ℝ) < d := by exact_mod_cast hd
  have hmI : 1/(m : ℝ) ≤ 1/1018 := (div_le_iff₀ hmP).2 (by linarith)
  have assemble (t : ℝ) (ht : t ∈ Set.Icc ((1:ℝ)/19) (9/152))
      (hblock : ∀ j : ℕ, j < 14 → ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(m+(j : ℝ))-z|)
      (hfourth : ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(d : ℝ)-z|) :
      LonelyRunner.ConsecutiveGridCertificate.CircleWitness
        (LonelyRunner.ConsecutiveGridCertificate.block m a b c d) := by
    refine ⟨t, (by norm_num : (0:ℝ) ≤ 1/19).trans ht.1, ?_⟩
    intro v hv
    rw [dist_zero_right, UnitAddCircle.norm_eq]
    change v ∈ List.range' m 14 ++ [a,b,c,d] at hv
    rcases List.mem_append.1 hv with hv | hv
    · obtain ⟨j, hj, rfl⟩ := List.mem_range'.1 hv
      push_cast
      simpa using hblock j hj (round (t*(m+j)))
    · have hv' : v ∈ [a,b,c] ++ [d] := hv
      rcases List.mem_append.1 hv' with h | h
      · exact strip v (hsmall v h) t ht (round (t*(v : ℝ)))
      · have he : v = d := by simpa using h
        subst v
        exact hfourth _
  have fromBand (L R : ℝ) (k : ℕ) (hL : 1/19 ≤ L) (hR : R ≤ 9/152)
      (hw : 1/(m : ℝ) ≤ R-L) (hl : ((k : ℝ)+1/19)/(d : ℝ) ≤ L)
      (hr : R ≤ ((k : ℝ)+18/19)/(d : ℝ)) :
      LonelyRunner.ConsecutiveGridCertificate.CircleWitness
        (LonelyRunner.ConsecutiveGridCertificate.block m a b c d) := by
    obtain ⟨t, ht, hblock⟩ := anchor L R m (1/19) hmP (by norm_num)
      (((div_le_iff₀ hmP).2 (by linarith [hmR])).trans hL) (by linarith) hw
    refine assemble t ⟨hL.trans ht.1, ht.2.trans hR⟩ hblock ?_
    intro z
    apply LonelyRunner.GridSampling.clears_band (k := k)
    · exact (div_le_iff₀ hdP).1 (hl.trans ht.1)
    · have h := (le_div_iff₀ hdP).1 (ht.2.trans hr)
      push_cast
      linarith
  by_cases hfast : 16*((m : ℝ)+13) ≤ 19*(d : ℝ)
  · obtain ⟨t, ht, hb, hf⟩ := fast m d hmR hfast
    exact assemble t ht hb hf
  by_cases hmod : 200 ≤ d
  · have hmodR : (200 : ℝ) ≤ d := by exact_mod_cast hmod
    obtain ⟨L, R, k, hL, hR, hw, hl, hr⟩ := moderate m d hmR hmodR (le_of_lt (not_le.mp hfast))
    exact fromBand L R k hL hR hw hl hr
  by_cases hex : d = 18
  · subst d
    by_cases hlarge : 1368 ≤ m
    · have hlargeR : (1368 : ℝ) ≤ m := by exact_mod_cast hlarge
      apply fromBand (10/171) (9/152) 1 (by norm_num) (by norm_num) _ (by norm_num) (by norm_num)
      apply (div_le_iff₀ hmP).2
      linarith
    · exact exceptional m a b c hm (not_le.mp hlarge) hsmall
  · obtain ⟨L, R, k, hL, hR, hw, hl, hr⟩ := small d hd (not_le.mp hmod) hex
    exact fromBand L R k hL hR (hmI.trans hw) hl hr

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.WiderExtras

/-- Exact classification of positive integer speeds clearing the entire strip. -/
theorem full_strip_iff (v : ℕ) :
    FullStripSpeed v ↔
      ∀ t ∈ Set.Icc ((1:ℝ)/19) (9/152), ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(v : ℝ)-z| := by
  constructor
  · intro hv t ht z
    let k := (v-1)/19
    have hlNat : 19*k+1 ≤ v := by dsimp [k]; have := hv.1; omega
    have hhiNat : 9*v ≤ 8*(19*k+18) := hv.2.2
    have hlR : 19*(k : ℝ)+1 ≤ v := by exact_mod_cast hlNat
    have hhR : 9*(v : ℝ) ≤ 8*(19*(k : ℝ)+18) := by exact_mod_cast hhiNat
    have hlo := mul_le_mul_of_nonneg_right ht.1 (Nat.cast_nonneg v : (0:ℝ) ≤ v)
    have hhi := mul_le_mul_of_nonneg_right ht.2 (Nat.cast_nonneg v : (0:ℝ) ≤ v)
    apply LonelyRunner.GridSampling.clears_band (k := (k : ℤ)) _ _ z <;>
      push_cast <;> linarith
  · intro h
    have hLeft : (1:ℝ)/19 ∈ Set.Icc ((1:ℝ)/19) (9/152) :=
      ⟨le_rfl, by norm_num⟩
    have hRight : (9:ℝ)/152 ∈ Set.Icc ((1:ℝ)/19) (9/152) :=
      ⟨by norm_num, le_rfl⟩
    have hv : 0 < v := by
      by_contra! hn
      have he : v = 0 := by omega
      have hz := h _ hLeft 0
      norm_num [he] at hz
    have hvR : (0:ℝ) < v := by exact_mod_cast hv
    let k := (v-1)/19
    have hklo : 19*k+1 ≤ v := by dsimp [k]; omega
    have hkhi : v ≤ 19*(k+1) := by dsimp [k]; omega
    have hlR : 19*(k : ℝ)+1 ≤ v := by exact_mod_cast hklo
    have hhR : (v : ℝ) ≤ 19*((k : ℝ)+1) := by exact_mod_cast hkhi
    let atNext := ((k : ℝ)+1)/(v : ℝ)
    have hnextL : (1:ℝ)/19 ≤ atNext := (le_div_iff₀ hvR).2 (by linarith)
    have hnextR : (9:ℝ)/152 < atNext := by
      by_contra! hn
      have hx := h atNext ⟨hnextL, hn⟩ ((k : ℤ)+1)
      have he : atNext*(v : ℝ) = (k : ℝ)+1 := div_mul_cancel₀ _ hvR.ne'
      rw [he] at hx
      push_cast at hx
      norm_num at hx
    have hband : (9:ℝ)/152*(v : ℝ) < (k : ℝ)+1 := (lt_div_iff₀ hvR).1 hnextR
    have hUpper := h _ hRight ((k : ℤ)+1)
    push_cast at hUpper
    rw [abs_of_neg (sub_neg.mpr hband)] at hUpper
    have hr : 9*(v : ℝ) ≤ 8*(19*(k : ℝ)+18) := by linarith
    have hrN : 9*v ≤ 8*(19*k+18) := by exact_mod_cast hr
    have hlimit : v < 137 := by
      by_contra! hn
      have hnR : (137:ℝ) ≤ v := by exact_mod_cast hn
      linarith
    have h134 : v ≤ 134 := by
      by_contra! hn
      have he : v = 135 ∨ v = 136 := by omega
      rcases he with rfl | rfl <;> norm_num [k] at hrN
    exact ⟨hv,h134,hrN⟩

def FullStripClearance : Prop := StripClearance FullStripSpeed
def FullStripException : Prop := StripException FullStripSpeed
def FullStripAnyFourth : Prop := StripAnyFourth FullStripSpeed

def FullStripClassification : Prop :=
  ∀ v : ℕ, FullStripSpeed v ↔
    (∀ t ∈ Set.Icc ((1:ℝ)/19) (9/152), ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(v : ℝ)-z|)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

open LonelyRunner.ConsecutiveGridCertificate

def ShiftedStripClearance : Prop :=
  ∀ v, LonelyRunner.ShiftedStrip.Compatible v → ∀ t ∈ Set.Icc ((20:ℝ)/361) (9/152),
    ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(v : ℝ)-z|

def ShiftedFast : Prop :=
  ∀ m d : ℝ, 1018 ≤ m → 16*(m+13) ≤ 19*d →
    ∃ t ∈ Set.Icc ((20:ℝ)/361) (9/152),
      (∀ j : ℕ, j < 14 → ∀ z : ℤ, (1:ℝ)/19 ≤ |t*(m+(j : ℝ))-z|) ∧
      ∀ z : ℤ, (1:ℝ)/19 ≤ |t*d-z|

def ShiftedModerate : Prop :=
  ∀ m d : ℝ, 1018 ≤ m → 400 ≤ d → 19*d ≤ 16*(m+13) →
    ∃ L R : ℝ, ∃ k : ℕ, (20:ℝ)/361 ≤ L ∧ R ≤ 9/152 ∧ 1/m ≤ R-L ∧
      ((k : ℝ)+1/19)/d ≤ L ∧ R ≤ ((k : ℝ)+18/19)/d

def ShiftedSmall : Prop :=
  ∀ d : ℕ, 0 < d → d < 400 →
    ∃ L R : ℝ, ∃ k : ℕ, (20:ℝ)/361 ≤ L ∧ R ≤ 9/152 ∧ 1/3069 ≤ R-L ∧
      ((k : ℝ)+1/19)/(d : ℝ) ≤ L ∧ R ≤ ((k : ℝ)+18/19)/(d : ℝ)

def ShiftedAnyFourth : Prop :=
  ∀ m a b c d : ℕ, 3069 ≤ m → (∀ v ∈ [a,b,c], LonelyRunner.ShiftedStrip.Compatible v) →
    0 < d → CircleWitness (block m a b c d)

def ShiftedEarlyCertificate : Prop := EndpointCertificate (block 1018 19 38 57 17)
def ShiftedEarlyWitness : Prop := CircleWitness (block 1018 19 38 57 17)

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

def CollapsedRegimes : Prop :=
  ∀ k m : ℕ, 10 ≤ k → k ≤ 12 → Nat.Prime (k+1) → 8 ≤ m → m ≤ 9 → m ≤ k-2 →
    (k=10 ∧ m=8) ∨ (k=12 ∧ (m=8 ∨ m=9))

def ModularToCircleAtDenominator : Prop :=
  ∀ p a q v : ℕ, 0 < p → 0 < q →
    q ≤ p*((a*v)%q) → p*((a*v)%q) ≤ (p-1)*q →
    (1:ℝ)/(p : ℝ) ≤ dist ((((a : ℝ)/q)*(v : ℝ) : ℝ) : UnitAddCircle) 0

def SingletonMaximalPrimeShell : Prop :=
  ∀ (p m : ℕ) (z : Fin m → ℕ) (i₀ : Fin m),
    Nat.Prime p → m < p-1 → 0 < z i₀ → p ∣ z i₀ →
    (∀ i, z i ≤ z i₀) → (∀ i, p ∣ z i → i = i₀) →
    ∃ t : ℝ, 0 ≤ t ∧ ∀ i, (1:ℝ)/(p : ℝ) ≤
      dist ((t*(z i : ℝ) : ℝ) : UnitAddCircle) 0

end LemmaPilotLonelyRunner

namespace LemmaPilotLonelyRunner

def BoundedPrimeShell : Prop :=
  ∀ (p m V : ℕ) (z : Fin m → ℕ), Nat.Prime p → 0 < V →
    (∀ i, p ∣ z i → V ≤ z i ∧ z i ≤ (p-1)*V) →
    (∀ i, ¬ p ∣ z i → z i ≤ 2*V) →
    (∑ i ∈ Finset.univ.filter (fun i => ¬ p ∣ z i), if z i ≤ V then 1 else 2) < p-1 →
    ∃ t : ℝ, 0 ≤ t ∧ ∀ i, (1:ℝ)/(p : ℝ) ≤
      dist ((t*(z i : ℝ) : ℝ) : UnitAddCircle) 0

end LemmaPilotLonelyRunner
