import LeanVerify.Security
namespace LeanVerify
theorem astral_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : astralMint st amt val = some st') :
    st'.totalSupply <= astralMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold astralMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem astral_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : astralMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold astralMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
