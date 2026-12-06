import LeanVerify.Transitions
namespace LeanVerify
def tum_shor_defense_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_shor_defense_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
