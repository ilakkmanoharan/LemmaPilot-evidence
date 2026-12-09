import SignedUnarySatMachine

namespace PnpNaeEncoding

open ComplexityTheory
open OMA.PolyTimeLib
open SignedUnaryNaeTM2 (Lit Clause satUnary satLit satClause satFormula satValue satR)

abbrev Bits := List Bool

def lookup (w : Bits) (l : Lit) : Bool := satValue w l

def allInBounds (x : Bits) (cs : List Clause) : Bool :=
  cs.all fun c => decide (c.1.2 < x.length + 1) &&
    decide (c.2.1.2 < x.length + 1) && decide (c.2.2.2 < x.length + 1)

def naeVerifier (p : Bits × Bits) : Bool :=
  decide (p.2.length = p.1.length + 1) &&
    match satFormula p.1.length p.1 with
    | none => false
    | some cs => allInBounds p.1 cs &&
      cs.all (fun c => (lookup p.2 c.1 || lookup p.2 c.2.1 || lookup p.2 c.2.2) &&
        (!lookup p.2 c.1 || !lookup p.2 c.2.1 || !lookup p.2 c.2.2))

def twoChecks (p : Bits × Bits) : Bool :=
  satR p && satR (p.1, p.2.map Bool.not)

private theorem lookup_complement (w : Bits) (l : Lit) (h : l.2 < w.length) :
    lookup (w.map Bool.not) l = !lookup w l := by
  unfold lookup satValue
  rw [List.getElem?_map, List.getElem?_eq_getElem h]
  cases l.1 <;> cases w[l.2] <;> rfl

theorem verifier_semantics : twoChecks = naeVerifier := by
  funext p
  obtain ⟨x,w⟩ := p
  by_cases len : w.length = x.length + 1
  · cases h : satFormula x.length x with
    | none => simp [twoChecks, naeVerifier, satR, h, len]
    | some cs =>
      have checks :
          twoChecks (x,w) =
            ((allInBounds x cs && cs.all (fun c => lookup w c.1 || lookup w c.2.1 || lookup w c.2.2)) &&
            (allInBounds x cs && cs.all (fun c => lookup (w.map Bool.not) c.1 ||
              lookup (w.map Bool.not) c.2.1 || lookup (w.map Bool.not) c.2.2))) := by
        simp [twoChecks, satR, h, len, allInBounds, lookup]
      rw [checks]
      simp only [naeVerifier, len, decide_true, h, Bool.true_and]
      cases ok : allInBounds x cs with
      | false => simp
      | true =>
        simp only [Bool.true_and]
        rw [SignedUnaryNaeTM2.list_all_and]
        have evalEq (c : Clause) (hc : c ∈ cs) :
            (lookup (w.map Bool.not) c.1 || lookup (w.map Bool.not) c.2.1 ||
              lookup (w.map Bool.not) c.2.2) =
            (!lookup w c.1 || !lookup w c.2.1 || !lookup w c.2.2) := by
          have bounds := List.all_eq_true.mp ok c hc
          simp only [Bool.and_eq_true, decide_eq_true_eq] at bounds
          rw [lookup_complement w c.1 (by omega),
            lookup_complement w c.2.1 (by omega), lookup_complement w c.2.2 (by omega)]
        apply Bool.eq_iff_iff.mpr
        simp only [List.all_eq_true]
        constructor <;> intro each c hc
        · rw [← evalEq c hc]
          exact each c hc
        · rw [evalEq c hc]
          exact each c hc
  · simp [twoChecks, naeVerifier, satR, len]

theorem complement_time : IsPolyTime (List.map Bool.not) :=
  OMA.R1ListMapTime.isPolyTime_map Bool.not BoundedWitness.isPolyTime_not false

theorem two_checks_time (h : IsPolyTime (List.map Bool.not)) : IsPolyTime twoChecks := by
  have flipTime : IsPolyTime (fun p : Bits × Bits => (p.1, p.2.map Bool.not)) :=
    isPolyTime_pair isPolyTime_fst (isPolyTime_comp' h isPolyTime_snd)
  have timed := isPolyTime_comp' StreamingNumbers.time_and
    (isPolyTime_pair SignedUnaryNaeTM2.isPolyTime_satR
      (isPolyTime_comp' SignedUnaryNaeTM2.isPolyTime_satR flipTime))
  exact timed

/-- The cap is supplied as a list, so unary serialization is total and polynomial
    even when the numeric literal index is large and encoded in binary. -/
def encodeLiteral (p : Bits × Lit) : Bits :=
  p.2.1 :: (OMA.R1BoundedUnary.writeUnary (p.2.2, p.1) ++ [false])

theorem encode_literal_time : IsPolyTime encodeLiteral := by
  have index : IsPolyTime (fun p : Bits × Lit => p.2.2) :=
    isPolyTime_comp' isPolyTime_snd isPolyTime_snd
  have sign : IsPolyTime (fun p : Bits × Lit => p.2.1) :=
    isPolyTime_comp' isPolyTime_fst isPolyTime_snd
  have unary := isPolyTime_comp' OMA.R1BoundedUnary.isPolyTime_writeUnary
    (isPolyTime_pair index isPolyTime_fst)
  have tail := isPolyTime_comp' (OMA.R1TypedLists.isPolyTime_append (α := Bool))
    (isPolyTime_pair unary (isPolyTime_const [false]))
  have timed := isPolyTime_comp' (OMA.R1TypedLists.isPolyTime_cons (α := Bool))
    (isPolyTime_pair sign tail)
  exact timed

private theorem parse_index (j : Nat) (tail : Bits) :
    satUnary (List.replicate j true ++ false :: tail) = some (j, tail) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change (satUnary (List.replicate j true ++ false :: tail)).map
      (fun p => (p.1 + 1, p.2)) = some (j + 1, tail)
    rw [ih]
    rfl

theorem parse_encoded_literal (fuel tail : Bits) (l : Lit) (fits : l.2 ≤ fuel.length) :
    satLit (encodeLiteral (fuel,l) ++ tail) = some (l,tail) := by
  obtain ⟨sign,index⟩ := l
  simp [encodeLiteral, OMA.R1BoundedUnary.writeUnary, Nat.min_eq_left fits, satLit,
    List.append_assoc, parse_index]

def encodeClause (p : Bits × Clause) : Bits :=
  encodeLiteral (p.1,p.2.1) ++ encodeLiteral (p.1,p.2.2.1) ++ encodeLiteral (p.1,p.2.2.2)

def encodeFormula (p : Bits × List Clause) : Bits :=
  (p.2.map fun c => encodeClause (p.1,c)).flatten

def clauseFits (fuel : Bits) (c : Clause) : Prop :=
  c.1.2 ≤ fuel.length ∧ c.2.1.2 ≤ fuel.length ∧ c.2.2.2 ≤ fuel.length

theorem parse_encoded_clause (fuel tail : Bits) (c : Clause) (fits : clauseFits fuel c) :
    satClause (encodeClause (fuel,c) ++ tail) = some (c,tail) := by
  rcases c with ⟨a,b,c⟩
  rcases fits with ⟨ha,hb,hc⟩
  simp [encodeClause, List.append_assoc, satClause,
    parse_encoded_literal _ _ _ ha, parse_encoded_literal _ _ _ hb,
    parse_encoded_literal _ _ _ hc]

private theorem clause_not_empty (fuel : Bits) (c : Clause) (tail : Bits) :
    (encodeClause (fuel,c) ++ tail).isEmpty = false := by
  simp [encodeClause, encodeLiteral]

theorem parse_encoded_formula (fuel : Bits) (cs : List Clause) (rounds : Nat)
    (room : cs.length ≤ rounds) (fits : ∀ c ∈ cs, clauseFits fuel c) :
    satFormula rounds (encodeFormula (fuel,cs)) = some cs := by
  induction cs generalizing rounds with
  | nil => cases rounds <;> rfl
  | cons c cs ih =>
    cases rounds with
    | zero => simp at room
    | succ rounds =>
      have rest := ih rounds (by simpa using room) (fun d hd => fits d (by simp [hd]))
      have clause := parse_encoded_clause fuel (encodeFormula (fuel,cs)) c (fits c (by simp))
      have split : encodeFormula (fuel,c :: cs) =
          encodeClause (fuel,c) ++ encodeFormula (fuel,cs) := rfl
      rw [split]
      change (if (encodeClause (fuel,c) ++ encodeFormula (fuel,cs)).isEmpty then some []
        else (satClause (encodeClause (fuel,c) ++ encodeFormula (fuel,cs))).bind fun cr =>
          (satFormula rounds cr.2).bind fun ds => some (cr.1 :: ds)) = _
      simp [clause_not_empty, clause, rest]

theorem encoder_length (p : Bits × List Clause) :
    (encodeFormula p).length ≤ 3 * p.2.length * (p.1.length + 2) := by
  obtain ⟨fuel,cs⟩ := p
  induction cs with
  | nil => simp [encodeFormula]
  | cons c cs ih =>
    have e : (encodeFormula (fuel,c :: cs)).length =
        (encodeClause (fuel,c)).length + (encodeFormula (fuel,cs)).length := by
      change (encodeClause (fuel,c) ++ encodeFormula (fuel,cs)).length = _
      exact List.length_append
    have bound : (encodeClause (fuel,c)).length ≤ 3 * (fuel.length + 2) := by
      simp only [encodeClause, encodeLiteral, OMA.R1BoundedUnary.writeUnary,
        List.length_append, List.length_cons, List.length_replicate, List.length_nil]
      have := Nat.min_le_right c.1.2 fuel.length
      have := Nat.min_le_right c.2.1.2 fuel.length
      have := Nat.min_le_right c.2.2.2 fuel.length
      omega
    change (encodeFormula (fuel,cs)).length ≤ 3 * cs.length * (fuel.length + 2) at ih
    change (encodeFormula (fuel,c :: cs)).length ≤ 3 * (c :: cs).length * (fuel.length + 2)
    rw [e]
    simp only [List.length_cons, Nat.mul_add, Nat.mul_one, Nat.add_mul] at ih bound ⊢
    omega

theorem formula_encoder_time (literalTime : IsPolyTime encodeLiteral) :
    IsPolyTime encodeFormula := by
  have app := OMA.R1TypedLists.isPolyTime_append (α := Bool)
  have first : IsPolyTime (fun p : Bits × Clause => p.2.1) :=
    isPolyTime_comp' isPolyTime_fst isPolyTime_snd
  have tail : IsPolyTime (fun p : Bits × Clause => p.2.2) :=
    isPolyTime_comp' isPolyTime_snd isPolyTime_snd
  have second : IsPolyTime (fun p : Bits × Clause => p.2.2.1) :=
    isPolyTime_comp' isPolyTime_fst tail
  have third : IsPolyTime (fun p : Bits × Clause => p.2.2.2) :=
    isPolyTime_comp' isPolyTime_snd tail
  have a := isPolyTime_comp' literalTime (isPolyTime_pair isPolyTime_fst first)
  have b := isPolyTime_comp' literalTime (isPolyTime_pair isPolyTime_fst second)
  have c := isPolyTime_comp' literalTime (isPolyTime_pair isPolyTime_fst third)
  have joined := isPolyTime_comp' app (isPolyTime_pair (isPolyTime_comp' app (isPolyTime_pair a b)) c)
  have clause : IsPolyTime encodeClause := joined
  have mapped := OMA.R1ListMapWithTime.isPolyTime_mapWith encodeClause clause
    ((false,0),(false,0),(false,0))
  have flat := isPolyTime_comp' (OMA.R1OccurrenceTableTime.isPolyTime_flatten (α := Bool)) mapped
  exact flat

end PnpNaeEncoding

open ComplexityTheory PnpNaeEncoding
open SignedUnaryNaeTM2 (Lit satLit)
open SignedUnaryNaeTM2 (Clause satFormula)
