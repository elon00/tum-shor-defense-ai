import LeanVerify.Security
namespace LeanVerify
theorem tum_shor_defense_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tum_shor_defense_aiMint st amt val = some st') :
    st'.totalSupply <= tum_shor_defense_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tum_shor_defense_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tum_shor_defense_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tum_shor_defense_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tum_shor_defense_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
