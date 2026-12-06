import LeanVerify.Security
namespace LeanVerify
theorem shors_algorithm_classical_exec_preserves_quota (st st' : NodeGuardState) (n c : Nat) (sig : Bool)
    (hOk : shors_algorithm_classicalExecute st n c sig = some st') :
    shors_algorithm_classicalWithinQuota st' ∧ st'.spent = st.spent + c := by
  unfold shors_algorithm_classicalExecute at hOk
  split at hOk
  · contradiction
  · rename_i hCond
    simp only [Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, not_or] at hCond
    injection hOk with hEq
    subst hEq
    exact ⟨Nat.le_of_not_lt hCond.2, rfl⟩
end LeanVerify
