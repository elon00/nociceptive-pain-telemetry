import LeanVerify.Invariants
namespace LeanVerify
theorem nociceptive_pain_telemetry_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nociceptive_pain_telemetryMint st amt val = none := by
  simp [nociceptive_pain_telemetryMint, hLock]

theorem nociceptive_pain_telemetry_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nociceptive_pain_telemetryUnitCostWei) : nociceptive_pain_telemetryMint st amt val = none := by
  unfold nociceptive_pain_telemetryMint
  simp [Nat.not_le_of_lt hUnder]

theorem nociceptive_pain_telemetry_zero_owner_rejected (st : ContractState) :
    nociceptive_pain_telemetryAcceptOwner st 0 = none := by
  simp [nociceptive_pain_telemetryAcceptOwner]
end LeanVerify
