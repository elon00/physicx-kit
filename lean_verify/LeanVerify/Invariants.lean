import LeanVerify.Transitions
namespace LeanVerify
def physicx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= physicx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
