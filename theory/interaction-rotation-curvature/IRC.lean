import Lean

/-! Finite/scalar certificates for IRC and YM-GR. These are NOT formalizations
of the Einstein or Yang-Mills PDE, quantum field construction, or real horizons. -/
namespace IRC

-- IRC-01: comparison for a scalar energy-to-curvature proxy.
theorem energy_proxy_monotone (e₁ e₂ k : Nat) (h : e₁ ≤ e₂) :
    k * e₁ ≤ k * e₂ := Nat.mul_le_mul_left k h

-- IRC-02: exact angular-momentum balance, cross-multiplied (integer units).
theorem torque_balance (j₀ j₁ j₂ t₁ t₂ : Int)
    (h₁ : j₁ = j₀ + t₁) (h₂ : j₂ = j₁ + t₂) :
    j₂ = j₀ + (t₁ + t₂) := by omega

-- Two-body internal torque cancels.
theorem internal_torque_cancels (a b t : Int) :
    (a + t) + (b - t) = a + b := by omega

-- IRC-03: a directed two-cell transfer conserves the combined budget.
theorem transfer_conserves (a b t : Nat) (h : t ≤ a) :
    (a - t) + (b + t) = a + b := by omega

-- IRC-04: radial-height finite differences along a pressure-supported surface.
theorem height_monotone (h₀ h₁ h₂ d₁ d₂ : Nat)
    (h1 : h₁ = h₀ + d₁) (h2 : h₂ = h₁ + d₂) :
    h₀ ≤ h₂ := by omega

-- IRC-05: bounded total input is not multiplicative creation of energy.
theorem two_cell_budget (a b x y : Nat) (h : x + y ≤ a + b) :
    x ≤ a + b ∧ y ≤ a + b := by omega

-- IRC-06 / YM-GR-01: additive nonnegative field-energy proxy.
theorem source_sum_bound (electric magnetic : Nat) :
    electric ≤ electric + magnetic ∧ magnetic ≤ electric + magnetic := by omega

-- IRC-07 / YM-GR-06: exact integer form of a prescribed compactness test.
theorem compactness_perturbation (m r dm dr : Nat)
    (h : 2 * m > r) (hd : dr ≤ 2 * dm) :
    2 * (m + dm) > r + dr := by omega

-- IRC-08 / YM-GR-03: scalar acoustic outward-characteristic obstruction.
theorem sonic_outward_nonpositive (inflow waveSpeed : Int)
    (h : waveSpeed ≤ inflow) : waveSpeed - inflow ≤ 0 := by omega

theorem sonic_strict_inward (inflow waveSpeed : Int)
    (h : waveSpeed < inflow) : waveSpeed - inflow < 0 := by omega

-- IRC-09: one cannot infer the entire enclosed mass from the central component.
theorem enclosed_mass_split (central distributed : Nat) (h : 0 < distributed) :
    central < central + distributed := by omega

-- IRC-10: finite causal-graph lemma, not the GR event horizon.
inductive Reach {α : Type} (edge : α → α → Prop) : α → α → Prop
  | refl (x : α) : Reach edge x x
  | step {x y z : α} : edge x y → Reach edge y z → Reach edge x z

theorem closed_region {α : Type} {edge : α → α → Prop} {inside : α → Prop}
    (closed : ∀ x y, inside x → edge x y → inside y)
    {x y : α} (p : Reach edge x y) (hx : inside x) : inside y := by
  induction p with
  | refl _ => exact hx
  | @step x y z hxy _ ih => exact ih (closed x y hx hxy)

theorem inaccessible {α : Type} {edge : α → α → Prop} {inside : α → Prop}
    (closed : ∀ x y, inside x → edge x y → inside y)
    {x y : α} (hx : inside x) (hy : ¬ inside y) :
    ¬ Reach edge x y := by
  intro p
  exact hy (closed_region closed p hx)

-- IRC-11: transfer into an inaccessible archive preserves an additive count.
theorem archive_transfer (active archived moved : Nat) (h : moved ≤ active) :
    active - moved + (archived + moved) = active + archived := by omega

-- Reversible encoding implies logical injectivity, not physical reversibility.
theorem decoder_implies_injective {α β : Type} (encode : α → β) (decode : β → α)
    (h : ∀ x, decode (encode x) = x) {x y : α} (eq : encode x = encode y) :
    x = y := by
  calc
    x = decode (encode x) := (h x).symm
    _ = decode (encode y) := congrArg decode eq
    _ = y := h y

-- IRC-12: identical observable maps cannot discriminate hypotheses on a state.
theorem identical_observation {α β : Type} (f g : α → β)
    (h : ∀ x, f x = g x) (x : α) : f x = g x := h x

-- YM-GR-02: angular-momentum budget with an escaping flux.
theorem spin_flux (initial final flux : Int) (h : initial = final + flux) :
    final = initial - flux := by omega

-- YM-GR-04: telescoped discrete budget for two evolution steps.
theorem two_step_loss (e₀ e₁ e₂ d₀ d₁ : Nat)
    (h₀ : e₁ + d₀ ≤ e₀) (h₁ : e₂ + d₁ ≤ e₁) :
    e₂ + d₀ + d₁ ≤ e₀ := by omega

-- YM-GR-05: spectral-form gap under a bounded scalar form error.
-- Discrete cross-multiplied proxy: q_new + error >= q_old >= target + error.
theorem gap_survives_error (old new error gap : Nat)
    (h₀ : new + error ≥ old) (h₁ : old ≥ gap + error) :
    new ≥ gap := by omega

-- YM-GR-06: no universal "rotation required" claim in scalar compactness model.
theorem compact_without_spin : ∃ m r j : Nat, 0 < r ∧ 2*m > r ∧ j = 0 :=
    ⟨2, 3, 0, by decide, by decide, rfl⟩

#print axioms energy_proxy_monotone
#print axioms torque_balance
#print axioms internal_torque_cancels
#print axioms transfer_conserves
#print axioms height_monotone
#print axioms two_cell_budget
#print axioms source_sum_bound
#print axioms compactness_perturbation
#print axioms sonic_outward_nonpositive
#print axioms sonic_strict_inward
#print axioms enclosed_mass_split
#print axioms closed_region
#print axioms inaccessible
#print axioms archive_transfer
#print axioms decoder_implies_injective
#print axioms identical_observation
#print axioms spin_flux
#print axioms two_step_loss
#print axioms gap_survives_error
#print axioms compact_without_spin
end IRC
