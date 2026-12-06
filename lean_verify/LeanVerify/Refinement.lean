import LeanVerify.Correctness
namespace LeanVerify
def parasympathetic_rest_syncInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (parasympathetic_rest_syncMint parasympathetic_rest_syncInit 2 (2 * parasympathetic_rest_syncUnitCostWei)).isSome = true := by decide
example : parasympathetic_rest_syncMint { parasympathetic_rest_syncInit with locked := 2 } 1 parasympathetic_rest_syncUnitCostWei = none := by decide
example : parasympathetic_rest_syncAcceptOwner parasympathetic_rest_syncInit 0 = none := by decide
end LeanVerify
