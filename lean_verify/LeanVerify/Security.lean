import LeanVerify.Invariants
namespace LeanVerify
theorem shors_algorithm_classical_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : shors_algorithm_classicalExecute st n c sig = none := by
  simp [shors_algorithm_classicalExecute, hP]

theorem shors_algorithm_classical_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    shors_algorithm_classicalExecute st n c false = none := by
  simp [shors_algorithm_classicalExecute]

theorem shors_algorithm_classical_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : shors_algorithm_classicalExecute st n c sig = none := by
  unfold shors_algorithm_classicalExecute
  rw [hSeen]
  simp
end LeanVerify
