import Mathlib.Data.Complex.Basic
import Mathlib.Tactic

open scoped BigOperators

namespace QICM

/-- R01.H02: the AB entry of the partial trace over a finite environment.
The left side is the coordinate definition of that entry. -/
theorem partial_trace_off_diagonal {ι : Type*} [Fintype ι]
    (α β : ℂ) (u v : ι → ℂ) :
    (∑ i, (α * u i) * starRingEnd ℂ (β * v i)) =
      (α * starRingEnd ℂ β) * (∑ i, u i * starRingEnd ℂ (v i)) := by
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  simp only [map_mul]
  ring

/-- R01.H01 supporting rank-two determinant identity. If
v=c*u+s*w, with s real and normSq c+s²=1, the matrix for the
difference of rank-one projectors in the u,w basis has diagonal
s²,-s² and off-diagonal -c*s,-conj(c)*s. This identity is its
characteristic polynomial. It does not formalize the spectral
theorem or the trace norm. -/
theorem rank_two_characteristic_polynomial (c : ℂ) (s lam : ℝ)
    (hn : Complex.normSq c + s^2 = 1) :
    (lam - s^2) * (lam + s^2) - Complex.normSq (c * (s : ℂ)) =
      lam^2 - s^2 := by
  rw [Complex.normSq_mul, Complex.normSq_ofReal]
  linear_combination -s^2 * hn

/-- R01.H01 scalar identity once the two eigenvalues have been
identified as ±s, s≥0, so D=(|s|+|-s|)/2. The trace-norm spectral
identification is proved analytically in the accompanying note,
not asserted as a Lean theorem here. -/
theorem rank_two_complementarity (c : ℂ) (s : ℝ)
    (hs : 0 ≤ s) (hn : Complex.normSq c + s^2 = 1) :
    Complex.normSq c + ((|s| + |-s|) / 2)^2 = 1 := by
  rw [abs_neg, abs_of_nonneg hs]
  linarith [show ((s + s) / 2)^2 = s^2 by ring]

/-- Equal probabilities do not determine the complex overlap:
relative phases may cancel two equally weighted contributions. -/
theorem phase_cancellation :
    ((1 / 2 : ℂ) + (-1 / 2)) = 0 := by norm_num

/-- Conditional scalar step for the likelihood-affinity bridge. A and B
denote E[sqrt L] and E[L^(3/2)], M denotes E[L²]. The two Cauchy-Schwarz
inequalities are explicit premises, not proved by this declaration. -/
theorem affinity_second_moment_scalar (A B M : ℝ)
    (h1 : 1 ≤ A * B) (h2 : B^2 ≤ M) :
    1 ≤ A^2 * M := by
  calc
    1 ≤ (A * B)^2 := by nlinarith [sq_nonneg (A * B - 1)]
    _ = A^2 * B^2 := by ring
    _ ≤ A^2 * M := mul_le_mul_of_nonneg_left h2 (sq_nonneg A)

/-- Finite-record affinity bound. Interpret x_i=√L_i and p_i as
reference weights. The normalization is Σ p_i x_i²=1. The result
is exactly A² M≥1 and does not assert a Wilson-model premise. -/
theorem finite_affinity_second_moment {ι : Type*} [Fintype ι]
    (p x : ι → ℝ) (hp : ∀ i, 0 ≤ p i) (hx : ∀ i, 0 ≤ x i)
    (hn : (∑ i, p i * (x i)^2) = 1) :
    1 ≤ (∑ i, p i * x i)^2 * (∑ i, p i * (x i)^4) := by
  have h1 := Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul
    (R := ℝ) (s := Finset.univ)
    (r := fun i => p i * (x i)^2)
    (f := fun i => p i * x i)
    (g := fun i => p i * (x i)^3)
    (fun i _ => mul_nonneg (hp i) (hx i))
    (fun i _ => mul_nonneg (hp i) (pow_nonneg (hx i) _))
    (fun i _ => le_of_eq (by ring))
  have h2 := Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul
    (R := ℝ) (s := Finset.univ)
    (r := fun i => p i * (x i)^3)
    (f := fun i => p i * (x i)^2)
    (g := fun i => p i * (x i)^4)
    (fun i _ => mul_nonneg (hp i) (pow_nonneg (hx i) _))
    (fun i _ => mul_nonneg (hp i) (pow_nonneg (hx i) _))
    (fun i _ => le_of_eq (by ring))
  rw [hn] at h1 h2
  simp only [one_pow] at h1
  simp only [one_mul] at h2
  exact affinity_second_moment_scalar _ _ _ h1 h2

#print axioms finite_affinity_second_moment
#print axioms affinity_second_moment_scalar
#print axioms partial_trace_off_diagonal
#print axioms rank_two_characteristic_polynomial
#print axioms rank_two_complementarity
#print axioms phase_cancellation

end QICM
