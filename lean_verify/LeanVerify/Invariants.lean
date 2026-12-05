import LeanVerify.Transitions
namespace LeanVerify
def compoundr_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compoundr_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
