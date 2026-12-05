import LeanVerify.Correctness
namespace LeanVerify
def idgate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (idgate_lensMint idgate_lensInit 2 (2 * idgate_lensUnitCostWei)).isSome = true := by decide
example : idgate_lensMint { idgate_lensInit with locked := 2 } 1 idgate_lensUnitCostWei = none := by decide
example : idgate_lensAcceptOwner idgate_lensInit 0 = none := by decide
end LeanVerify
