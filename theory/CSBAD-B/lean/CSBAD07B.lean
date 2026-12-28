import Std

namespace CSBAD07B

structure Edge (V : Type) where
  src : V
  dst : V
  flux : Int

/-- Pair the divergence update with a test function: target inflow minus source outflow. -/
def work {V : Type} (φ : V → Int) : List (Edge V) → Int
  | [] => 0
  | e :: es => e.flux * (φ e.dst - φ e.src) + work φ es

theorem work_const {V : Type} (es : List (Edge V)) (c : Int) :
    work (fun _ => c) es = 0 := by
  induction es with
  | nil => rfl
  | cons e es ih => simp [work, ih]

theorem work_append {V : Type} (φ : V → Int) (a b : List (Edge V)) :
    work φ (a ++ b) = work φ a + work φ b := by
  induction a with
  | nil => simp [work]
  | cons e es ih =>
    simp only [List.cons_append, work, ih]
    omega

theorem work_add {V : Type} (φ ψ : V → Int) (es : List (Edge V)) :
    work (fun v => φ v + ψ v) es = work φ es + work ψ es := by
  induction es with
  | nil => simp [work]
  | cons e es ih =>
    simp only [work, ih]
    have h : φ e.dst + ψ e.dst - (φ e.src + ψ e.src) =
        (φ e.dst - φ e.src) + (ψ e.dst - ψ e.src) := by omega
    rw [h, Int.mul_add]
    omega

def indicator {V : Type} (s : V → Bool) (v : V) : Int := if s v then 1 else 0

/-- Net flux into a region: internal and external edges both contribute zero. -/
def boundaryFlux {V : Type} (s : V → Bool) : List (Edge V) → Int
  | [] => 0
  | e :: es =>
    (if s e.dst then (if s e.src then 0 else e.flux)
      else (if s e.src then -e.flux else 0)) + boundaryFlux s es

theorem discrete_gauss {V : Type} (s : V → Bool) (es : List (Edge V)) :
    work (indicator s) es = boundaryFlux s es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [work, boundaryFlux, ih, indicator]
    cases hs : s e.src <;> cases hd : s e.dst <;> simp [hs, hd]

/-- A weak update is a specified change of all weighted charges. -/
def WeakUpdate {V : Type} (before after : (V → Int) → Int)
    (es : List (Edge V)) : Prop := ∀ φ, after φ - before φ = work φ es

theorem total_conserved {V : Type} {before after : (V → Int) → Int}
    {es : List (Edge V)} (h : WeakUpdate before after es) :
    after (fun _ => 1) = before (fun _ => 1) := by
  have h₁ := h (fun _ => 1)
  rw [work_const] at h₁
  omega

theorem region_balance {V : Type} {before after : (V → Int) → Int}
    {es : List (Edge V)} (h : WeakUpdate before after es) (s : V → Bool) :
    after (indicator s) - before (indicator s) = boundaryFlux s es := by
  exact (h _).trans (discrete_gauss s es)

theorem compose_update {V : Type} {a b c : (V → Int) → Int}
    {es fs : List (Edge V)} (h₁ : WeakUpdate a b es) (h₂ : WeakUpdate b c fs) :
    WeakUpdate a c (es ++ fs) := by
  intro φ
  rw [work_append]
  have h₁' := h₁ φ
  have h₂' := h₂ φ
  omega

def reverseEdge {V : Type} (e : Edge V) : Edge V :=
  ⟨e.dst, e.src, e.flux⟩

theorem reverse_pair_cancels {V : Type} (φ : V → Int) (e : Edge V) :
    work φ [e, reverseEdge e] = 0 := by
  simp only [work, reverseEdge, Int.add_zero]
  have h : φ e.src - φ e.dst = -(φ e.dst - φ e.src) := by omega
  rw [h, Int.mul_neg]
  omega

/-- Finite signed atomic charge ledger, allowing repeated vertices. -/
def pairing {V : Type} (φ : V → Int) : List (V × Int) → Int
  | [] => 0
  | (v,q) :: qs => q * φ v + pairing φ qs

/-- Append signed charges at the two endpoints for each transfer. -/
def applyEdges {V : Type} (qs : List (V × Int)) : List (Edge V) → List (V × Int)
  | [] => qs
  | e :: es => (e.src, -e.flux) :: (e.dst, e.flux) :: applyEdges qs es

theorem ledger_update {V : Type} (φ : V → Int) (qs : List (V × Int))
    (es : List (Edge V)) : pairing φ (applyEdges qs es) - pairing φ qs = work φ es := by
  induction es with
  | nil => simp [applyEdges, work]
  | cons e es ih =>
    simp only [applyEdges, pairing, work, Int.neg_mul, Int.mul_sub]
    omega

theorem ledger_is_weak_update {V : Type} (qs : List (V × Int)) (es : List (Edge V)) :
    WeakUpdate (fun φ => pairing φ qs) (fun φ => pairing φ (applyEdges qs es)) es :=
  fun φ => ledger_update φ qs es

theorem ledger_total_conserved {V : Type} (qs : List (V × Int)) (es : List (Edge V)) :
    pairing (fun _ => 1) (applyEdges qs es) = pairing (fun _ => 1) qs :=
  total_conserved (ledger_is_weak_update qs es)

#print axioms ledger_update
#print axioms ledger_is_weak_update
#print axioms ledger_total_conserved
#print axioms work_const
#print axioms work_append
#print axioms work_add
#print axioms discrete_gauss
#print axioms total_conserved
#print axioms region_balance
#print axioms compose_update
#print axioms reverse_pair_cancels
end CSBAD07B
