import LeanVerify.Transitions
namespace LeanVerify
def idgate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= idgate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
