import LeanVerify.Correctness
namespace LeanVerify
def doraemon_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (doraemon_aiMint doraemon_aiInit 2 (2 * doraemon_aiUnitCostWei)).isSome = true := by decide
example : doraemon_aiMint { doraemon_aiInit with locked := 2 } 1 doraemon_aiUnitCostWei = none := by decide
example : doraemon_aiAcceptOwner doraemon_aiInit 0 = none := by decide
end LeanVerify
