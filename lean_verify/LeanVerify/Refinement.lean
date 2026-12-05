import LeanVerify.Correctness
namespace LeanVerify
def compoundr_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compoundr_lensMint compoundr_lensInit 2 (2 * compoundr_lensUnitCostWei)).isSome = true := by decide
example : compoundr_lensMint { compoundr_lensInit with locked := 2 } 1 compoundr_lensUnitCostWei = none := by decide
example : compoundr_lensAcceptOwner compoundr_lensInit 0 = none := by decide
end LeanVerify
