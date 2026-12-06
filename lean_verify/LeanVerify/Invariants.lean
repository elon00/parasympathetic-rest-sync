import LeanVerify.Transitions
namespace LeanVerify
def parasympathetic_rest_syncSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= parasympathetic_rest_syncMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
