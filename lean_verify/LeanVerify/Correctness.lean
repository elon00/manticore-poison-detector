import LeanVerify.Security
namespace LeanVerify
theorem manticore_poison_detector_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : manticore_poison_detectorMint st amt val = some st') :
    st'.totalSupply <= manticore_poison_detectorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold manticore_poison_detectorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem manticore_poison_detector_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : manticore_poison_detectorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold manticore_poison_detectorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
