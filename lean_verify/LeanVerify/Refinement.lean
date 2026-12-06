import LeanVerify.Correctness
namespace LeanVerify
def repstake_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (repstake_lensMint repstake_lensInit 2 (2 * repstake_lensUnitCostWei)).isSome = true := by decide
example : repstake_lensMint { repstake_lensInit with locked := 2 } 1 repstake_lensUnitCostWei = none := by decide
example : repstake_lensAcceptOwner repstake_lensInit 0 = none := by decide
end LeanVerify
