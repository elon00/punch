import LeanVerify.Correctness
namespace LeanVerify
def punchInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (punchMint punchInit 2 (2 * punchUnitCostWei)).isSome = true := by decide
example : punchMint { punchInit with locked := 2 } 1 punchUnitCostWei = none := by decide
example : punchAcceptOwner punchInit 0 = none := by decide
end LeanVerify
