import Std
/-! Exact finite/abstract certificates. Int is a fixed common-denominator
numerator; stochastic concentration, matrix physics and laboratory
assumptions are not formalized here. -/
namespace SRCMV

-- 41: all scheduled outcomes, including 0 for loss.
def Score (x : Int) : Prop := -1 ≤ x ∧ x ≤ 1
theorem paired_score_range (s r : Int) (hs : Score s) (hr : Score r) :
    -2 ≤ s-r ∧ s-r ≤ 2 := by unfold Score at *; omega
theorem loss_included (plus minus lost scheduled : Nat)
    (h : scheduled=plus+minus+lost) :
    plus+minus ≤ scheduled := by omega
theorem score_numerator_bound (plus minus lost scheduled : Nat)
    (h : scheduled=plus+minus+lost) :
    -((scheduled : Int)) ≤ (plus : Int)-(minus : Int) ∧
    (plus : Int)-(minus : Int) ≤ (scheduled : Int) := by omega

-- 42: exact two-slot randomization (twice the expected contrast).
theorem assignment_balance (s1 s2 r1 r2 : Int) :
    (s1-r2)+(s2-r1)=(s1-r1)+(s2-r2) := by omega
theorem time_offset_balance (s r a b : Int) :
    ((s+a)-(r+b))+((s+b)-(r+a))=2*(s-r) := by omega
theorem unmatched_offset (s r a b : Int) :
    (s+a)-(r+b)=(s-r)+(a-b) := by omega

-- 43: independent residual calibration components.
theorem component_budget (a b c A B C : Int)
    (ha : -A ≤ a ∧ a ≤ A) (hb : -B ≤ b ∧ b ≤ B)
    (hc : -C ≤ c ∧ c ≤ C) :
    -(A+B+C) ≤ a+b+c ∧ a+b+c ≤ A+B+C := by omega
theorem calibrated_contrast (s r sh rh Bs Br : Int)
    (hs : -Bs ≤ s-sh ∧ s-sh ≤ Bs)
    (hr : -Br ≤ r-rh ∧ r-rh ≤ Br) :
    -(Bs+Br) ≤ (s-r)-(sh-rh) ∧ (s-r)-(sh-rh) ≤ Bs+Br := by omega
theorem calibration_failure_not_hidden (a b B : Int)
    (h : B < a-b) : ¬ (a-b ≤ B) := by omega

-- 44: exact blinded label permutation and fixed confidence allocation.
theorem relabel_twice (a b : Int) : -( -(a-b))=a-b := by omega
theorem alpha_budget (a b c total : Nat) (h : a+b+c ≤ total) :
    a+b ≤ total ∧ c ≤ total := by omega
theorem missing_outcome_bound (observed missing actual : Int)
    (h : -missing ≤ actual-observed ∧ actual-observed ≤ missing) :
    observed-missing ≤ actual ∧ actual ≤ observed+missing := by omega

-- 45: deterministic interval and monotone inversion reduction.
theorem effect_interval (y θ n e B R : Int)
    (h : y=θ+n+e) (hn : -B ≤ n ∧ n ≤ B) (he : -R ≤ e ∧ e ≤ R) :
    y-B-R ≤ θ ∧ θ ≤ y+B+R := by omega
theorem bounded_reference_excludes (θ ref upper : Int)
    (hθ : θ ≤ upper) (href : upper < ref) : θ ≠ ref := by omega
theorem monotone_interval_transport (f : Int → Int)
    (strict : ∀ a b, a<b → f a<f b)
    (θ lo hi : Int) (hlo : f lo ≤ f θ) (hhi : f θ ≤ f hi) :
    lo ≤ θ ∧ θ ≤ hi := by
  constructor
  · by_cases h : lo ≤ θ
    · exact h
    · have hh := strict θ lo (by omega)
      omega
  · by_cases h : θ ≤ hi
    · exact h
    · have hh := strict hi θ (by omega)
      omega

-- 46: differential signatures and nonidentifiability.
theorem same_mass_terms_cancel (mass drift r s : Int) :
    (mass+drift+r)-(mass+drift+s)=r-s := by omega
theorem exposure_separation (a b k : Nat)
    (h : a<b) (hk : 0<k) : k*a<k*b := Nat.mul_lt_mul_of_pos_left h hk
theorem dephasing_equivalence (den flip scale : Int)
    (h : den-2*flip=scale) (coherence : Int) :
    den*coherence-2*flip*coherence=scale*coherence := by
  calc
    _ = (den-2*flip)*coherence := by rw [Int.sub_mul, Int.mul_assoc]
    _ = _ := by rw [h]

-- 47: finite local probability/no-signaling and causal composition.
theorem marginal_equal (a b c d u v : Int)
    (h1 : a+b=u) (h2 : c+d=v) :
    (a+c)+(b+d)=u+v := by omega
theorem local_trace_preservation (a b p q den : Int)
    (h : p+q=den) :
    (p*a+q*b)+(q*a+p*b)=den*(a+b) := by
  calc
    _ = (p+q)*(a+b) := by simp [Int.add_mul, Int.mul_add]; omega
    _ = _ := by rw [h]
theorem disjoint_actions_commute {A B : Type} (f : A → A) (g : B → B)
    (s : A × B) :
    (f s.1,g s.2)=(fun p : A × B => (p.1,g p.2)) (f s.1,s.2) := rfl

-- 48: local uncertainty intervals and replication logic.
theorem interval_intersection (x l1 u1 l2 u2 : Int)
    (h1 : l1 ≤ x ∧ x ≤ u1) (h2 : l2 ≤ x ∧ x ≤ u2) :
    l1 ≤ u2 ∧ l2 ≤ u1 := by omega
theorem disjoint_intervals_no_common (l1 u1 l2 u2 : Int)
    (h : u1<l2) : ¬ ∃ x : Int, l1≤x ∧ x≤u1 ∧ l2≤x ∧ x≤u2 := by omega
theorem conjunction_requires_both {A B : Prop} (h : A ∧ B) : A := h.1

-- 49: composite rejection and exact overlap witness.
theorem separate_bands (a b B R : Int)
    (h : a+B+R < b-B-R) :
    ¬ ∃ y : Int, a-B-R≤y ∧ y≤a+B+R ∧ b-B-R≤y ∧ y≤b+B+R := by omega
theorem overlapping_bands (d B : Int) (h : 0≤d ∧ d≤2*B) :
    ∃ y : Int, -B≤y ∧ y≤B ∧ d-B≤y ∧ y≤d+B := by
  exact ⟨d-B, by omega, by omega, by omega, by omega⟩
theorem distinguishability_requires_difference {X : Type} (a b : X → Int)
    (h : ∀ x, a x=b x) : ¬ ∃ x, a x≠b x := by
  intro ⟨x,hx⟩; exact hx (h x)

-- 50: gate logic; ontology does not follow from observable equality.
theorem gate_requires_calibration {C S R : Prop} (h : C ∧ S ∧ R) : C ∧ R :=
    ⟨h.1,h.2.2⟩
theorem failure_of_gate {C S R : Prop} (h : ¬ C) : ¬ (C ∧ S ∧ R) :=
    fun g => h g.1
theorem operational_equivalence {X : Type} (a b : X → Int)
    (h : ∀ x, a x=b x) (test : (X → Int) → Bool) :
    test a=test b := by rw [funext h]

end SRCMV
#print axioms SRCMV.paired_score_range
#print axioms SRCMV.loss_included
#print axioms SRCMV.score_numerator_bound
#print axioms SRCMV.assignment_balance
#print axioms SRCMV.time_offset_balance
#print axioms SRCMV.unmatched_offset
#print axioms SRCMV.component_budget
#print axioms SRCMV.calibrated_contrast
#print axioms SRCMV.calibration_failure_not_hidden
#print axioms SRCMV.relabel_twice
#print axioms SRCMV.alpha_budget
#print axioms SRCMV.missing_outcome_bound
#print axioms SRCMV.effect_interval
#print axioms SRCMV.bounded_reference_excludes
#print axioms SRCMV.monotone_interval_transport
#print axioms SRCMV.same_mass_terms_cancel
#print axioms SRCMV.exposure_separation
#print axioms SRCMV.dephasing_equivalence
#print axioms SRCMV.marginal_equal
#print axioms SRCMV.local_trace_preservation
#print axioms SRCMV.disjoint_actions_commute
#print axioms SRCMV.interval_intersection
#print axioms SRCMV.disjoint_intervals_no_common
#print axioms SRCMV.conjunction_requires_both
#print axioms SRCMV.separate_bands
#print axioms SRCMV.overlapping_bands
#print axioms SRCMV.distinguishability_requires_difference
#print axioms SRCMV.gate_requires_calibration
#print axioms SRCMV.failure_of_gate
#print axioms SRCMV.operational_equivalence
