import LeanVerify.Transitions
namespace LeanVerify
def united_nations_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= united_nations_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
