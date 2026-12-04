import LeanVerify.Correctness
namespace LeanVerify
def firmxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (firmxMint firmxInit 2 (2 * firmxUnitCostWei)).isSome = true := by decide
example : firmxMint { firmxInit with locked := 2 } 1 firmxUnitCostWei = none := by decide
example : firmxAcceptOwner firmxInit 0 = none := by decide
end LeanVerify
