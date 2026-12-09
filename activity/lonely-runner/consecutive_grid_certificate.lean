import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace LonelyRunner.ConsecutiveGridCertificate

def ResidueCertificate (vs : List ℕ) (a q : ℕ) : Prop :=
  0 < q ∧ ∀ v ∈ vs, q ≤ 19 * ((a*v) % q) ∧ 19 * ((a*v) % q) ≤ 18*q

def CircleWitness (vs : List ℕ) : Prop :=
  ∃ t : ℝ, 0 ≤ t ∧ ∀ v ∈ vs, 1 / 19 ≤ dist ((t * (v : ℝ) : ℝ) : UnitAddCircle) 0

theorem phase_dist (a q v : ℕ) :
    dist ((((a : ℝ) / q) * (v : ℝ) : ℝ) : UnitAddCircle) 0 =
      (min ((a*v) % q) (q - (a*v) % q) : ℕ) / (q : ℝ) := by
  rw [dist_zero_right, UnitAddCircle.norm_eq]
  rw [div_mul_eq_mul_div, ← Nat.cast_mul, abs_sub_round_div_natCast_eq]

theorem sound {vs : List ℕ} {a q : ℕ} (cert : ResidueCertificate vs a q) : CircleWitness vs := by
  obtain ⟨hq, h⟩ := cert
  refine ⟨(a : ℝ)/q, by positivity, ?_⟩
  intro v hv
  rw [phase_dist]
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  let r := (a*v)%q
  obtain ⟨hl, hu⟩ := h v hv
  have hr : r ≤ q := (Nat.mod_lt _ hq).le
  have hlR : (q : ℝ) ≤ 19 * (r : ℝ) := by exact_mod_cast hl
  have huR : 19 * (r : ℝ) ≤ 18 * (q : ℝ) := by exact_mod_cast hu
  rw [Nat.cast_min, Nat.cast_sub hr, ← min_div_div_right hqR.le, le_min_iff]
  constructor <;> apply (le_div_iff₀ hqR).2 <;> linarith

theorem residue_of_no_divisors {vs : List ℕ} {q : ℕ} (hq : 0 < q) (hmax : q ≤ 19)
    (hn : ∀ v ∈ vs, ¬ q ∣ v) : ResidueCertificate vs 1 q := by
  refine ⟨hq, ?_⟩
  intro v hv
  have hpos : 0 < v%q := Nat.pos_of_ne_zero fun he => hn v hv (Nat.dvd_of_mod_eq_zero he)
  have hlt := Nat.mod_lt v hq
  simp only [one_mul]
  omega

def block (m a b c d : ℕ) : List ℕ := List.range' m 14 ++ [a,b,c,d]

/-- A denominator at most 19 works exactly when it divides no listed speed.
For a block of fourteen consecutive speeds, denominators below 15 always fail. -/
theorem short_grid_iff (m a b c d : ℕ) :
    (∃ q n : ℕ, 0 < q ∧ q ≤ 19 ∧ ResidueCertificate (block m a b c d) n q) ↔
    ∃ q : ℕ, 15 ≤ q ∧ q ≤ 19 ∧ ∀ v ∈ block m a b c d, ¬ q ∣ v := by
  constructor
  · rintro ⟨q, n, hq, hmax, _, cert⟩
    have hd : ∀ v ∈ block m a b c d, ¬ q ∣ v := by
      intro v hv hd
      have h := (cert v hv).1
      rw [Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right hd n), Nat.mul_zero] at h
      omega
    refine ⟨q, ?_, hmax, hd⟩
    by_contra! hlt
    let s := m + q - 1
    have hr := Nat.mod_lt s hq
    exact hd (s - s % q) (List.mem_append_left _ (List.mem_range'_1.mpr
      ⟨by dsimp [s] at *; omega, by dsimp [s] at *; omega⟩)) (Nat.dvd_sub_mod s)
  · rintro ⟨q, hq, hmax, hd⟩
    exact ⟨q, 1, by omega, hmax, residue_of_no_divisors (by omega) hmax hd⟩

theorem fourteen_consecutive_of_short_grid (m a b c d : ℕ)
    (h : ∃ q : ℕ, 15 ≤ q ∧ q ≤ 19 ∧ ∀ v ∈ block m a b c d, ¬ q ∣ v) :
    CircleWitness (block m a b c d) := by
  obtain ⟨q, n, _, _, hcert⟩ := (short_grid_iff m a b c d).2 h
  exact sound hcert

theorem consecutive_1018_residue : ResidueCertificate (block 1018 1 2 3 19) 2 35 := by
  unfold ResidueCertificate
  decide

/-- The same rational time works for an infinite residue class of block starts. -/
theorem consecutive_1018_shift_residue (k : ℕ) :
    ResidueCertificate (block (1018+35*k) 1 2 3 19) 2 35 := by
  have base := consecutive_1018_residue.2
  refine ⟨by decide, ?_⟩
  intro v hv
  simp only [block, List.mem_append] at hv
  rcases hv with hv | hv
  · obtain ⟨j, hj, rfl⟩ := List.mem_range'.1 hv
    have hb : 1018 + j ∈ block 1018 1 2 3 19 := by
      apply List.mem_append_left
      exact List.mem_range'_1.2 ⟨by omega, by omega⟩
    have h := base _ hb
    have hmod : 2 * (1018 + 35*k + 1*j) % 35 = 2 * (1018+j) % 35 := by
      rw [show 2 * (1018 + 35*k + 1*j) = 2 * (1018+j) + 35 * (2*k) by omega,
        Nat.add_mul_mod_self_left]
    rwa [hmod]
  · exact base v (List.mem_append_right _ hv)

theorem consecutive_1018_clear : CircleWitness (block 1018 1 2 3 19) :=
  sound consecutive_1018_residue

private def divisorFor (i : Fin 19) : ℕ :=
  ((1018 + i.val) / (i.val+1)) * (i.val+1)

private theorem divisorFor_mem : ∀ i : Fin 19, divisorFor i ∈ block 1018 1 2 3 19 := by
  decide

theorem consecutive_1018_no_short_grid (q : ℕ) (hq : 0 < q) (hq' : q ≤ 19) (a : ℕ) :
    ¬ ∀ v ∈ block 1018 1 2 3 19, 1/19 ≤
      dist ((((a : ℝ)/q) * (v : ℝ) : ℝ) : UnitAddCircle) 0 := by
  intro h
  let i : Fin 19 := ⟨q-1, by omega⟩
  have hd : q ∣ divisorFor i := by
    have he : i.val + 1 = q := by dsimp [i]; omega
    unfold divisorFor
    rw [he]
    exact dvd_mul_left _ _
  have hc := h _ (divisorFor_mem i)
  rw [phase_dist, Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right hd a)] at hc
  norm_num at hc

theorem consecutive_1018_reciprocal :
    2 * (1 * 2 * 3 * 19 : ℕ) ≤ 25 * (2*3*19 + 1*3*19 + 1*2*19 + 1*2*3) := by
  decide

/-- No uniform finite denominator cutoff can settle the exact large-start leaf. -/
theorem no_uniform_denominator_bound (B : ℕ) :
    ∃ m : ℕ, 1018 ≤ m ∧ ∀ q : ℕ, 0 < q → q ≤ B → ∀ a : ℕ,
      ¬ ∀ v ∈ block m 1 2 3 19, 1/19 ≤
        dist ((((a : ℝ)/q) * (v : ℝ) : ℝ) : UnitAddCircle) 0 := by
  let m := 1018 * B.factorial
  have hB := Nat.factorial_pos B
  refine ⟨m, by dsimp [m]; omega, ?_⟩
  intro q hq hBq a h
  have hm : m ∈ block m 1 2 3 19 :=
    List.mem_append_left _ (List.mem_range'_1.mpr ⟨le_rfl, by omega⟩)
  have hd : q ∣ m := dvd_mul_of_dvd_right (Nat.dvd_factorial hq hBq) _
  have hc := h m hm
  rw [phase_dist, Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_right hd a)] at hc
  norm_num at hc

end LonelyRunner.ConsecutiveGridCertificate
