import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Tactic.NormNum

namespace LonelyRunner.ShiftedStrip

def lap (v : ℕ) : ℕ := (20*v-19)/361

def Compatible (v : ℕ) : Prop :=
  0 < v ∧ v ≤ 218 ∧ 9*v ≤ 8*(19*lap v+18)

/-- The finite membership formula selects 104 candidate speeds. -/
theorem compatible_count :
    ((List.range' 1 218).filter (fun v => decide (9*v ≤ 8*(19*lap v+18)))).length = 104 := by
  decide +kernel

private def left (d k : ℕ) : ℚ := max (20/361) (((k : ℚ)+1/19)/d)
private def right (d k : ℕ) : ℚ := min (9/152) (((k : ℚ)+18/19)/d)

private theorem finiteWidth :
    ∀ d : Fin 400, 0 < d.val →
      ∃ k : Fin 25, (1 : ℚ)/3069 ≤ right d.val k.val-left d.val k.val := by
  decide +kernel

theorem small_band (d : ℕ) (hd : 0 < d) (hsmall : d < 400) :
    ∃ L R : ℝ, ∃ k : ℕ, (20:ℝ)/361 ≤ L ∧ R ≤ 9/152 ∧ 1/3069 ≤ R-L ∧
      ((k : ℝ)+1/19)/(d : ℝ) ≤ L ∧ R ≤ ((k : ℝ)+18/19)/(d : ℝ) := by
  obtain ⟨k, hk⟩ := finiteWidth ⟨d,hsmall⟩ hd
  let L := left d k.val
  let R := right d k.val
  refine ⟨(L:ℝ),(R:ℝ),k.val, ?_, ?_, ?_, ?_, ?_⟩
  · have h := (Rat.cast_le (K := ℝ)).2 (show (20:ℚ)/361 ≤ L by exact le_max_left _ _)
    simpa [Rat.cast_div] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show R ≤ (9:ℚ)/152 by exact min_le_left _ _)
    simpa [Rat.cast_div] using h
  · have h := (Rat.cast_le (K := ℝ)).2 hk
    simpa [Rat.cast_div, Rat.cast_sub, L, R] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show ((k.val:ℚ)+1/19)/d ≤ L by exact le_max_right _ _)
    simpa [Rat.cast_div, Rat.cast_add] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show R ≤ ((k.val:ℚ)+18/19)/d by exact min_le_right _ _)
    simpa [Rat.cast_div, Rat.cast_add] using h

#print axioms small_band

end LonelyRunner.ShiftedStrip
