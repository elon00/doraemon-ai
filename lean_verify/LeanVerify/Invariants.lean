import LeanVerify.Transitions
namespace LeanVerify
def doraemon_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= doraemon_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
