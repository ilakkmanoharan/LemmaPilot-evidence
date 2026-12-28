import Std
/-!
SRCM-VI: exact integer numerator and logical gate certificates.
A common positive denominator maps integer bounds to rational score bounds.
No Hilbert-space, concentration, laboratory, rate-logarithm or metaphysical
claim is formalized. The physical hypotheses are not axioms or established facts.
-/
namespace SRCMVI
-- SRCM-51: evidence gates (not a proof of a collaboration)
structure Readiness where
  partner : Bool
  calibration : Bool
  headroom : Bool
  reset : Bool
  protocol : Bool
  custody : Bool
def Ready (g : Readiness) : Prop :=
  g.partner = true ∧ g.calibration = true ∧ g.headroom = true ∧
  g.reset = true ∧ g.protocol = true ∧ g.custody = true
theorem ready_partner (g : Readiness) (h : Ready g) : g.partner = true := h.1
theorem calibration_required (g : Readiness) (h : Ready g) : g.calibration = true := h.2.1
theorem absence_blocks (g : Readiness) (h : g.partner = false) : ¬Ready g := by
  intro r
  have t := ready_partner g r
  simp [h] at t
-- SRCM-52: normalized signed outcomes and headroom.
theorem raw_score (pos neg lost total : Nat) (h : total = pos+neg+lost) :
    -((total : Int)) ≤ (pos : Int)-(neg : Int) ∧
    (pos : Int)-(neg : Int) ≤ (total : Int) := by omega
theorem max_effect (q loss : Int) (h : 0 ≤ loss ∧ loss ≤ q) : loss ≤ q := h.2
theorem inadequate_headroom (q loss target : Int) (h : loss ≤ q) (hq : q < target) :
    loss < target := by omega
theorem positive_headroom_margin (q target B : Int) (hq : target+2*B < q) :
    target < q-2*B := by omega
-- SRCM-53: simultaneous calibrated error aggregation.
theorem calibration_sum (a b c A B C : Int)
    (ha : -A ≤ a ∧ a ≤ A) (hb : -B ≤ b ∧ b ≤ B)
    (hc : -C ≤ c ∧ c ≤ C) : -(A+B+C) ≤ a+b+c ∧ a+b+c ≤ A+B+C := by omega
theorem margin_stable (estimate truth err cap : Int)
    (he : estimate = truth+err) (hb : -cap ≤ err ∧ err ≤ cap) :
    estimate-cap ≤ truth ∧ truth ≤ estimate+cap := by omega
theorem confounding_identity (x y : Int) : (x+y)-y=x := by omega
-- SRCM-54: fair order, carryover, and phase-flip equivalence.
theorem order_balance (s1 s2 r1 r2 : Int) :
    (s1-r2)+(s2-r1)=(s1-r1)+(s2-r2) := by omega
theorem carryover_bias (s1 s2 r1 r2 c : Int) :
    (s1-r2)+(s2+c-r1)=(s1-r1)+(s2-r2)+c := by omega
theorem phase_flip_identity (d p k : Int) (h : d-2*p=k) :
    (d-p)-p=k := by omega
-- SRCM-55: scheduled outcomes, explicit missingness.
theorem missing_contrast (obs trueContrast nm : Int)
    (hm : -nm ≤ trueContrast-obs ∧ trueContrast-obs ≤ nm) :
    obs-nm ≤ trueContrast ∧ trueContrast ≤ obs+nm := by omega
theorem cluster_duplicate (s r : Int) : (s-r)+(s-r)=2*(s-r) := by omega
-- SRCM-56: alpha allocation and preregistration gate.
theorem budget (cal stat extra total : Nat) (h : cal+stat+extra ≤ total) :
    cal+stat ≤ total ∧ extra ≤ total := by omega
theorem prereg_required (g : Readiness) (h : Ready g) : g.protocol = true := h.2.2.2.2.1
-- SRCM-57: no unblinded analysis without custody.
theorem custody_required (g : Readiness) (h : Ready g) : g.custody = true := h.2.2.2.2.2
theorem score_invariant_swap (a b : Int) : b-a= -(a-b) := by omega
-- SRCM-58: deterministic interval and monotone effect transport.
theorem identified_interval (Y theta nuisance noise B R : Int)
    (h : Y=theta+nuisance+noise)
    (hn : -B ≤ nuisance ∧ nuisance ≤ B) (he : -R ≤ noise ∧ noise ≤ R) :
    Y-B-R ≤ theta ∧ theta ≤ Y+B+R := by omega
theorem interval_excludes (theta hi predicted : Int) (h : theta ≤ hi) (hp : hi < predicted) :
    theta ≠ predicted := by omega
theorem monotone_inverse_order (f : Int → Int) (hf : ∀ a b, a<b → f a<f b)
    (a b : Int) (h : f a ≤ f b) : a ≤ b := by
  by_cases h' : a ≤ b
  · exact h'
  · have hh := hf b a (by omega)
    omega
theorem saturation_not_finite_bound (u q : Int) (h : q ≤ u) (θ : Int) (hθ : θ ≤ q) :
    θ ≤ u := by omega
-- SRCM-59: intersection of simultaneous intervals, not pooling by fiat.
theorem replication_intersection (θ l1 u1 l2 u2 : Int)
    (h1 : l1 ≤ θ ∧ θ ≤ u1) (h2 : l2 ≤ θ ∧ θ ≤ u2) :
    max l1 l2 ≤ θ ∧ θ ≤ min u1 u2 := by omega
theorem incompatible_intervals (θ l1 u1 l2 u2 : Int)
    (h : u1 < l2) : ¬((l1 ≤ θ ∧ θ ≤ u1) ∧ (l2 ≤ θ ∧ θ ≤ u2)) := by omega
-- SRCM-60: observational equivalence and scope of model-family exclusion.
theorem excluded_family {M : Type} (prediction : M → Int) (u : Int)
    (h : ∀ m, u < prediction m) : ¬∃ m, prediction m ≤ u := by
  intro ⟨m, hm⟩
  have h' := h m
  omega
theorem observationally_equivalent {X : Type} (p q : X → Int)
    (h : ∀ x, p x = q x) (x : X) : p x = q x := h x
theorem one_gate_failure (g : Readiness) (h : g.reset = false) : ¬Ready g := by
  intro r
  have hr := r.2.2.2.1
  simp [h] at hr
end SRCMVI
#print axioms SRCMVI.ready_partner
#print axioms SRCMVI.calibration_required
#print axioms SRCMVI.absence_blocks
#print axioms SRCMVI.raw_score
#print axioms SRCMVI.max_effect
#print axioms SRCMVI.inadequate_headroom
#print axioms SRCMVI.positive_headroom_margin
#print axioms SRCMVI.calibration_sum
#print axioms SRCMVI.margin_stable
#print axioms SRCMVI.confounding_identity
#print axioms SRCMVI.order_balance
#print axioms SRCMVI.carryover_bias
#print axioms SRCMVI.phase_flip_identity
#print axioms SRCMVI.missing_contrast
#print axioms SRCMVI.cluster_duplicate
#print axioms SRCMVI.budget
#print axioms SRCMVI.prereg_required
#print axioms SRCMVI.custody_required
#print axioms SRCMVI.score_invariant_swap
#print axioms SRCMVI.identified_interval
#print axioms SRCMVI.interval_excludes
#print axioms SRCMVI.monotone_inverse_order
#print axioms SRCMVI.saturation_not_finite_bound
#print axioms SRCMVI.replication_intersection
#print axioms SRCMVI.incompatible_intervals
#print axioms SRCMVI.excluded_family
#print axioms SRCMVI.observationally_equivalent
#print axioms SRCMVI.one_gate_failure
