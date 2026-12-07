import LeanVerify.Correctness
namespace LeanVerify
def nociceptive_pain_telemetryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nociceptive_pain_telemetryMint nociceptive_pain_telemetryInit 2 (2 * nociceptive_pain_telemetryUnitCostWei)).isSome = true := by decide
example : nociceptive_pain_telemetryMint { nociceptive_pain_telemetryInit with locked := 2 } 1 nociceptive_pain_telemetryUnitCostWei = none := by decide
example : nociceptive_pain_telemetryAcceptOwner nociceptive_pain_telemetryInit 0 = none := by decide
end LeanVerify
