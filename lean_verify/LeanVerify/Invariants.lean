import LeanVerify.Transitions
namespace LeanVerify
def teleport_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= teleport_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
