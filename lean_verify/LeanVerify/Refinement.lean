import LeanVerify.Correctness
namespace LeanVerify
def satya_nadella_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (satya_nadella_aiMint satya_nadella_aiInit 2 (2 * satya_nadella_aiUnitCostWei)).isSome = true := by decide
example : satya_nadella_aiMint { satya_nadella_aiInit with locked := 2 } 1 satya_nadella_aiUnitCostWei = none := by decide
example : satya_nadella_aiAcceptOwner satya_nadella_aiInit 0 = none := by decide
end LeanVerify
