import LeanVerify.Transitions
namespace LeanVerify
def cz_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cz_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
