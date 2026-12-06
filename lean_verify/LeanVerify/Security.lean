import LeanVerify.Invariants
namespace LeanVerify
theorem stakeagg_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stakeagg_gateMint st amt val = none := by
  simp [stakeagg_gateMint, hLock]

theorem stakeagg_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stakeagg_gateUnitCostWei) : stakeagg_gateMint st amt val = none := by
  unfold stakeagg_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem stakeagg_gate_zero_owner_rejected (st : ContractState) :
    stakeagg_gateAcceptOwner st 0 = none := by
  simp [stakeagg_gateAcceptOwner]
end LeanVerify
