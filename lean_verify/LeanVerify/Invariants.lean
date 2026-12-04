import LeanVerify.Transitions
namespace LeanVerify
def astralSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= astralMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
