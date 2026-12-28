import Std

/-! Supporting lemmas for SRCM-21–30. Integer grids represent exact rational
numerators with common positive denominators, not arbitrary real analysis.
Discrete causal maps and record sheaves are abstract mathematics. -/
namespace SRCMIII

-- 21: additive log-loss model at a fixed common rational precision.
theorem nuisance_identified_interval (obs nLo nHi c n : Int)
    (eqn : obs = n+c) (lo : nLo ≤ n) (hi : n ≤ nHi) :
    obs-nHi ≤ c ∧ c ≤ obs-nLo := by omega

theorem extra_loss_positive (obs nHi c n : Int)
    (eqn : obs = n+c) (hi : n ≤ nHi) (gap : nHi < obs) : 0 < c := by omega

theorem uncalibrated_nonidentifiable (obs : Nat) (h : 0 < obs) :
    ∃ x y : Nat × Nat, x ≠ y ∧ x.1+x.2=obs ∧ y.1+y.2=obs := by
  exact ⟨(obs,0),(0,obs),by intro he; have := congrArg Prod.fst he; simp at this; omega,
    by simp, by simp⟩

-- 22: covariance as equivariance of an abstract operation; composition.
theorem equivariant_composition {S T : Type} (g : S → T)
    (a b : S → S) (a' b' : T → T)
    (ha : ∀ x, g (a x) = a' (g x)) (hb : ∀ x, g (b x) = b' (g x)) (s : S) :
    g (b (a s)) = b' (a' (g s)) := by rw [hb,ha]

def run {S : Type} (fs : List (S → S)) (s : S) : S := fs.foldl (fun x f => f x) s

theorem run_append {S : Type} (fs gs : List (S → S)) (s : S) :
    run (fs ++ gs) s = run gs (run fs s) := by simp [run,List.foldl_append]

theorem adjacent_commute {S : Type} (pre post : List (S → S)) (a b : S → S)
    (hab : ∀ s, a (b s) = b (a s)) (s : S) :
    run (pre ++ a::b::post) s = run (pre ++ b::a::post) s := by
  rw [run_append,run_append]
  simp [run,hab]

inductive SwapPath {S : Type} : List (S → S) → List (S → S) → Prop where
  | refl (fs) : SwapPath fs fs
  | step (pre post) (a b : S → S) (h : ∀ s, a (b s) = b (a s)) :
      SwapPath (pre ++ a::b::post) (pre ++ b::a::post)
  | trans {fs gs hs} : SwapPath fs gs → SwapPath gs hs → SwapPath fs hs

theorem schedule_independent {S : Type} {fs gs : List (S → S)}
    (h : SwapPath fs gs) (s : S) : run fs s = run gs s := by
  induction h with
  | refl => rfl
  | step pre post a b h => exact adjacent_commute pre post a b h s
  | trans _ _ h1 h2 => exact h1.trans h2

-- 23: discrete invariant event mass under relabeling; finite total expectation.
theorem finite_mass_permutation {xs ys : List Nat} (h : xs.Perm ys) :
    xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp [List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem split_probability_mass (a b a0 a1 b0 b1 : Nat)
    (ha : a0+a1=a) (hb : b0+b1=b) : (a0+b0)+(a1+b1)=a+b := by omega

theorem two_cell_independent_zero (a b d : Nat) :
    (a*d)*(b*d) = (a*b)*(d*d) := by ac_rfl

-- 24: equal fine-grained weights and branch counting; ratio proof on grid.
def countMass (n w : Nat) := n*w
theorem coarse_grain (n m w : Nat) :
    countMass (n+m) w = countMass n w + countMass m w := by simp [countMass,Nat.add_mul]

theorem equiprobable_count (n m : Nat) :
    countMass m 1 + countMass n 1 = n+m := by simp [countMass,Nat.add_comm]

theorem equal_weight_normalization (n w : Nat) (h : n*w=n) (hn : 0<n) :
    w=1 := by
  have h' : n*w=n*1 := by simpa using h
  exact Nat.eq_of_mul_eq_mul_left hn h'

-- Exact squared-amplitude example: 3/5, 4/5, coarse frequency 9/25,16/25.
theorem rational_amplitude_example : (3:Nat)^2 + 4^2 = 5^2 ∧ 9+16=25 := by decide

-- 25: finite energy expectation after a binary population transfer.
def energyNumerator (e0 e1 p q : Int) := e0*p+e1*q
theorem energy_transfer (e0 e1 p q t : Int) :
    energyNumerator e0 e1 (p-t) (q+t) - energyNumerator e0 e1 p q =
      (e1-e0)*t := by
  simp [energyNumerator,Int.mul_sub,Int.mul_add,Int.sub_mul]; omega

theorem equal_energy_transfer (e p q t : Int) :
    energyNumerator e e (p-t) (q+t) = energyNumerator e e p q := by
  have h := energy_transfer e e p q t
  simp at h
  omega

theorem energy_budget (sys env residual : Int) (h : sys+env+residual=0) :
    sys= -env-residual := by omega

-- 26: pointwise compatible partial records, union on the covered domain.
def Compatible {I V : Type} (r s : I → Option V) : Prop :=
    ∀ i x y, r i = some x → s i = some y → x=y
def glue {I V : Type} (r s : I → Option V) (i : I) : Option V := (r i).or (s i)
theorem glue_left {I V : Type} (r s : I → Option V) (i : I) (v : V)
    (h : r i = some v) : glue r s i = some v := by simp [glue,h]
theorem glue_right {I V : Type} (r s : I → Option V) (h : Compatible r s)
    (i : I) (v : V) (hv : s i = some v) : glue r s i = some v := by
  cases hr : r i with
  | none => simp [glue,hr,hv]
  | some w => have he := h i w v hr hv; simp [glue,hr,he]

theorem glue_unique_on_cover {I V : Type} (r s t u : I → Option V)
    (ht : ∀ i v, (r i=some v ∨ s i=some v) → t i=some v)
    (hu : ∀ i v, (r i=some v ∨ s i=some v) → u i=some v)
    (cover : ∀ i, ∃ v, r i=some v ∨ s i=some v) : t=u := by
  funext i
  obtain ⟨v,h⟩ := cover i
  exact (ht i v h).trans (hu i v h).symm

-- 27: single joint deterministic assignment implies CHSH bound.
def sign (b : Bool) : Int := if b then 1 else -1
def chsh (a0 a1 b0 b1 : Bool) : Int :=
    sign a0 * sign b0 + sign a0 * sign b1 +
    sign a1 * sign b0 - sign a1 * sign b1
theorem local_chsh (a0 a1 b0 b1 : Bool) :
    -2 ≤ chsh a0 a1 b0 b1 ∧ chsh a0 a1 b0 b1 ≤ 2 := by
  cases a0 <;> cases a1 <;> cases b0 <;> cases b1 <;> decide

structure Record3 where
  system : Bool
  friend : Bool
  witness : Bool
  deriving DecidableEq
def copyFriend (r : Record3) : Record3 :=
  { r with friend := Bool.xor r.system r.friend }
def copyWitness (r : Record3) : Record3 :=
  { r with witness := Bool.xor r.friend r.witness }
theorem nested_reverse (r : Record3) :
    copyFriend (copyWitness (copyWitness (copyFriend r))) = r := by
  cases r with
  | mk s f w => cases s <;> cases f <;> cases w <;> decide
theorem residual_witness_leak :
    copyFriend (copyWitness (copyFriend ⟨true,false,false⟩)) =
      ⟨true,false,true⟩ := by decide

-- Coherence between the two normalized basis branches contributes the cross term.
-- Each branch separately has X+ numerator 1, while coherent addition gives 4.
def interferenceNumer (a b : Int) := (a+b)*(a+b)
theorem coherent_mixture_gap :
    interferenceNumer 1 1 - (interferenceNumer 1 0+interferenceNumer 0 1) = 2 := by decide

-- 28: threshold ordering in exposure variable, without a claim about real exponential.
theorem integrated_exposure_monotone (n m rate : Nat) (h : n ≤ m) :
    n*rate ≤ m*rate := Nat.mul_le_mul_right rate h

theorem threshold_resolved (ctl obs minLoss radius : Int)
    (h : minLoss+radius < ctl-obs) : minLoss < ctl-obs-radius := by omega

theorem wider_nuisance_weakens (lo hi hi' : Int) (h : hi ≤ hi') :
    lo-hi' ≤ lo-hi := by omega

-- 29: binary testing with common denominator D. Equal priors.
def successNumer (p q d : Int) := p + (d-q)
theorem binary_test_advantage (p q d : Int) :
    successNumer p q d - d = p-q := by simp [successNumer]; omega

theorem randomized_effect_bound (p q e0 e1 : Int)
    (he1 : e0 ≤ e1) (hb : e1-e0 ≤ 1) (hp : q ≤ p) :
    0 ≤ (p-q)*(e1-e0) ∧ (p-q)*(e1-e0) ≤ p-q := by
  constructor
  · exact Int.mul_nonneg (by omega) (by omega)
  · have h := Int.mul_le_mul_of_nonneg_left hb (show 0 ≤ p-q by omega)
    simpa using h

theorem observational_equivalence (p q d : Int) (h : p=q) :
    successNumer p q d = d := by simp [successNumer]; omega

theorem robust_separation (p q estP estQ ep eq : Int)
    (hp : p≤estP+ep) (hq : estQ-eq≤q) (gap : estP+ep < estQ-eq) :
    p<q := by omega

-- 30: exclusion conditional on a universal measurable lower bound.
theorem class_exclusion {M : Type} (admissible : M → Prop) (p : M → Int)
    (lo hi : Int) (hGap : hi<lo) (hModel : ∀ m, admissible m → lo≤p m) :
    ¬ ∃ m, admissible m ∧ p m≤hi := by
  rintro ⟨m,hm,h⟩
  have := hModel m hm
  omega

theorem label_copy_indistinguishable {H R : Type} (obs : H → R) (h : H) :
    ∃ x y : H × Bool, x≠y ∧ obs x.1=obs y.1 := by
  exact ⟨(h,false),(h,true),by intro he; have := congrArg Prod.snd he; contradiction,rfl⟩

end SRCMIII

#print axioms SRCMIII.nuisance_identified_interval
#print axioms SRCMIII.extra_loss_positive
#print axioms SRCMIII.uncalibrated_nonidentifiable
#print axioms SRCMIII.equivariant_composition
#print axioms SRCMIII.run_append
#print axioms SRCMIII.adjacent_commute
#print axioms SRCMIII.schedule_independent
#print axioms SRCMIII.finite_mass_permutation
#print axioms SRCMIII.split_probability_mass
#print axioms SRCMIII.two_cell_independent_zero
#print axioms SRCMIII.coarse_grain
#print axioms SRCMIII.equiprobable_count
#print axioms SRCMIII.equal_weight_normalization
#print axioms SRCMIII.rational_amplitude_example
#print axioms SRCMIII.energy_transfer
#print axioms SRCMIII.equal_energy_transfer
#print axioms SRCMIII.energy_budget
#print axioms SRCMIII.glue_left
#print axioms SRCMIII.glue_right
#print axioms SRCMIII.glue_unique_on_cover
#print axioms SRCMIII.local_chsh
#print axioms SRCMIII.nested_reverse
#print axioms SRCMIII.residual_witness_leak
#print axioms SRCMIII.coherent_mixture_gap
#print axioms SRCMIII.integrated_exposure_monotone
#print axioms SRCMIII.threshold_resolved
#print axioms SRCMIII.wider_nuisance_weakens
#print axioms SRCMIII.binary_test_advantage
#print axioms SRCMIII.randomized_effect_bound
#print axioms SRCMIII.observational_equivalence
#print axioms SRCMIII.robust_separation
#print axioms SRCMIII.class_exclusion
#print axioms SRCMIII.label_copy_indistinguishable
