import LeanVerify.Invariants
namespace LeanVerify
theorem attestx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : attestx_gateMint st amt val = none := by
  simp [attestx_gateMint, hLock]

theorem attestx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * attestx_gateUnitCostWei) : attestx_gateMint st amt val = none := by
  unfold attestx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem attestx_gate_zero_owner_rejected (st : ContractState) :
    attestx_gateAcceptOwner st 0 = none := by
  simp [attestx_gateAcceptOwner]
end LeanVerify
