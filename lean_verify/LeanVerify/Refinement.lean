import LeanVerify.Correctness
namespace LeanVerify
def da_vinci_mechanical_knightInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (da_vinci_mechanical_knightMint da_vinci_mechanical_knightInit 2 (2 * da_vinci_mechanical_knightUnitCostWei)).isSome = true := by decide
example : da_vinci_mechanical_knightMint { da_vinci_mechanical_knightInit with locked := 2 } 1 da_vinci_mechanical_knightUnitCostWei = none := by decide
example : da_vinci_mechanical_knightAcceptOwner da_vinci_mechanical_knightInit 0 = none := by decide
end LeanVerify
