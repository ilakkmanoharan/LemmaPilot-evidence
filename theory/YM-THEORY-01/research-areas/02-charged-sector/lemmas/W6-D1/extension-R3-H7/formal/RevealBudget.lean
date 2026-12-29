import Mathlib

open scoped BigOperators

namespace WilsonReveal

/-- Finite nonnegative weights preserve an existing pointwise cost bound.
This is order bookkeeping, not the KL mixture theorem. -/
theorem weighted_cost_le {ι : Type*} (s : Finset ι) (w k c : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hk : ∀ i ∈ s, k i ≤ c i) :
    ∑ i ∈ s, w i * k i ≤ ∑ i ∈ s, w i * c i := by
  exact Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left (hk i hi) (hw i hi))

/-- A scalar implication from assumed endpoint data processing, an exact
chain decomposition, and per-coordinate bounds. No Gibbs claim is encoded. -/
theorem endpoint_cost_le {ι : Type*} (s : Finset ι) (k c : ι → ℝ)
    (dEndpoint dFull : ℝ) (hend : dEndpoint ≤ dFull)
    (hchain : dFull = ∑ i ∈ s, k i) (hcost : ∀ i ∈ s, k i ≤ c i) :
    dEndpoint ≤ ∑ i ∈ s, c i := by
  rw [hchain] at hend
  exact hend.trans (Finset.sum_le_sum hcost)

#print axioms weighted_cost_le
#print axioms endpoint_cost_le

end WilsonReveal
