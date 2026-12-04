import LeanVerify.Correctness
namespace LeanVerify
def tiexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tiexMint tiexInit 2 (2 * tiexUnitCostWei)).isSome = true := by decide
example : tiexMint { tiexInit with locked := 2 } 1 tiexUnitCostWei = none := by decide
example : tiexAcceptOwner tiexInit 0 = none := by decide
end LeanVerify
