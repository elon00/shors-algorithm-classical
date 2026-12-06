import LeanVerify.Transitions
namespace LeanVerify
def shors_algorithm_classicalWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= shors_algorithm_classicalQuotaCap
end LeanVerify
