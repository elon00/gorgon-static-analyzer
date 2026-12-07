import LeanVerify.Security
namespace LeanVerify
theorem gorgon_static_analyzer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : gorgon_static_analyzerMint st amt val = some st') :
    st'.totalSupply <= gorgon_static_analyzerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold gorgon_static_analyzerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem gorgon_static_analyzer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : gorgon_static_analyzerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold gorgon_static_analyzerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
