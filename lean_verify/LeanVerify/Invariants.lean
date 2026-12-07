import LeanVerify.Transitions
namespace LeanVerify
def spain_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= spain_sovereign_aiQuotaCap
end LeanVerify
