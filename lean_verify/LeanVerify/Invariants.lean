import LeanVerify.Transitions
namespace LeanVerify
def rwagateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rwagateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
