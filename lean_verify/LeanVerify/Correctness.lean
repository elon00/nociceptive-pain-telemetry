import LeanVerify.Security
namespace LeanVerify
theorem nociceptive_pain_telemetry_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : nociceptive_pain_telemetryMint st amt val = some st') :
    st'.totalSupply <= nociceptive_pain_telemetryMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold nociceptive_pain_telemetryMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem nociceptive_pain_telemetry_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : nociceptive_pain_telemetryMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold nociceptive_pain_telemetryMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
