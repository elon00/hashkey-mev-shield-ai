import LeanVerify.Transitions
namespace LeanVerify
def hashkey_mev_shield_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_mev_shield_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
