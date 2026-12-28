import Std
/-! SRCM-IV finite, algebraic, and logical support. Int quantities are exact
common-denominator numerators; no claim of formal real statistics or QFT. -/
namespace SRCMIV

-- 31: bounded error and independently calibrated control.
theorem calibrated_lower_bound (y effect noise err B R : Int)
    (h : y = effect+noise+err) (hn : noise ≤ B) (he : err ≤ R) :
    y-B-R ≤ effect := by omega
theorem calibrated_upper_bound (y effect noise err B R : Int)
    (h : y = effect+noise+err) (hn : -B ≤ noise) (he : -R ≤ err) :
    effect ≤ y+B+R := by omega
theorem calibrated_positive (y effect noise err B R : Int)
    (h : y = effect+noise+err) (hn : noise ≤ B) (he : err ≤ R)
    (hy : B+R < y) : 0 < effect := by omega
theorem common_offset_cancels (a b c : Int) : (a+c)-(b+c)=a-b := by omega

-- 32: finite scaling signatures, not collapse dynamics.
theorem square_dominates_linear (n : Nat) (h : 1 ≤ n) : n ≤ n*n := by
  simpa using Nat.mul_le_mul_left n h
theorem square_scaling_strict (n : Nat) (h : 1 < n) : n < n*n := by
  have h0 : 0 < n := by omega
  have h1 := Nat.mul_lt_mul_of_pos_left h h0
  simpa using h1
theorem scaling_separates_two_masses (n m : Nat) (h : n < m) (hn : 0<n) :
    n*m < m*m := by
  exact Nat.mul_lt_mul_of_pos_right h (by omega)
theorem proportional_observations (a b c : Nat) : (a*c)*b=(b*c)*a := by ac_rfl

-- 33: exact bidirectional conjugacy and selective order-independence.
theorem transported_equivariance {S T : Type} (g : S → T) (inv : T → S)
    (left : ∀ s, inv (g s)=s) (a : S → S) (s : S) :
    g (a s) = (fun t => g (a (inv t))) (g s) := by simp [left]
theorem independent_local_operations {A B : Type} (f : A → A) (g : B → B)
    (x : A × B) :
    (fun p : A × B => (f p.1,p.2)) ((fun p : A × B => (p.1,g p.2)) x)
    = (fun p : A × B => (p.1,g p.2)) ((fun p : A × B => (f p.1,p.2)) x) := rfl
theorem invertible_transport_preserves_commutation {S T : Type}
    (g : S → T) (inv : T → S) (left : ∀ s, inv (g s)=s)
    (a b : S → S) (h : ∀ s, a (b s)=b (a s)) (t : T) :
    (fun t => g (a (inv t))) ((fun t => g (b (inv t))) t)
      = (fun t => g (b (inv t))) ((fun t => g (a (inv t))) t) := by
  simp [left,h]

-- 34: two-state energy/population constraints and conserved joint energy.
def energy (e f p q : Int) := e*p+f*q
theorem energy_balance_shift (e f p q t : Int) :
    energy e f (p-t) (q+t)-energy e f p q=(f-e)*t := by
  simp [energy,Int.mul_sub,Int.mul_add,Int.sub_mul]; omega
theorem equal_shell_preservation (e p q t : Int) :
    energy e e (p-t) (q+t)=energy e e p q := by
  have h := energy_balance_shift e e p q t; simp at h; omega
theorem transfer_requires_budget (system apparatus residual : Int)
    (h : system+apparatus+residual=0) : apparatus=-system-residual := by omega
theorem degenerate_record_equal_energy (e : Int) (p q : Nat) :
    energy e e (Int.ofNat p) (Int.ofNat q) = e*(Int.ofNat p+Int.ofNat q) := by
  simp [energy,Int.mul_add]

-- 35: deterministic consequence of simultaneous confidence events.
theorem contrast_error_bound (c r ch rh E : Int)
    (hc1 : c-E ≤ ch) (hc2 : ch ≤ c+E)
    (hr1 : r-E ≤ rh) (hr2 : rh ≤ r+E) :
    c-r-2*E ≤ ch-rh ∧ ch-rh ≤ c-r+2*E := by omega
theorem visibility_error_bound (p q ph qh E : Int)
    (hp1 : p-E ≤ ph) (hp2 : ph ≤ p+E)
    (hq1 : q-E ≤ qh) (hq2 : qh ≤ q+E) :
    2*(p-q)-4*E ≤ 2*(ph-qh) ∧ 2*(ph-qh) ≤ 2*(p-q)+4*E := by omega
theorem sufficient_detection (obs actual B ra rb : Int)
    (h : actual-rb ≤ obs) (gap : B+ra+rb < actual) :
    B+ra < obs := by omega
theorem nuisance_floor (effect B : Int) (h : 0 ≤ B) (he : 0 ≤ effect)
    (hsmall : effect ≤ B+B) :
    ∃ n0 n1 : Int, -B ≤ n0 ∧ n0 ≤ B ∧ -B ≤ n1 ∧ n1 ≤ B ∧ n0=effect+n1 := by
  refine ⟨effect-B,-B,?_,?_,?_,?_,?_⟩ <;> omega

-- 36: exact count arithmetic and invariant linear coordinate sign.
theorem four_phase_cosine_contrast (base x y : Int) :
    (base+x)-(base-x)=2*x ∧ (base+y)-(base-y)=2*y := by omega
theorem four_phase_mean (base x y : Int) :
    (base+x)+(base+y)+(base-x)+(base-y)=4*base := by omega
theorem two_partial_count_sums (a b c d : Nat) :
    (a+b)+(c+d)=(a+c)+(b+d) := by omega

-- 37: a copied committed bit has consistent records; erase does not imply identity.
theorem repeated_read {V : Type} (v : V) : (v,v).1=(v,v).2 := rfl
theorem overlap_consistency {I V : Type} (r s : I → Option V)
    (g : I → V) (hr : ∀ i x, r i=some x → g i=x)
    (hs : ∀ i y, s i=some y → g i=y)
    (i : I) (x y : V) (hx : r i=some x) (hy : s i=some y) : x=y := by
  exact (hr i x hx).symm.trans (hs i y hy)
theorem erase_many_to_one : ∃ a b : Bool, a≠b ∧ (fun _ : Bool => false) a=(fun _ : Bool => false) b :=
  ⟨true,false,by decide,rfl⟩

-- 38: distinct model signatures; additive separation with bounded nuisance.
theorem disjoint_prediction_bands (a b ra rb y : Int)
    (gap : a+ra < b-rb) (h : y ≤ a+ra) : ¬ b-rb ≤ y := by omega
theorem identical_laws_same_test {S T : Type} (p q : S → T)
    (h : p=q) (test : (S → T) → Bool) : test p=test q := by rw [h]
theorem fit_affine_residual_cancel (y1 y2 common a b : Int)
    (h1 : y1=common+a) (h2 : y2=common+b) : y1-y2=a-b := by omega

-- 39: scaled product bounds, only linear in exact numerator for fixed exposure.
theorem bounded_effect_excludes_minimum (obs B R effect lower : Int)
    (h : effect ≤ obs+B+R) (gap : obs+B+R < lower) : ¬ lower ≤ effect := by omega
theorem scaled_upper_bound (a l u : Nat) (h : a*l ≤ u) (ha : 0<a)
    (hl : u < a*(l+1)) : u/a=l := by
  apply (Nat.div_eq_iff ha).2
  constructor
  · simpa [Nat.mul_comm] using h
  · have hh : u < l*a+a := by simpa [Nat.mul_add, Nat.mul_comm] using hl
    omega
theorem grid_nonnegative_bound (upper effect : Int)
    (h : effect ≤ upper) (hp : 0 ≤ effect) : 0 ≤ upper := by omega

-- 40: conditional single-reality exclusion, not the physical hypothesis.
theorem excludes_family {M : Type} (admissible separated : M → Prop)
    (H : ∀ m, admissible m → separated m) (obs : ∀ m, ¬ separated m) :
    ∀ m, ¬ admissible m := by intro m hm; exact obs m (H m hm)
theorem no_inference_from_compatible_alternative {M : Type} (A : M → Prop)
    (m : M) (h : A m) : ¬ (∀ x, ¬ A x) := by intro h'; exact h' m h
theorem decision_partition {M : Type} (A B : M → Prop)
    (h : ∀ m, A m ∨ B m) (noB : ∀ m, ¬ B m) : ∀ m, A m := by
  intro m; exact (h m).resolve_right (noB m)

end SRCMIV

#print axioms SRCMIV.calibrated_lower_bound
#print axioms SRCMIV.calibrated_upper_bound
#print axioms SRCMIV.calibrated_positive
#print axioms SRCMIV.common_offset_cancels
#print axioms SRCMIV.square_dominates_linear
#print axioms SRCMIV.square_scaling_strict
#print axioms SRCMIV.scaling_separates_two_masses
#print axioms SRCMIV.proportional_observations
#print axioms SRCMIV.transported_equivariance
#print axioms SRCMIV.independent_local_operations
#print axioms SRCMIV.invertible_transport_preserves_commutation
#print axioms SRCMIV.energy_balance_shift
#print axioms SRCMIV.equal_shell_preservation
#print axioms SRCMIV.transfer_requires_budget
#print axioms SRCMIV.degenerate_record_equal_energy
#print axioms SRCMIV.contrast_error_bound
#print axioms SRCMIV.visibility_error_bound
#print axioms SRCMIV.sufficient_detection
#print axioms SRCMIV.nuisance_floor
#print axioms SRCMIV.four_phase_cosine_contrast
#print axioms SRCMIV.four_phase_mean
#print axioms SRCMIV.two_partial_count_sums
#print axioms SRCMIV.repeated_read
#print axioms SRCMIV.overlap_consistency
#print axioms SRCMIV.erase_many_to_one
#print axioms SRCMIV.disjoint_prediction_bands
#print axioms SRCMIV.identical_laws_same_test
#print axioms SRCMIV.fit_affine_residual_cancel
#print axioms SRCMIV.bounded_effect_excludes_minimum
#print axioms SRCMIV.scaled_upper_bound
#print axioms SRCMIV.grid_nonnegative_bound
#print axioms SRCMIV.excludes_family
#print axioms SRCMIV.no_inference_from_compatible_alternative
#print axioms SRCMIV.decision_partition
