import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Tactic.NormNum

namespace LonelyRunner.BoundedExtras

def finiteLeft (d k : ℕ) : ℚ := max (1/19) (((k : ℚ)+1/19)/d)
def finiteRight (d k : ℕ) : ℚ := min (9/152) (((k : ℚ)+18/19)/d)

private theorem finiteWidth :
    ∀ d : Fin 200, 0 < d.val → d.val ≠ 18 →
      ∃ k : Fin 13, (1 : ℚ)/1018 ≤ finiteRight d.val k.val - finiteLeft d.val k.val := by
  decide +kernel

theorem small_fourth_window (d : ℕ) (hd : 0 < d) (hsmall : d < 200) (h18 : d ≠ 18) :
    ∃ L R : ℝ, ∃ k : ℕ, (1:ℝ)/19 ≤ L ∧ R ≤ 9/152 ∧ 1/1018 ≤ R-L ∧
      ((k : ℝ)+1/19)/(d : ℝ) ≤ L ∧ R ≤ ((k : ℝ)+18/19)/(d : ℝ) := by
  obtain ⟨k, hk⟩ := finiteWidth ⟨d,hsmall⟩ hd h18
  let L := finiteLeft d k.val
  let R := finiteRight d k.val
  refine ⟨(L:ℝ),(R:ℝ),k.val, ?_, ?_, ?_, ?_, ?_⟩
  · have h := (Rat.cast_le (K := ℝ)).2 (show (1:ℚ)/19 ≤ L by exact le_max_left _ _)
    simpa [Rat.cast_div] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show R ≤ (9:ℚ)/152 by exact min_le_left _ _)
    simpa [Rat.cast_div] using h
  · have h := (Rat.cast_le (K := ℝ)).2 hk
    simpa [Rat.cast_div, Rat.cast_sub, L, R] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show ((k.val:ℚ)+1/19)/d ≤ L by exact le_max_right _ _)
    simpa [Rat.cast_div, Rat.cast_add] using h
  · have h := (Rat.cast_le (K := ℝ)).2 (show R ≤ ((k.val:ℚ)+18/19)/d by exact min_le_right _ _)
    simpa [Rat.cast_div, Rat.cast_add] using h

private def allSmallSpeeds (m : ℕ) : List ℕ :=
  List.range' m 14 ++ List.range' 1 16 ++ [18]

private def gridGood (m a q : ℕ) : Bool :=
  (allSmallSpeeds m).all fun v => decide
    (q ≤ 19*((a*v)%q) ∧ 19*((a*v)%q) ≤ 18*q)

private def boundedCandidates (m : ℕ) : List (ℕ × ℕ) :=
  [(1,19), (10,171), (19*((10*m-9+170)/171)+1,19*m),
    (19*(6*m/17-1)+1,19*m)]

private theorem bounded18 :
    ∀ m : Fin 350, (boundedCandidates (1018+m.val)).any
      (fun p => gridGood (1018+m.val) p.1 p.2) = true := by
  decide +kernel

/-- The only small extra whose common-band width can be less than 1/1018
has an exact four-candidate certificate for the required finite start range. -/
theorem fourth18_certificate (m : ℕ) (hm : 1018 ≤ m) (hhi : m < 1368) :
    ∃ a q : ℕ, 0 < q ∧ ∀ v ∈ allSmallSpeeds m,
      q ≤ 19*((a*v)%q) ∧ 19*((a*v)%q) ≤ 18*q := by
  let i : Fin 350 := ⟨m-1018, by omega⟩
  have he : 1018+i.val = m := by dsimp [i]; omega
  have h := bounded18 i
  rw [he, List.any_eq_true] at h
  obtain ⟨⟨a,q⟩, hmem, hg⟩ := h
  have hq : 0 < q := by
    simp [boundedCandidates] at hmem
    rcases hmem with h | h | h | h <;> omega
  refine ⟨a,q,hq,?_⟩
  intro v hv
  exact of_decide_eq_true ((List.all_eq_true.mp hg) v hv)

theorem fourth18_subset_certificate (m a b c : ℕ) (hm : 1018 ≤ m) (hhi : m < 1368)
    (hsmall : ∀ v ∈ [a,b,c], 1 ≤ v ∧ v ≤ 16) :
    ∃ n q : ℕ, 0 < q ∧ ∀ v ∈ List.range' m 14 ++ [a,b,c,18],
      q ≤ 19*((n*v)%q) ∧ 19*((n*v)%q) ≤ 18*q := by
  obtain ⟨n,q,hq,h⟩ := fourth18_certificate m hm hhi
  refine ⟨n,q,hq,?_⟩
  intro v hv
  apply h v
  rcases List.mem_append.1 hv with hv | hv
  · exact List.mem_append_left _ (List.mem_append_left _ hv)
  · change v ∈ [a,b,c] ++ [18] at hv
    rcases List.mem_append.1 hv with hv | hv
    · obtain ⟨hl,hr⟩ := hsmall v hv
      exact List.mem_append_left _ (List.mem_append_right _
        (List.mem_range'_1.mpr ⟨hl, by omega⟩))
    · exact List.mem_append_right _ hv

#print axioms small_fourth_window
#print axioms fourth18_subset_certificate

end LonelyRunner.BoundedExtras
