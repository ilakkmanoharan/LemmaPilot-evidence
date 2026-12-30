import Mathlib

namespace WilsonPosterior

/-- Actual scalar sector bounds before applying powers: lo ≤ x ≤ hi,
    and the maximal normalized sector mass is at least one. -/
theorem sector_reciprocal_upper (m lo hi x : ℝ)
    (hm : 0 < m) (hlo : 0 < lo) (hlx : lo ≤ x) (hnorm : 1 ≤ m * hi) :
    1 / (m * x) ≤ hi / lo := by
  have hx : 0 < x := lt_of_lt_of_le hlo hlx
  apply (div_le_div_iff₀ (mul_pos hm hx) hlo).2
  calc
    1 * lo = lo := by ring
    _ ≤ x := hlx
    _ = 1 * x := by ring
    _ ≤ (m * hi) * x := mul_le_mul_of_nonneg_right hnorm hx.le
    _ = hi * (m * x) := by ring

/-- The least-mass sector supplies the lower moment witness. -/
theorem sector_reciprocal_lower (m lo hi : ℝ)
    (hm : 0 < m) (hlo : 0 < lo) (hhi : hi ≤ 1) :
    hi / (m * lo) ≤ 1 / (m * lo) := by
  exact div_le_div_of_nonneg_right hhi (mul_pos hm hlo).le

/-- Finite powered moment comparison, with explicit term bounds and a
    witnessing minimal sector. m is the exact number of sectors. -/
theorem finite_moment_comparison {ι : Type*} (s : Finset ι) (m K p : ℝ)
    (z : ι → ℝ) (i0 : ι) (hm : 0 < m) (hcard : (s.card : ℝ) = m)
    (hK : 0 ≤ K) (hp : 0 ≤ p) (hi0 : i0 ∈ s)
    (hz : ∀ i ∈ s, 0 ≤ z i) (hu : ∀ i ∈ s, z i ≤ K)
    (hl : K / m ≤ z i0) :
    (K / m) ^ p / m ≤ (∑ i ∈ s, (z i) ^ p) / m ∧
      (∑ i ∈ s, (z i) ^ p) / m ≤ K ^ p := by
  constructor
  · apply div_le_div_of_nonneg_right _ hm.le
    calc
      (K / m) ^ p ≤ (z i0) ^ p :=
        Real.rpow_le_rpow (div_nonneg hK hm.le) hl hp
      _ ≤ ∑ i ∈ s, (z i) ^ p :=
        Finset.single_le_sum (fun i hi => Real.rpow_nonneg (hz i hi) p) hi0
  · apply (div_le_iff₀ hm).2
    calc
      (∑ i ∈ s, (z i) ^ p) ≤ ∑ _i ∈ s, K ^ p :=
        Finset.sum_le_sum (fun i hi => Real.rpow_le_rpow (hz i hi) (hu i hi) hp)
      _ = K ^ p * m := by rw [Finset.sum_const, nsmul_eq_mul, hcard, mul_comm]

/-- Pointwise common-overlap lower bound from the maximal sector. -/
theorem overlap_lower (m lo hi : ℝ) (hlo : 0 ≤ lo) (hhi : 0 < hi)
    (h : 1 ≤ m * hi) : lo / hi ≤ m * lo := by
  apply (div_le_iff₀ hhi).2
  calc
    lo = 1 * lo := by ring
    _ ≤ (m * hi) * lo := mul_le_mul_of_nonneg_right h hlo
    _ = m * lo * hi := by ring

/-- Scalar two-sector contrast bound used for projected covariance. -/
theorem contrast_square (x y c : ℝ) :
    (x - y)^2 ≤ 2 * ((x - c)^2 + (y - c)^2) := by
  nlinarith [sq_nonneg (x + y - 2*c)]

/-- Tail-integration arithmetic once the tail integral is controlled;
    not a formalization of the measurable layer-cake theorem. -/
theorem tail_budget_scalar (p C δ A : ℝ) (hδ : 0 < δ)
    (h : δ * (A - 1) ≤ p * C) : A ≤ 1 + p * C / δ := by
  have h' : A - 1 ≤ p * C / δ := by
    apply (le_div_iff₀ hδ).2
    simpa [mul_comm] using h
  linarith

#print axioms sector_reciprocal_upper
#print axioms sector_reciprocal_lower
#print axioms finite_moment_comparison
#print axioms overlap_lower
#print axioms contrast_square
#print axioms tail_budget_scalar
end WilsonPosterior
