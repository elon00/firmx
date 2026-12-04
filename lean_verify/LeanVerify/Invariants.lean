import LeanVerify.Transitions
namespace LeanVerify
def firmxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= firmxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
