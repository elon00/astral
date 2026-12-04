import LeanVerify.Correctness
namespace LeanVerify
def astralInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (astralMint astralInit 2 (2 * astralUnitCostWei)).isSome = true := by decide
example : astralMint { astralInit with locked := 2 } 1 astralUnitCostWei = none := by decide
example : astralAcceptOwner astralInit 0 = none := by decide
end LeanVerify
