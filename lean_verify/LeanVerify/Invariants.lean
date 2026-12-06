import LeanVerify.Transitions
namespace LeanVerify
def satya_nadella_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= satya_nadella_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
