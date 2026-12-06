import LeanVerify.Transitions
namespace LeanVerify
def kyrgyzstan_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= kyrgyzstan_sovereign_aiQuotaCap
end LeanVerify
