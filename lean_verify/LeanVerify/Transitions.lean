import LeanVerify.State
namespace LeanVerify
def nociceptive_pain_telemetryMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * nociceptive_pain_telemetryUnitCostWei then none
  else if st.totalSupply + amount > nociceptive_pain_telemetryMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def nociceptive_pain_telemetryAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
