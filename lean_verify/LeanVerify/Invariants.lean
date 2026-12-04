import LeanVerify.Transitions
namespace LeanVerify
def ampereSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ampereMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
