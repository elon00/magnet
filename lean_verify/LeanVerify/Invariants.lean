import LeanVerify.Transitions
namespace LeanVerify
def magnetSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= magnetMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
