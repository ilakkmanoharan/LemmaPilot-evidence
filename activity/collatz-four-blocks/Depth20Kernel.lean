import KernelFastSound

namespace CollatzFourBlocks

abbrev strictBound20 : Nat := 3192207524617274395

def strictBranchCertificate (bound k q p r y a c : Nat) : Prop :=
  let t := liftDigit p y a
  excludesBelowFast bound k (32*q) (81*p) (r+q*t) ((81*(y+p*t)+c)/32) = true

/-- Assemble four exhaustive residue subtrees. The modulus is still smaller
than the cutoff at all internal nodes of the generated depth-five split. -/
theorem combineStrictCertificates (bound k q p r y : Nat) (hq : q < bound)
    (h1 : strictBranchCertificate bound k q p r y 15 65)
    (h2 : strictBranchCertificate bound k q p r y 7 73)
    (h3 : strictBranchCertificate bound k q p r y 27 85)
    (h4 : strictBranchCertificate bound k q p r y 9 103) :
    excludesBelowFast bound (k+1) q p r y = true := by
  unfold strictBranchCertificate at h1 h2 h3 h4
  simp [excludesBelowFast, pairs, not_le.mpr hq, h1, h2, h3, h4]

theorem strictWitness20 : follows 20 strictBound20 = true := by decide +kernel

theorem strictMinimumOfCertificate20
    (cert : excludesBelowFast strictBound20 20 1 1 0 0 = true) :
    IsLeast {n : ℕ | follows 20 n = true} strictBound20 :=
  ⟨strictWitness20, fun n h => by
    simpa using excludesBelowFast_sound strictBound20 20 0 0 0 n cert (by simpa)⟩

#print axioms combineStrictCertificates
#print axioms strictWitness20
#print axioms strictMinimumOfCertificate20

end CollatzFourBlocks
