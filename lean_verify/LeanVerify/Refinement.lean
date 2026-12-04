import LeanVerify.Correctness
namespace LeanVerify
def socgateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (socgateMint socgateInit 2 (2 * socgateUnitCostWei)).isSome = true := by decide
example : socgateMint { socgateInit with locked := 2 } 1 socgateUnitCostWei = none := by decide
example : socgateAcceptOwner socgateInit 0 = none := by decide
end LeanVerify
