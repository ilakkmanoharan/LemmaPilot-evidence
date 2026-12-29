import Mathlib

namespace UPSAMMarginals

def NonnegativeAtoms (a b c d e f t : ℚ) : Prop :=
  0 ≤ t ∧ 0 ≤ d-t ∧ 0 ≤ e-t ∧ 0 ≤ f-t ∧
  0 ≤ a-d-e+t ∧ 0 ≤ b-d-f+t ∧ 0 ≤ c-e-f+t ∧
  0 ≤ 1-a-b-c+d+e+f-t

def IntervalConstraints (a b c d e f t : ℚ) : Prop :=
  0 ≤ t ∧ d+e-a ≤ t ∧ d+f-b ≤ t ∧ e+f-c ≤ t ∧
  t ≤ d ∧ t ≤ e ∧ t ≤ f ∧ t ≤ 1-a-b-c+d+e+f

theorem interval_iff (a b c d e f t : ℚ) :
    NonnegativeAtoms a b c d e f t ↔ IntervalConstraints a b c d e f t := by
  constructor
  · intro h
    rcases h with ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩
    exact ⟨h0, by linarith, by linarith, by linarith,
      by linarith, by linarith, by linarith, by linarith⟩
  · intro h
    rcases h with ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩
    exact ⟨h0, by linarith, by linarith, by linarith,
      by linarith, by linarith, by linarith, by linarith⟩

theorem atoms_sum (a b c d e f t : ℚ) :
    t + (d-t)+(e-t)+(f-t)+(a-d-e+t)+(b-d-f+t)+(c-e-f+t)+
      (1-a-b-c+d+e+f-t) = 1 := by ring

theorem reproduce_moments (a b c d e f t : ℚ) :
    t+(d-t)+(e-t)+(a-d-e+t)=a ∧
    t+(d-t)+(f-t)+(b-d-f+t)=b ∧
    t+(e-t)+(f-t)+(c-e-f+t)=c ∧
    t+(d-t)=d ∧ t+(e-t)=e ∧ t+(f-t)=f := by
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

theorem disagreement_budget (w000 w001 w010 w011 w100 w101 w110 w111 : ℚ)
    (h0 : 0 ≤ w000) (h7 : 0 ≤ w111)
    (hn : w000+w001+w010+w011+w100+w101+w110+w111=1) :
    (w010+w011+w100+w101)+(w001+w011+w100+w110)+
    (w001+w010+w101+w110) ≤ 2 := by linarith

theorem symmetric_bound (q w000 w001 w010 w011 w100 w101 w110 w111 : ℚ)
    (h0 : 0 ≤ w000) (h7 : 0 ≤ w111)
    (hn : w000+w001+w010+w011+w100+w101+w110+w111=1)
    (hab : w010+w011+w100+w101=q)
    (hac : w001+w011+w100+w110=q)
    (hbc : w001+w010+w101+w110=q) : q ≤ 2/3 := by
  have h := disagreement_budget w000 w001 w010 w011 w100 w101 w110 w111 h0 h7 hn
  linarith

#print axioms interval_iff
#print axioms atoms_sum
#print axioms reproduce_moments
#print axioms disagreement_budget
#print axioms symmetric_bound
end UPSAMMarginals
