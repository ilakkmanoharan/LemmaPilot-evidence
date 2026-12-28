import Std
namespace CSBAD04C
-- Time-dependent outward budgets, final escape surface at coordinate R.
def capacity : List Nat → Nat
  | [] => 0
  | v::vs => v + capacity vs
inductive Advance : List Nat → Nat → Nat → Prop where
  | nil (r : Nat) : Advance [] r r
  | step {v : Nat} {vs : List Nat} {r s q : Nat} :
       r ≤ s → s ≤ r+v → Advance vs s q → Advance (v::vs) r q

theorem advance_bounds {vs : List Nat} {r q : Nat} (h : Advance vs r q) :
    r≤q ∧ q≤r+capacity vs := by
  induction h with
  | nil r => simp [capacity]
  | step h1 h2 _ ih => simp [capacity]; omega

theorem advance_max (vs : List Nat) (r : Nat) : Advance vs r (r+capacity vs) := by
  induction vs generalizing r with
  | nil => simpa [capacity] using Advance.nil r
  | cons v vs ih =>
    have h := Advance.step (r:=r) (v:=v) (s:=r+v) (by omega) (by omega) (ih (r+v))
    simpa [capacity,Nat.add_assoc] using h

def Escapes (vs : List Nat) (r R : Nat) : Prop :=
  ∃ q, Advance vs r q ∧ R ≤ q
theorem escape_iff (vs : List Nat) (r R : Nat) : Escapes vs r R ↔ R≤r+capacity vs := by
  constructor
  · rintro ⟨q,h,hq⟩; have := (advance_bounds h).2; omega
  · intro h; exact ⟨r+capacity vs,advance_max vs r,h⟩

theorem horizon_threshold (vs : List Nat) (r R : Nat) :
    Escapes vs r R ↔ R-capacity vs≤r := by rw [escape_iff]; omega

theorem trapped_forward {v : Nat} {vs : List Nat} {r s R : Nat}
    (h : ¬Escapes (v::vs) r R) (hs : s≤r+v) : ¬Escapes vs s R := by
  rw [escape_iff] at *; simp [capacity] at h; omega

theorem capacity_append (a b : List Nat) : capacity (a++b)=capacity a+capacity b := by
  induction a with
  | nil => simp [capacity]
  | cons v vs ih => simp [capacity,ih,Nat.add_assoc]

theorem future_extension (a b : List Nat) (r R : Nat) (h : Escapes a r R) :
    Escapes (a++b) r R := by
  rw [escape_iff,capacity_append]; rw [escape_iff] at h; omega

theorem future_counterexample : ¬Escapes [1,1,0] 0 3 ∧ Escapes [1,1,1] 0 3 := by
  simp [escape_iff,capacity]

-- Thin shell matching in doubled integer coordinates, R2=2r.
def horizon2 (m v : Int) : Int := 4*m+v
theorem shell_match (m : Int) : horizon2 m 0=4*m := by simp [horizon2]
theorem horizon_slope (m v d : Int) : horizon2 m (v+d)=horizon2 m v+d := by simp [horizon2]; omega
theorem horizon_origin (m : Int) : horizon2 m (-4*m)=0 := by simp [horizon2]; omega

-- |00> and |01> as distinct orthogonal basis labels. First-coordinate observation loses difference.
def hiddenEncoding (b : Bool) : Bool × Bool := (false,b)
def erase (x : Bool × Bool) : Bool × Bool := (x.1,false)
theorem encoding_injective (a b : Bool) (h : hiddenEncoding a=hiddenEncoding b) : a=b := by
  exact congrArg Prod.snd h
theorem exterior_collision : (hiddenEncoding false).1=(hiddenEncoding true).1 := rfl
theorem full_distinct : hiddenEncoding false≠hiddenEncoding true := by decide
theorem destruction_collision : erase (hiddenEncoding false)=erase (hiddenEncoding true) := rfl
theorem no_exterior_decoder (d : Bool → Bool) :
    ¬(∀ b, d (hiddenEncoding b).1=b) := by
  intro h; have h0 := h false; have h1 := h true
  simp [hiddenEncoding] at h0 h1; simp [h0] at h1
-- Equal priors and counts on common denominator D: one detector with event counts p and q.
-- Correct guess numerator p + (D-q), or q +(D-p) for opposite assignment.
theorem detector_bound (D p q : Nat) (hp : p≤D) (hq : q≤D) :
    max (p+(D-q)) (q+(D-p))=D+max (p-q) (q-p) := by omega

theorem identical_detector (D p : Nat) (hp : p≤D) :
    max (p+(D-p)) (p+(D-p))=D := by omega

#print axioms advance_bounds
#print axioms advance_max
#print axioms escape_iff
#print axioms horizon_threshold
#print axioms trapped_forward
#print axioms capacity_append
#print axioms future_extension
#print axioms future_counterexample
#print axioms shell_match
#print axioms horizon_slope
#print axioms horizon_origin
#print axioms encoding_injective
#print axioms exterior_collision
#print axioms full_distinct
#print axioms destruction_collision
#print axioms no_exterior_decoder
#print axioms detector_bound
#print axioms identical_detector
end CSBAD04C
