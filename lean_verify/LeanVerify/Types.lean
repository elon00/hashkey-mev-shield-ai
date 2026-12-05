-- Grounded in hashkey-mev-shield-ai (contracts/HKSHIELDProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_mev_shield_aiUnitCostWei : Nat := 100000
def hashkey_mev_shield_aiMaxCap : Nat := 10000
def hashkey_mev_shield_aiDecimals : Nat := 9
inductive HashkeyMevShieldAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
