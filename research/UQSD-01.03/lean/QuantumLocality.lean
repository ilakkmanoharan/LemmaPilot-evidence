import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Complex.BigOperators
import Mathlib.LinearAlgebra.Matrix.ConjTranspose

open Matrix
open scoped Kronecker BigOperators

namespace UQSD
variable {a b v : Type*} [Fintype a] [Fintype b] [Fintype v]
variable [DecidableEq a] [DecidableEq b] [DecidableEq v]

def Left (A : Matrix a a ℂ) : Matrix (a × b) (a × b) ℂ :=
  A ⊗ₖ (1 : Matrix b b ℂ)
def Right (B : Matrix b b ℂ) : Matrix (a × b) (a × b) ℂ :=
  (1 : Matrix a a ℂ) ⊗ₖ B

theorem left_right_product (A : Matrix a a ℂ) (B : Matrix b b ℂ) :
    Left A * Right B = A ⊗ₖ B := by
  unfold Left Right
  rw [← Matrix.mul_kronecker_mul, mul_one, one_mul]

theorem right_left_product (A : Matrix a a ℂ) (B : Matrix b b ℂ) :
    Right B * Left A = A ⊗ₖ B := by
  unfold Left Right
  rw [← Matrix.mul_kronecker_mul, one_mul, mul_one]

theorem disjoint_commutator (A : Matrix a a ℂ) (B : Matrix b b ℂ) :
    Left A * Right B - Right B * Left A = 0 := by
  rw [left_right_product, right_left_product, sub_self]

theorem tensor_unitary (A : Matrix a a ℂ) (B : Matrix b b ℂ)
    (hA : Aᴴ * A = 1) (hB : Bᴴ * B = 1) :
    (A ⊗ₖ B)ᴴ * (A ⊗ₖ B) = 1 := by
  rw [Matrix.conjTranspose_kronecker, ← Matrix.mul_kronecker_mul,
      hA, hB, Matrix.one_kronecker_one]

theorem left_unitary (U : Matrix a a ℂ) (hU : Uᴴ * U = 1) :
    (Left (b:=b) U)ᴴ * Left (b:=b) U = 1 := by
  exact tensor_unitary U 1 hU (by simp)

theorem right_observable_fixed (U : Matrix a a ℂ) (B : Matrix b b ℂ)
    (hU : Uᴴ * U = 1) :
    (Left U)ᴴ * Right B * Left U = Right B := by
  rw [Matrix.mul_assoc, right_left_product, ← left_right_product, ← Matrix.mul_assoc,
    left_unitary U hU, one_mul]

theorem unitary_product (U W : Matrix v v ℂ)
    (hU : Uᴴ * U = 1) (hW : Wᴴ * W = 1) :
    (U * W)ᴴ * (U * W) = 1 := by
  rw [Matrix.conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Uᴴ U W,
      hU, one_mul, hW]

theorem unitary_pow (U : Matrix v v ℂ) (hU : Uᴴ * U = 1) (t : ℕ) :
    (U ^ t)ᴴ * U ^ t = 1 := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [pow_succ]
    exact unitary_product _ _ ih hU

theorem gram_preserved (U : Matrix v v ℂ) (ψ : Matrix v Unit ℂ)
    (hU : Uᴴ * U = 1) :
    (U * ψ)ᴴ * (U * ψ) = ψᴴ * ψ := by
  rw [Matrix.conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Uᴴ U ψ,
      hU, Matrix.one_mul]

-- Probability in a finite orthonormal basis, not merely a formal Gram symbol.
def probability (ψ : Matrix v Unit ℂ) : ℝ :=
  ∑ i : v, Complex.normSq (ψ i ())

omit [DecidableEq v] in
theorem gram_real_probability (ψ : Matrix v Unit ℂ) :
    ((ψᴴ * ψ) () ()).re = probability ψ := by
  simp only [Matrix.mul_apply, Matrix.conjTranspose_apply, Complex.re_sum, probability]
  apply Finset.sum_congr rfl
  intro i hi
  change (starRingEnd ℂ (ψ i ()) * ψ i ()).re = _
  rw [← Complex.normSq_eq_conj_mul_self, Complex.ofReal_re]

theorem probability_preserved (U : Matrix v v ℂ) (ψ : Matrix v Unit ℂ)
    (hU : Uᴴ * U = 1) : probability (U * ψ) = probability ψ := by
  rw [← gram_real_probability, ← gram_real_probability, gram_preserved U ψ hU]

-- R is an externally specified allowed one-step transition relation.
-- Walk R t i j describes an exact t-step walk from j to i.
def Walk (R : v → v → Prop) : ℕ → v → v → Prop
  | 0, i, j => i = j
  | t+1, i, j => ∃ k, R i k ∧ Walk R t k j

def Respects (R : v → v → Prop) (U : Matrix v v ℂ) : Prop :=
  ∀ i j, ¬ R i j → U i j = 0

omit [DecidableEq v] in
theorem compose_support (R S : v → v → Prop) (U W : Matrix v v ℂ)
    (hU : Respects R U) (hW : Respects S W) :
    Respects (fun i j => ∃ k, R i k ∧ S k j) (U * W) := by
  intro i j h
  rw [Matrix.mul_apply]
  apply Finset.sum_eq_zero
  intro k hk
  by_cases r : R i k
  · have s : ¬ S k j := fun s => h ⟨k, r, s⟩
    rw [hW k j s, mul_zero]
  · rw [hU i k r, zero_mul]

theorem power_support (R : v → v → Prop) (U : Matrix v v ℂ)
    (hU : Respects R U) (t : ℕ) : Respects (Walk R t) (U ^ t) := by
  induction t with
  | zero =>
    intro i j h
    simp only [pow_zero, Walk] at *
    exact Matrix.one_apply_ne h
  | succ t ih =>
    rw [pow_succ']
    exact compose_support R (Walk R t) U _ hU ih

theorem nonzero_amplitude_walk (R : v → v → Prop) (U : Matrix v v ℂ)
    (hU : Respects R U) (t : ℕ) (i j : v)
    (h : (U ^ t) i j ≠ 0) : Walk R t i j := by
  classical
  by_contra hn
  exact h (power_support R U hU t i j hn)

-- Time-dependent gates, listed latest first.
def evolve : List (Matrix v v ℂ) → Matrix v v ℂ
  | [] => 1
  | U :: gates => U * evolve gates

theorem circuit_unitary (gates : List (Matrix v v ℂ))
    (h : ∀ U ∈ gates, Uᴴ * U = 1) : (evolve gates)ᴴ * evolve gates = 1 := by
  induction gates with
  | nil => simp [evolve]
  | cons U gates ih =>
    exact unitary_product U (evolve gates) (h U (by simp))
      (ih (fun W hw => h W (by simp [hw])))

theorem circuit_support (R : v → v → Prop) (gates : List (Matrix v v ℂ))
    (h : ∀ U ∈ gates, Respects R U) :
    Respects (Walk R gates.length) (evolve gates) := by
  induction gates with
  | nil =>
    intro i j hn
    simp [evolve, Walk] at *
    exact Matrix.one_apply_ne hn
  | cons U gates ih =>
    exact compose_support R (Walk R gates.length) U (evolve gates)
      (h U (by simp)) (ih (fun W hw => h W (by simp [hw])))

theorem circuit_probability (gates : List (Matrix v v ℂ))
    (h : ∀ U ∈ gates, Uᴴ * U = 1) (ψ : Matrix v Unit ℂ) :
    probability (evolve gates * ψ) = probability ψ :=
  probability_preserved _ ψ (circuit_unitary gates h)

omit [Fintype v] [DecidableEq v] in
-- A walk can be concatenated with another walk.
theorem walk_concat (R : v → v → Prop) (m n : ℕ) (i k j : v)
    (h₁ : Walk R m i k) (h₂ : Walk R n k j) : Walk R (m + n) i j := by
  induction m generalizing i with
  | zero =>
    change i = k at h₁
    subst i
    simpa using h₂
  | succ m ih =>
    obtain ⟨p, hip, hp⟩ := h₁
    rw [Nat.succ_add]
    exact ⟨p, hip, ih p hp⟩

omit [Fintype v] [DecidableEq v] in
theorem walk_single (R : v → v → Prop) (i j : v) (h : R i j) :
    Walk R 1 i j := ⟨j, h, rfl⟩

omit [Fintype v] [DecidableEq v] in
theorem walk_reverse (R : v → v → Prop) (hs : ∀ ⦃i j⦄, R i j → R j i)
    (t : ℕ) (i j : v) (h : Walk R t i j) : Walk R t j i := by
  induction t generalizing i j with
  | zero => exact h.symm
  | succ t ih =>
    obtain ⟨k, hik, hkj⟩ := h
    exact walk_concat R t 1 j k i (ih k j hkj) (walk_single R k i (hs hik))

-- Connected finite graphs have a minimum walk length. No coordinates enter.
noncomputable def distance (R : v → v → Prop)
    (hc : ∀ i j, ∃ t, Walk R t i j) (i j : v) : ℕ := by
  classical
  exact Nat.find (hc i j)

omit [Fintype v] [DecidableEq v] in
theorem distance_attained (R : v → v → Prop)
    (hc : ∀ i j, ∃ t, Walk R t i j) (i j : v) :
    Walk R (distance R hc i j) i j := by
  classical
  exact Nat.find_spec (hc i j)

omit [Fintype v] [DecidableEq v] in
theorem distance_le_walk (R : v → v → Prop)
    (hc : ∀ i j, ∃ t, Walk R t i j) (i j : v) (t : ℕ)
    (h : Walk R t i j) : distance R hc i j ≤ t := by
  classical
  exact Nat.find_min' (hc i j) h

omit [Fintype v] [DecidableEq v] in
theorem distance_zero_iff (R : v → v → Prop)
    (hc : ∀ i j, ∃ t, Walk R t i j) (i j : v) :
    distance R hc i j = 0 ↔ i = j := by
  constructor
  · intro h
    have w := distance_attained R hc i j
    rw [h] at w
    exact w
  · intro h
    subst j
    exact Nat.eq_zero_of_le_zero (distance_le_walk R hc i i 0 rfl)

omit [Fintype v] [DecidableEq v] in
theorem distance_symmetric (R : v → v → Prop) (hs : ∀ ⦃i j⦄, R i j → R j i)
    (hc : ∀ i j, ∃ t, Walk R t i j) (i j : v) :
    distance R hc i j = distance R hc j i := by
  apply Nat.le_antisymm
  · exact distance_le_walk R hc i j _ (walk_reverse R hs _ j i
      (distance_attained R hc j i))
  · exact distance_le_walk R hc j i _ (walk_reverse R hs _ i j
      (distance_attained R hc i j))

omit [Fintype v] [DecidableEq v] in
theorem distance_triangle (R : v → v → Prop)
    (hc : ∀ i j, ∃ t, Walk R t i j) (i k j : v) :
    distance R hc i j ≤ distance R hc i k + distance R hc k j :=
  distance_le_walk R hc i j _ (walk_concat R _ _ i k j
    (distance_attained R hc i k) (distance_attained R hc k j))

theorem outside_distance_zero (R : v → v → Prop)
    (hc : ∀ i j, ∃ t, Walk R t i j) (gates : List (Matrix v v ℂ))
    (h : ∀ U ∈ gates, Respects R U) (i j : v)
    (hd : gates.length < distance R hc i j) : evolve gates i j = 0 := by
  apply circuit_support R gates h i j
  intro w
  exact (Nat.not_le_of_gt hd) (distance_le_walk R hc i j _ w)

-- Explicit reversible controls supply the converse to the causal lower bound.
def permGate (σ : Equiv.Perm v) : Matrix v v ℂ :=
  Matrix.of (fun i j => if i = σ j then 1 else 0)

theorem permGate_unitary (σ : Equiv.Perm v) :
    (permGate σ)ᴴ * permGate σ = 1 := by
  ext i j
  simp [Matrix.mul_apply, Matrix.conjTranspose_apply, permGate,
    Matrix.one_apply, apply_ite, σ.injective.eq_iff]
  by_cases h : i = j <;> simp_all [eq_comm]

theorem permGate_mul_apply (σ : Equiv.Perm v) (M : Matrix v v ℂ) (i j : v) :
    (permGate σ * M) i j = M (σ.symm i) j := by
  simp [Matrix.mul_apply, permGate, ← σ.symm_apply_eq, ite_mul]

omit [Fintype v] in
theorem swap_respects (R : v → v → Prop) (hr : ∀ i, R i i)
    (hs : ∀ ⦃i j⦄, R i j → R j i) (i k : v) (h : R i k) :
    Respects R (permGate (Equiv.swap i k)) := by
  intro x y hn
  simp only [permGate, Matrix.of_apply]
  split
  · rename_i e
    exfalso
    apply hn
    rw [e]
    by_cases hy : y = i
    · subst y
      simpa using hs h
    · by_cases hy' : y = k
      · subst y
        simpa using h
      · rw [Equiv.swap_apply_of_ne_of_ne hy hy']
        exact hr y
  · rfl

theorem walk_realized (R : v → v → Prop) (hr : ∀ i, R i i)
    (hs : ∀ ⦃i j⦄, R i j → R j i) (t : ℕ) (i j : v)
    (w : Walk R t i j) :
    ∃ gates : List (Matrix v v ℂ), gates.length = t ∧
      (∀ U ∈ gates, Respects R U ∧ Uᴴ * U = 1) ∧ evolve gates i j = 1 := by
  induction t generalizing i j with
  | zero =>
    change i = j at w
    subst j
    exact ⟨[], rfl, by simp, by simp [evolve]⟩
  | succ t ih =>
    obtain ⟨k, hik, wkj⟩ := w
    obtain ⟨gates, len, good, amp⟩ := ih k j wkj
    let σ := Equiv.swap i k
    refine ⟨permGate σ :: gates, by simp [len], ?_, ?_⟩
    · intro U hu
      rcases List.mem_cons.mp hu with he | he
      · subst U
        exact ⟨swap_respects R hr hs i k hik, permGate_unitary σ⟩
      · exact good U he
    · change (permGate σ * evolve gates) i j = 1
      rw [permGate_mul_apply]
      simpa [σ] using amp

theorem minimum_arrival (R : v → v → Prop) (hr : ∀ i, R i i)
    (hs : ∀ ⦃i j⦄, R i j → R j i)
    (hc : ∀ i j, ∃ t, Walk R t i j) (i j : v) :
    ∃ gates : List (Matrix v v ℂ), gates.length = distance R hc i j ∧
      (∀ U ∈ gates, Respects R U ∧ Uᴴ * U = 1) ∧ evolve gates i j = 1 :=
  walk_realized R hr hs _ i j (distance_attained R hc i j)

theorem arrival_iff_walk (R : v → v → Prop) (hr : ∀ i, R i i)
    (hs : ∀ ⦃i j⦄, R i j → R j i) (t : ℕ) (i j : v) :
    (∃ gates : List (Matrix v v ℂ), gates.length = t ∧
      (∀ U ∈ gates, Respects R U ∧ Uᴴ * U = 1) ∧ evolve gates i j ≠ 0) ↔
      Walk R t i j := by
  constructor
  · rintro ⟨gates, len, good, amp⟩
    rw [← len]
    classical
    by_contra hn
    exact amp (circuit_support R gates (fun U hu => (good U hu).1) i j hn)
  · intro w
    obtain ⟨gates, len, good, amp⟩ := walk_realized R hr hs t i j w
    exact ⟨gates, len, good, by rw [amp]; exact one_ne_zero⟩

theorem remote_expectation_fixed (U : Matrix a a ℂ) (B : Matrix b b ℂ)
    (hU : Uᴴ * U = 1) (ψ : Matrix (a × b) Unit ℂ) :
    (Left U * ψ)ᴴ * Right B * (Left U * ψ) = ψᴴ * Right B * ψ := by
  calc
    _ = ψᴴ * ((Left U)ᴴ * Right B * Left U) * ψ := by
      rw [Matrix.conjTranspose_mul]
      simp only [Matrix.mul_assoc]
    _ = _ := by rw [right_observable_fixed U B hU]

def Arrival (R : v → v → Prop) (i j : v) (t : ℕ) : Prop :=
  ∃ gates : List (Matrix v v ℂ), gates.length = t ∧
    (∀ U ∈ gates, Respects R U ∧ Uᴴ * U = 1) ∧ evolve gates i j ≠ 0

theorem arrival_exists (R : v → v → Prop) (hr : ∀ i, R i i)
    (hs : ∀ ⦃i j⦄, R i j → R j i)
    (hc : ∀ i j, ∃ t, Walk R t i j) (i j : v) : ∃ t, Arrival R i j t := by
  obtain ⟨t, w⟩ := hc i j
  exact ⟨t, (arrival_iff_walk R hr hs t i j).2 w⟩

noncomputable def operationalDistance (R : v → v → Prop)
    (hr : ∀ i, R i i) (hs : ∀ ⦃i j⦄, R i j → R j i)
    (hc : ∀ i j, ∃ t, Walk R t i j) (i j : v) : ℕ := by
  classical
  exact Nat.find (arrival_exists R hr hs hc i j)

theorem operational_distance_eq (R : v → v → Prop)
    (hr : ∀ i, R i i) (hs : ∀ ⦃i j⦄, R i j → R j i)
    (hc : ∀ i j, ∃ t, Walk R t i j) (i j : v) :
    operationalDistance R hr hs hc i j = distance R hc i j := by
  classical
  apply Nat.le_antisymm
  · exact Nat.find_min' (arrival_exists R hr hs hc i j)
      ((arrival_iff_walk R hr hs _ i j).2 (distance_attained R hc i j))
  · exact distance_le_walk R hc i j _
      ((arrival_iff_walk R hr hs _ i j).1 (Nat.find_spec (arrival_exists R hr hs hc i j)))

end UQSD

#print axioms UQSD.left_right_product
#print axioms UQSD.right_left_product
#print axioms UQSD.disjoint_commutator
#print axioms UQSD.tensor_unitary
#print axioms UQSD.left_unitary
#print axioms UQSD.right_observable_fixed
#print axioms UQSD.unitary_product
#print axioms UQSD.unitary_pow
#print axioms UQSD.gram_preserved
#print axioms UQSD.gram_real_probability
#print axioms UQSD.probability_preserved
#print axioms UQSD.compose_support
#print axioms UQSD.power_support
#print axioms UQSD.nonzero_amplitude_walk
#print axioms UQSD.circuit_unitary
#print axioms UQSD.circuit_support
#print axioms UQSD.circuit_probability

#print axioms UQSD.walk_concat
#print axioms UQSD.walk_single
#print axioms UQSD.walk_reverse
#print axioms UQSD.distance_attained
#print axioms UQSD.distance_le_walk
#print axioms UQSD.distance_zero_iff
#print axioms UQSD.distance_symmetric
#print axioms UQSD.distance_triangle
#print axioms UQSD.outside_distance_zero

#print axioms UQSD.permGate_unitary
#print axioms UQSD.permGate_mul_apply
#print axioms UQSD.swap_respects
#print axioms UQSD.walk_realized
#print axioms UQSD.minimum_arrival

#print axioms UQSD.arrival_iff_walk
#print axioms UQSD.remote_expectation_fixed

#print axioms UQSD.arrival_exists
#print axioms UQSD.operational_distance_eq
