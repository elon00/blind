import LeanVerify.Correctness
namespace LeanVerify
def blindInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blindMint blindInit 2 (2 * blindUnitCostWei)).isSome = true := by decide
example : blindMint { blindInit with locked := 2 } 1 blindUnitCostWei = none := by decide
example : blindAcceptOwner blindInit 0 = none := by decide
end LeanVerify
