import LeanVerify.Transitions
namespace LeanVerify
def blindSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blindMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
