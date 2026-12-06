-- Grounded in nociceptive-pain-telemetry (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nociceptive_pain_telemetryUnitCostWei : Nat := 100000
def nociceptive_pain_telemetryMaxCap : Nat := 10000
def nociceptive_pain_telemetryDecimals : Nat := 18
inductive NociceptivePainTelemetryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
