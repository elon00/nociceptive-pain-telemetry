import LeanVerify.Transitions
namespace LeanVerify
def nociceptive_pain_telemetrySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nociceptive_pain_telemetryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
