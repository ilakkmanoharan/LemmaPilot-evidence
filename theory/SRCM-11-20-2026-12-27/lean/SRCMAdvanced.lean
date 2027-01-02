import Std

/-! SRCM-11–20. Exact finite record and integer-numerator lemmas.
    No dynamical or ontological postulates are added as axioms. -/
namespace SRCMAdvanced

-- 11: First-passage threshold in an increasing, discrete exposure history.
def exposure (scores : Nat → Nat) (threshold n : Nat) : Prop :=
  threshold ≤ scores n

theorem threshold_persists (scores : Nat → Nat) (threshold i j : Nat)
    (mono : ∀ a b, a ≤ b → scores a ≤ scores b) (hij : i ≤ j)
    (hit : exposure scores threshold i) : exposure scores threshold j :=
  Nat.le_trans hit (mono i j hij)

theorem threshold_first_unique (scores : Nat → Nat) (threshold i j : Nat)
    (hi : exposure scores threshold i) (hj : exposure scores threshold j)
    (earlyI : ∀ k, k < i → ¬ exposure scores threshold k)
    (earlyJ : ∀ k, k < j → ¬ exposure scores threshold k) : i = j := by
  rcases Nat.lt_trichotomy i j with h | h | h
  · exact False.elim (earlyJ i h hi)
  · exact h
  · exact False.elim (earlyI j h hj)

-- 12: a diagonal Hamiltonian preserves a computational-basis density matrix.
-- The tuple represents numerator entries in a real 2x2 density matrix.
structure Mat2 where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def mm (m n : Mat2) : Mat2 :=
  ⟨m.a*n.a+m.b*n.c, m.a*n.b+m.b*n.d,
   m.c*n.a+m.d*n.c, m.c*n.b+m.d*n.d⟩
def basis0 : Mat2 := ⟨1,0,0,0⟩
def diag (x y : Int) : Mat2 := ⟨x,0,0,y⟩
def twiceXplus (m : Mat2) : Int := m.a + m.b + m.c + m.d
def trace (m : Mat2) : Int := m.a + m.d

theorem stationary_commutator_zero (e0 e1 : Int) :
    mm (diag e0 e1) basis0 = mm basis0 (diag e0 e1) := by
  simp [mm, diag, basis0]

theorem stationary_X_uncertain :
    twiceXplus basis0 = 1 ∧ trace basis0 = 1 := by decide

-- 11: numerator representation of p rho + q Z rho Z; denominator p+q.
-- For nonnegative p,q and positive denominator this represents a CPTP channel.
def phaseMix (p q : Int) (m : Mat2) : Mat2 :=
  ⟨(p+q)*m.a,(p-q)*m.b,(p-q)*m.c,(p+q)*m.d⟩

theorem phaseMix_trace (p q : Int) (m : Mat2) :
    trace (phaseMix p q m) = (p+q)*trace m := by
  simp [trace,phaseMix,Int.mul_add]

theorem phaseMix_population (p q : Int) (m : Mat2) :
    (phaseMix p q m).a = (p+q)*m.a ∧
    (phaseMix p q m).d = (p+q)*m.d := ⟨rfl,rfl⟩

theorem phaseMix_two_step (p q r s : Int) (m : Mat2) :
    (phaseMix r s (phaseMix p q m)).b = (r-s)*(p-q)*m.b := by
  simp [phaseMix,Int.mul_assoc]

-- 13: real amplitudes on |00>,|01>,|10>,|11>; CNOT as a permutation.
structure Amp4 where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def entangle (v : Amp4) : Amp4 := ⟨v.a,v.b,v.d,v.c⟩
def normNumerator (v : Amp4) : Int := v.a*v.a+v.b*v.b+v.c*v.c+v.d*v.d
def xPlusNumerator (v : Amp4) : Int :=
  (v.a+v.c)*(v.a+v.c)+(v.b+v.d)*(v.b+v.d)

theorem cnot_involution (v : Amp4) : entangle (entangle v) = v := by cases v; rfl

theorem cnot_preserves_norm (v : Amp4) :
    normNumerator (entangle v) = normNumerator v := by
  simp [normNumerator, entangle]; omega

-- Input amplitudes (1,0,1,0)/sqrt(2). After CNOT and inverse, P(X+)=4/4.
theorem coherent_recovery :
    xPlusNumerator (entangle (entangle ⟨1,0,1,0⟩)) = 4 ∧
    2 * normNumerator ⟨1,0,1,0⟩ = 4 := by decide
-- A classical mixture of the two collapsed branches gives twice 1/4 = 1/2.
theorem collapsed_recovery :
    xPlusNumerator (entangle ⟨1,0,0,0⟩) +
    xPlusNumerator (entangle ⟨0,0,0,1⟩) = 2 := by decide

-- 14: finite unnormalized binary confusion matrix.
structure Confusion where
  n00 : Nat
  n01 : Nat
  n10 : Nat
  n11 : Nat
  deriving DecidableEq, Repr
def total (m : Confusion) := m.n00+m.n01+m.n10+m.n11
def correct (m : Confusion) := m.n00+m.n11
def errors (m : Confusion) := m.n01+m.n10

theorem correct_error_partition (m : Confusion) : correct m + errors m = total m := by
  simp [correct, errors, total]; omega

theorem perfect_error_cells (m : Confusion) (h : errors m = 0) :
    m.n01 = 0 ∧ m.n10 = 0 := by
  simp [errors] at h; omega

theorem perfect_correct (m : Confusion) (h : errors m = 0) :
    correct m = total m := by
  have hp := correct_error_partition m; omega

-- 15: marginal conservation under a local stochastic kernel encoded by mass splits.
-- Each original joint mass m_ij is distributed over two new local outcomes.
theorem local_marginal_conserved (m0 m1 a0 a1 b0 b1 : Nat)
    (h0 : a0+a1=m0) (h1 : b0+b1=m1) :
    (a0+b0)+(a1+b1)=m0+m1 := by omega

-- A scheduler may reorder pairwise commuting transformations in a legal adjacent swap.
theorem commute_in_context {S : Type} (u v before after : S → S)
    (commutes : ∀ s, u (v s) = v (u s)) (s : S) :
    after (u (v (before s))) = after (v (u (before s))) := by rw [commutes]

-- Counterexample: two individually valid maps on a shared bit need not commute.
theorem overlapping_operations_not_commuting :
    (fun (_ : Bool) => false) (!true) ≠ !( (fun (_ : Bool) => false) true) := by decide

-- 16: majority decoding; adversarial corruption budget.
def majorityTrue (ones n : Nat) : Prop := n < 2*ones
theorem majority_correct_true (n ones budget : Nat) (hc : ones ≤ n)
    (h : n - ones ≤ budget) (hb : 2*budget < n) : majorityTrue ones n := by
  simp [majorityTrue]; omega
theorem majority_correct_false (n ones budget : Nat) (h : ones ≤ budget)
    (hb : 2*budget < n) : ¬ majorityTrue ones n := by
  simp [majorityTrue]; omega

-- Perfectly correlated errors: copying a bad bit any number of times does not repair it.
theorem correlated_error_persists (n : Nat) : ¬ majorityTrue 0 n := by
  simp [majorityTrue]

-- 17: if a *joint* record map separates histories, matching records identify one history.
def Matches {H R : Type} (record : Nat → H → R) (target : Nat → R) (h : H) :=
  ∀ n, record n h = target n

theorem separating_records_unique {H R : Type} (record : Nat → H → R)
    (target : Nat → R)
    (sep : ∀ a b, (∀ n, record n a = record n b) → a = b)
    (a b : H) (ha : Matches record target a) (hb : Matches record target b) : a = b := by
  apply sep
  intro n
  exact (ha n).trans (hb n).symm

theorem hidden_extension_nonunique :
    ∃ a b : Bool × Bool, a ≠ b ∧
      Matches (fun (_ : Nat) h => h.1) (fun _ => true) a ∧
      Matches (fun (_ : Nat) h => h.1) (fun _ => true) b := by
  exact ⟨(true,false),(true,true),by decide,fun _ => rfl,fun _ => rfl⟩

-- 18: splitting unobservable latent labels leaves total mass of every record event fixed.
def eventMass (xs : List (Nat × Bool)) : Nat :=
  xs.foldr (fun x acc => (if x.2 then x.1 else 0) + acc) 0

theorem latent_split_mass (a b : Nat) (observed : Bool) (tail : List (Nat × Bool)) :
    eventMass ((a+b, observed)::tail) =
    eventMass ((a, observed)::(b, observed)::tail) := by
  cases observed <;> simp [eventMass, Nat.add_assoc]

theorem identical_observable_test {S : Type} (p q : S → Nat)
    (same : ∀ s, p s=q s) (s : S) : p s=q s := same s

-- 19: integer-grid interval separation (common positive denominator).
-- If controls imply upper bound U on observed loss and a model implies L > U, contradiction.
theorem incompatible_intervals (x lower upper : Int) (lo : lower ≤ x)
    (hi : x ≤ upper) (gap : upper < lower) : False := by omega

theorem calibration_difference_bound (observed control radiusO radiusC : Int)
    (truthO truthC : Int)
    (hol : observed-radiusO ≤ truthO) (hoh : truthO ≤ observed+radiusO)
    (hcl : control-radiusC ≤ truthC) (hch : truthC ≤ control+radiusC) :
    control-observed-(radiusC+radiusO) ≤ truthC-truthO ∧
    truthC-truthO ≤ control-observed+(radiusC+radiusO) := by omega

-- 20: exclude only a specified predictive class with a proved observable gap.
theorem bounded_class_exclusion {M : Type} (prediction : M → Int) (admissible : M → Prop)
    (lower upper : Int) (gap : upper < lower)
    (modelBound : ∀ m, admissible m → lower ≤ prediction m) :
    ¬ ∃ m, admissible m ∧ prediction m ≤ upper := by
  rintro ⟨m, hm, hp⟩
  exact incompatible_intervals (prediction m) lower upper (modelBound m hm) hp gap

-- Distinct model labels can give exactly the same finite observable prediction.
theorem ontology_not_identified :
    ∃ p : Bool → Int, p true = p false ∧ true ≠ false := by
  exact ⟨fun _ => 0,rfl,by decide⟩

end SRCMAdvanced

#print axioms SRCMAdvanced.threshold_persists
#print axioms SRCMAdvanced.threshold_first_unique
#print axioms SRCMAdvanced.stationary_commutator_zero
#print axioms SRCMAdvanced.stationary_X_uncertain
#print axioms SRCMAdvanced.phaseMix_trace
#print axioms SRCMAdvanced.phaseMix_population
#print axioms SRCMAdvanced.phaseMix_two_step
#print axioms SRCMAdvanced.cnot_involution
#print axioms SRCMAdvanced.cnot_preserves_norm
#print axioms SRCMAdvanced.coherent_recovery
#print axioms SRCMAdvanced.collapsed_recovery
#print axioms SRCMAdvanced.correct_error_partition
#print axioms SRCMAdvanced.perfect_error_cells
#print axioms SRCMAdvanced.perfect_correct
#print axioms SRCMAdvanced.local_marginal_conserved
#print axioms SRCMAdvanced.commute_in_context
#print axioms SRCMAdvanced.overlapping_operations_not_commuting
#print axioms SRCMAdvanced.majority_correct_true
#print axioms SRCMAdvanced.majority_correct_false
#print axioms SRCMAdvanced.correlated_error_persists
#print axioms SRCMAdvanced.separating_records_unique
#print axioms SRCMAdvanced.hidden_extension_nonunique
#print axioms SRCMAdvanced.latent_split_mass
#print axioms SRCMAdvanced.identical_observable_test
#print axioms SRCMAdvanced.incompatible_intervals
#print axioms SRCMAdvanced.calibration_difference_bound
#print axioms SRCMAdvanced.bounded_class_exclusion
#print axioms SRCMAdvanced.ontology_not_identified
