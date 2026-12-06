import LeanVerify.Transitions
namespace LeanVerify
def stakeagg_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stakeagg_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
