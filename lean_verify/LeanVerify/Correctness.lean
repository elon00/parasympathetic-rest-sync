import LeanVerify.Security
namespace LeanVerify
theorem parasympathetic_rest_sync_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : parasympathetic_rest_syncMint st amt val = some st') :
    st'.totalSupply <= parasympathetic_rest_syncMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold parasympathetic_rest_syncMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem parasympathetic_rest_sync_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : parasympathetic_rest_syncMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold parasympathetic_rest_syncMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
