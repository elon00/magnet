import LeanVerify.Correctness
namespace LeanVerify
def magnetInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (magnetMint magnetInit 2 (2 * magnetUnitCostWei)).isSome = true := by decide
example : magnetMint { magnetInit with locked := 2 } 1 magnetUnitCostWei = none := by decide
example : magnetAcceptOwner magnetInit 0 = none := by decide
end LeanVerify
