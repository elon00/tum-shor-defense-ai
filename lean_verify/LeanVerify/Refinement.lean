import LeanVerify.Correctness
namespace LeanVerify
def tum_shor_defense_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_shor_defense_aiMint tum_shor_defense_aiInit 2 (2 * tum_shor_defense_aiUnitCostWei)).isSome = true := by decide
example : tum_shor_defense_aiMint { tum_shor_defense_aiInit with locked := 2 } 1 tum_shor_defense_aiUnitCostWei = none := by decide
example : tum_shor_defense_aiAcceptOwner tum_shor_defense_aiInit 0 = none := by decide
end LeanVerify
