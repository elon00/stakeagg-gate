import LeanVerify.Correctness
namespace LeanVerify
def stakeagg_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stakeagg_gateMint stakeagg_gateInit 2 (2 * stakeagg_gateUnitCostWei)).isSome = true := by decide
example : stakeagg_gateMint { stakeagg_gateInit with locked := 2 } 1 stakeagg_gateUnitCostWei = none := by decide
example : stakeagg_gateAcceptOwner stakeagg_gateInit 0 = none := by decide
end LeanVerify
