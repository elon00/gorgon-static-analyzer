import LeanVerify.Transitions
namespace LeanVerify
def gorgon_static_analyzerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gorgon_static_analyzerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
