import Lean

/-! Division-free scalar implications only. No formalization of Wilson kernels,
spectral theory, or continuum reconstruction is claimed. -/
namespace LemmaPilot.ActionBudget

theorem two_sided_positive (d : Nat) (hd : 0 < d) :
    0 < d*d := Nat.mul_pos hd hd

theorem two_sided_budget (x y z d1 d2 : Nat)
    (hxy : d1*y ≤ x) (hyz : d2*z ≤ y) :
    (d1*d2)*z ≤ x := by
  calc
    (d1*d2)*z = d1*(d2*z) := Nat.mul_assoc _ _ _
    _ ≤ d1*y := Nat.mul_le_mul_left _ hyz
    _ ≤ x := hxy

theorem coarse_fine_energy (f c B D E : Nat)
    (hb : B ≤ D) (h : D*f+B*c ≤ E) :
    B*(f+c) ≤ E := by
  calc
    B*(f+c) = B*f+B*c := Nat.mul_add _ _ _
    _ ≤ D*f+B*c := Nat.add_le_add_right (Nat.mul_le_mul_right _ hb) _
    _ ≤ E := h

theorem strict_physical_budget (D loss q : Nat)
    (hl : 0 < loss) (hq : q+loss ≤ D) : q < D := by omega

theorem buffer_denominator (D lr : Nat) (h : lr < D) :
    0 < D-lr := by omega

theorem phase_variance_gate (mixed within between : Nat)
    (h : mixed = within+between) : between ≤ mixed := by omega

theorem zero_mixture_disposes_between (within between : Nat)
    (h : within+between = 0) : between = 0 := by omega

#print axioms two_sided_positive
#print axioms two_sided_budget
#print axioms coarse_fine_energy
#print axioms strict_physical_budget
#print axioms buffer_denominator
#print axioms phase_variance_gate
#print axioms zero_mixture_disposes_between

end LemmaPilot.ActionBudget
