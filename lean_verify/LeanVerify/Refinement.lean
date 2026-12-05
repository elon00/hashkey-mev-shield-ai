import LeanVerify.Correctness
namespace LeanVerify
def hashkey_mev_shield_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_mev_shield_aiMint hashkey_mev_shield_aiInit 2 (2 * hashkey_mev_shield_aiUnitCostWei)).isSome = true := by decide
example : hashkey_mev_shield_aiMint { hashkey_mev_shield_aiInit with locked := 2 } 1 hashkey_mev_shield_aiUnitCostWei = none := by decide
example : hashkey_mev_shield_aiAcceptOwner hashkey_mev_shield_aiInit 0 = none := by decide
end LeanVerify
