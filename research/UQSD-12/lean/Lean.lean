import Std
namespace UQSD12
def contrast (activeBefore activeAfter shamBefore shamAfter : Int) : Int :=
  (activeAfter-activeBefore)-(shamAfter-shamBefore)
theorem matched_common_drift (a s drift effect : Int) :
    contrast a (a+drift+effect) s (s+drift) = effect := by
  unfold contrast; omega
theorem differential_bias (a s drift effect bias : Int) :
    contrast a (a+drift+effect+bias) s (s+drift) = effect+bias := by
  unfold contrast; omega
#print axioms matched_common_drift
#print axioms differential_bias
end UQSD12
