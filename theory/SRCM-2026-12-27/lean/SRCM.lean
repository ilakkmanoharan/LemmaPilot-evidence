import Std

/-! SRCM-01–10: exact discrete witnesses and conditional reductions.
    No physical collapse postulate is asserted as a theorem. -/
namespace SRCM

-- 01: finite weighted samples; mass of an event inside a record fibre.
def mass {α : Type} (w : α → Nat) (p : α → Bool) : List α → Nat
  | [] => 0
  | x :: xs => (if p x then w x else 0) + mass w p xs

theorem mass_eq_of_agree {α : Type} (w : α → Nat) (p q : α → Bool)
    (xs : List α) (h : ∀ x ∈ xs, p x = q x) :
    mass w p xs = mass w q xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, p y = q y := by
      intro y hy
      exact h y (by simp [hy])
    simp [mass, hx, ih ht]

theorem perfect_record_mass {α : Type} (w : α → Nat) (r e : α → Bool)
    (xs : List α) (h : ∀ x ∈ xs, r x = true → e x = true) :
    mass w (fun x => r x && e x) xs = mass w r xs := by
  apply mass_eq_of_agree
  intro x hx
  cases hr : r x with
  | false => simp [hr]
  | true => simp [hr, h x hx hr]

theorem excluded_record_mass {α : Type} (w : α → Nat) (r e : α → Bool)
    (xs : List α) (h : ∀ x ∈ xs, r x = true → e x = false) :
    mass w (fun x => r x && e x) xs = mass w (fun _ => false) xs := by
  apply mass_eq_of_agree
  intro x hx
  cases hr : r x with
  | false => simp [hr]
  | true => simp [hr, h x hx hr]

theorem zero_mass {α : Type} (w : α → Nat) (xs : List α) :
    mass w (fun _ => false) xs = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [mass, ih]

-- 02: a possible alternative and a realized alternative are different predicates.
def Single {α : Type} (realized : α → Prop) : Prop :=
  ∃ x, realized x ∧ ∀ y, realized y → y = x

def fairWeight (_ : Bool) : Nat := 1

theorem support_not_ontology :
    (∀ b : Bool, fairWeight b > 0) ∧ Single (fun b : Bool => b = true) := by
  constructor
  · intro b; simp [fairWeight]
  · exact ⟨true, rfl, fun _ hy => hy⟩

-- 03/10: only a global uniqueness premise can rule out multiple realized outcomes.
theorem single_excludes_distinct {α : Type} {r : α → Prop}
    (h : Single r) {x y : α} (hx : r x) (hy : r y) : x = y := by
  obtain ⟨z, _, hz⟩ := h
  exact (hz x hx).trans (hz y hy).symm

theorem single_of_existence_pairwise {α : Type} (r : α → Prop)
    (existsR : ∃ x, r x)
    (agree : ∀ x y, r x → r y → x = y) : Single r := by
  obtain ⟨x, hx⟩ := existsR
  exact ⟨x, hx, fun y hy => agree y x hy hx⟩

-- 04: a decoder is an operational definition of perfect records.
theorem same_record_same_outcome {α β γ : Type}
    (outcome : α → β) (record : α → γ) (decode : γ → β)
    (h : ∀ s, decode (record s) = outcome s) {s t : α}
    (hr : record s = record t) : outcome s = outcome t := by
  rw [← h s, ← h t, hr]

-- 05: copying an outcome into a record does not make the operation irreversible.
def encode (x r : Bool) : Bool × Bool := (x, xor x r)
theorem encode_twice (x r : Bool) :
    encode (encode x r).1 (encode x r).2 = (x, r) := by
  cases x <;> cases r <;> decide
theorem exact_record (x : Bool) : encode x false = (x, x) := by
  cases x <;> decide

-- 06: integer squared-amplitude numerator for binary real amplitudes.
def pow2 (a : Int) := a * a
theorem interference_identity (a b : Int) :
    pow2 (a+b) + pow2 (a-b) = 2 * (pow2 a + pow2 b) := by
  simp [pow2, Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
  omega
-- 07: causally incomparable operations commute if on disjoint coordinates.
def leftOp {α β : Type} (f : α → α) (s : α × β) := (f s.1, s.2)
def rightOp {α β : Type} (g : β → β) (s : α × β) := (s.1, g s.2)
theorem independent_commute {α β : Type} (f : α → α) (g : β → β) (s : α × β) :
    leftOp f (rightOp g s) = rightOp g (leftOp f s) := rfl

-- 08: integer scaled witness: coherent and dephased states differ in X statistic.
-- The entries are numerators of a matrix with denominator 2.
structure Matrix2 where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq
def coherent : Matrix2 := ⟨1,1,1,1⟩
def dephased : Matrix2 := ⟨1,0,0,1⟩
def zRead (m : Matrix2) := (m.a, m.d)
def xNumerator (m : Matrix2) := m.a + m.b + m.c + m.d
theorem same_z : zRead coherent = zRead dephased := by decide
theorem different_x : xNumerator coherent ≠ xNumerator dephased := by decide
theorem coherent_x : xNumerator coherent = 4 := by decide
theorem dephased_x : xNumerator dephased = 2 := by decide

-- 09: logical state-machine commit; this is not a physical law.
inductive State (α : Type) where
  | pending
  | committed (x : α)
def commit {α : Type} (x : α) : State α → State α
  | .pending => .committed x
  | .committed y => .committed y
theorem commit_idempotent {α : Type} (x : α) (s : State α) :
    commit x (commit x s) = commit x s := by cases s <;> rfl
theorem commit_stable {α : Type} (x y : α) :
    commit x (.committed y) = .committed y := rfl

-- Countermodel: branch-local records may all be definite despite distinct outcomes.
def branchOutcome (b : Bool) := b
def branchRecord (b : Bool) := b
theorem local_definite_not_global :
    (∀ b : Bool, branchRecord b = branchOutcome b) ∧
    ¬ Single (fun _ : Bool => True) := by
  constructor
  · intro b; rfl
  · intro h
    have hbad : (true : Bool) = false :=
      single_excludes_distinct h True.intro True.intro
    cases hbad

#print axioms mass_eq_of_agree
#print axioms perfect_record_mass
#print axioms excluded_record_mass
#print axioms zero_mass
#print axioms support_not_ontology
#print axioms single_excludes_distinct
#print axioms single_of_existence_pairwise
#print axioms same_record_same_outcome
#print axioms encode_twice
#print axioms exact_record
#print axioms interference_identity
#print axioms independent_commute
#print axioms same_z
#print axioms different_x
#print axioms coherent_x
#print axioms dephased_x
#print axioms commit_idempotent
#print axioms commit_stable
#print axioms local_definite_not_global
end SRCM
