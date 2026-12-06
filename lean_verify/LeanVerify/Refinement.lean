import LeanVerify.Correctness
namespace LeanVerify
def united_nations_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (united_nations_aiMint united_nations_aiInit 2 (2 * united_nations_aiUnitCostWei)).isSome = true := by decide
example : united_nations_aiMint { united_nations_aiInit with locked := 2 } 1 united_nations_aiUnitCostWei = none := by decide
example : united_nations_aiAcceptOwner united_nations_aiInit 0 = none := by decide
end LeanVerify
