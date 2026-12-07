-- Grounded in parasympathetic-rest-sync (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def parasympathetic_rest_syncUnitCostWei : Nat := 100000
def parasympathetic_rest_syncMaxCap : Nat := 10000
def parasympathetic_rest_syncDecimals : Nat := 18
inductive ParasympatheticRestSyncErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
