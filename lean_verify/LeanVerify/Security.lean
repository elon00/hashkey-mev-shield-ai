import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_mev_shield_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_mev_shield_aiMint st amt val = none := by
  simp [hashkey_mev_shield_aiMint, hLock]

theorem hashkey_mev_shield_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_mev_shield_aiUnitCostWei) : hashkey_mev_shield_aiMint st amt val = none := by
  unfold hashkey_mev_shield_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_mev_shield_ai_zero_owner_rejected (st : ContractState) :
    hashkey_mev_shield_aiAcceptOwner st 0 = none := by
  simp [hashkey_mev_shield_aiAcceptOwner]
end LeanVerify
