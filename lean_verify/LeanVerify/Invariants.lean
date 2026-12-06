import LeanVerify.Transitions
namespace LeanVerify
def pensionsahayak_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= pensionsahayak_aiQuotaCap
end LeanVerify
