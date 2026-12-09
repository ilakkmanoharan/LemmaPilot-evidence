import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace LonelyRunner.EndpointGrid

theorem residue_iff_clear (a q v : ℕ) (hq : 0 < q) :
    (q ≤ 19 * ((a*v) % q) ∧ 19 * ((a*v) % q) ≤ 18*q) ↔
    (1 : ℝ)/19 ≤ dist ((((a : ℝ)/q) * (v : ℝ) : ℝ) : UnitAddCircle) 0 := by
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  let r := (a*v) % q
  have hr : r ≤ q := (Nat.mod_lt _ hq).le
  rw [dist_zero_right, UnitAddCircle.norm_eq, div_mul_eq_mul_div,
    ← Nat.cast_mul, abs_sub_round_div_natCast_eq, Nat.cast_min,
    Nat.cast_sub hr, ← min_div_div_right hqR.le, le_min_iff]
  change (q ≤ 19*r ∧ 19*r ≤ 18*q) ↔
    (1 : ℝ)/19 ≤ (r : ℝ)/q ∧ (1 : ℝ)/19 ≤ ((q : ℝ)-r)/q
  constructor
  · rintro ⟨hlo,hhi⟩
    have hl : (q : ℝ) ≤ 19*(r : ℝ) := by exact_mod_cast hlo
    have hh : 19*(r : ℝ) ≤ 18*(q : ℝ) := by exact_mod_cast hhi
    constructor <;> apply (le_div_iff₀ hqR).2 <;> linarith
  · rintro ⟨hl,hh⟩
    have hlo := (le_div_iff₀ hqR).1 hl
    have hhi := (le_div_iff₀ hqR).1 hh
    exact ⟨by exact_mod_cast (show (q : ℝ) ≤ 19*(r : ℝ) by linarith),
      by exact_mod_cast (show 19*(r : ℝ) ≤ 18*(q : ℝ) by linarith)⟩

/-- At clearance 1/19 any nonempty intersection of good lap bands has
a left endpoint on one of the input-dependent grids of denominator 19*v. -/
theorem certificate_iff (vs : List ℕ) (hne : vs ≠ []) (hv : ∀ v ∈ vs, 0 < v) :
    (∃ t : ℝ, 0 ≤ t ∧ ∀ v ∈ vs,
      (1 : ℝ)/19 ≤ dist ((t * (v : ℝ) : ℝ) : UnitAddCircle) 0) ↔
    ∃ w ∈ vs, ∃ a < 19*w, a % 19 = 1 ∧ ∀ v ∈ vs,
      19*w ≤ 19 * ((a*v) % (19*w)) ∧ 19 * ((a*v) % (19*w)) ≤ 18*(19*w) := by
  constructor
  · rintro ⟨t, ht, hclear⟩
    let k (v : ℕ) := ⌊t*(v : ℝ)⌋₊
    let left (v : ℕ) := ((k v : ℝ)+1/19)/(v : ℝ)
    have hband (v : ℕ) (hmem : v ∈ vs) :
        (k v : ℝ)+1/19 ≤ t*(v : ℝ) ∧ t*(v : ℝ) ≤ (k v : ℝ)+1-1/19 := by
      have h := hclear v hmem
      rw [dist_zero_right, UnitAddCircle.norm_eq, abs_sub_round_eq_min, le_min_iff] at h
      have he : Int.fract (t*(v : ℝ)) = t*(v : ℝ) - (k v : ℝ) := by
        dsimp [k]
        rw [Int.fract, ← Int.natCast_floor_eq_floor (mul_nonneg ht (Nat.cast_nonneg v)),
          Int.cast_natCast]
      rw [he] at h
      exact ⟨by linarith [h.1], by linarith [h.2]⟩
    have hneSet : vs.toFinset.Nonempty := by
      cases vs with
      | nil => exact (hne rfl).elim
      | cons v rest => exact ⟨v, by simp⟩
    obtain ⟨w, hw, hmax⟩ := vs.toFinset.exists_max_image left hneSet
    have hw' := List.mem_toFinset.mp hw
    have hwR : (0 : ℝ) < w := by exact_mod_cast (hv w hw')
    have hleft : left w ≤ t := (div_le_iff₀ hwR).2 (hband w hw').1
    let original := 19*k w+1
    let q := 19*w
    have hq : 0 < q := Nat.mul_pos (by decide) (hv w hw')
    have he : (original : ℝ)/q = left w := by
      dsimp [original, q, left]
      push_cast
      field_simp
    have hanchor : (original%q)%19 = 1 := by
      rw [Nat.mod_mod_of_dvd _ (dvd_mul_right 19 w)]
      dsimp [original]
      omega
    refine ⟨w, hw', original%q, Nat.mod_lt _ hq, hanchor, ?_⟩
    intro v hmem
    have hvR : (0 : ℝ) < v := by exact_mod_cast (hv v hmem)
    have hlo := (div_le_iff₀ hvR).1 (hmax v (List.mem_toFinset.mpr hmem))
    have hhi := (mul_le_mul_of_nonneg_right hleft hvR.le).trans (hband v hmem).2
    have hcert := (residue_iff_clear original q v hq).2 (by
      rw [he, dist_zero_right, UnitAddCircle.norm_eq]
      let z := round (left w * (v : ℝ))
      change (1:ℝ)/19 ≤ |left w * (v : ℝ) - z|
      by_cases hz : z ≤ (k v : ℤ)
      · have hzR : (z : ℝ) ≤ (k v : ℝ) := by exact_mod_cast hz
        exact (show (1:ℝ)/19 ≤ left w * (v : ℝ) - z by dsimp [left] at hlo; linarith).trans
          (le_abs_self _)
      · have hz' : (k v : ℤ)+1 ≤ z := by omega
        have hzR : (k v : ℝ)+1 ≤ z := by exact_mod_cast hz'
        exact (show (1:ℝ)/19 ≤ -(left w * (v : ℝ) - z) by linarith).trans (neg_le_abs _))
    have hmod : ((original % q)*v) % q = (original*v) % q := by
      rw [Nat.mul_mod (original % q), Nat.mod_mod, ← Nat.mul_mod]
    rwa [show 19*w = q by rfl, hmod]
  · rintro ⟨w, hw, a, _, _, ha⟩
    have hq : 0 < 19*w := by have := hv w hw; omega
    refine ⟨(a : ℝ)/(19*w : ℕ), div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _), ?_⟩
    intro v hmem
    exact (residue_iff_clear a _ v hq).1 (ha v hmem)

#print axioms certificate_iff

end LonelyRunner.EndpointGrid
