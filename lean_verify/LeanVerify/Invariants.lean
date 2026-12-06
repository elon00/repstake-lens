import LeanVerify.Transitions
namespace LeanVerify
def repstake_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= repstake_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
