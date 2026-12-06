import LeanVerify.Transitions
namespace LeanVerify
def whispr_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= whispr_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
