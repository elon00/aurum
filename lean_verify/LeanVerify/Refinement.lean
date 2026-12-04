import LeanVerify.Correctness
namespace LeanVerify
def aurumInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aurumMint aurumInit 2 (2 * aurumUnitCostWei)).isSome = true := by decide
example : aurumMint { aurumInit with locked := 2 } 1 aurumUnitCostWei = none := by decide
example : aurumAcceptOwner aurumInit 0 = none := by decide
end LeanVerify
