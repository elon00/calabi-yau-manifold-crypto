import LeanVerify.Security
namespace LeanVerify
theorem calabi_yau_manifold_crypto_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : calabi_yau_manifold_cryptoMint st amt val = some st') :
    st'.totalSupply <= calabi_yau_manifold_cryptoMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold calabi_yau_manifold_cryptoMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem calabi_yau_manifold_crypto_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : calabi_yau_manifold_cryptoMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold calabi_yau_manifold_cryptoMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
