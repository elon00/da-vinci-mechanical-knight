import LeanVerify.Security
namespace LeanVerify
theorem da_vinci_mechanical_knight_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : da_vinci_mechanical_knightMint st amt val = some st') :
    st'.totalSupply <= da_vinci_mechanical_knightMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold da_vinci_mechanical_knightMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem da_vinci_mechanical_knight_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : da_vinci_mechanical_knightMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold da_vinci_mechanical_knightMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
