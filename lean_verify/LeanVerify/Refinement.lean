import LeanVerify.Correctness
namespace LeanVerify
def shors_algorithm_classicalInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (shors_algorithm_classicalExecute shors_algorithm_classicalInitNode 101 5 true).isSome = true := by decide
example : shors_algorithm_classicalExecute shors_algorithm_classicalInitNode 101 5 false = none := by decide
example : shors_algorithm_classicalExecute { shors_algorithm_classicalInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
