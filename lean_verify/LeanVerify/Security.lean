import LeanVerify.Invariants
namespace LeanVerify
theorem tum_shor_defense_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_shor_defense_aiMint st amt val = none := by
  simp [tum_shor_defense_aiMint, hLock]

theorem tum_shor_defense_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_shor_defense_aiUnitCostWei) : tum_shor_defense_aiMint st amt val = none := by
  unfold tum_shor_defense_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_shor_defense_ai_zero_owner_rejected (st : ContractState) :
    tum_shor_defense_aiAcceptOwner st 0 = none := by
  simp [tum_shor_defense_aiAcceptOwner]
end LeanVerify
