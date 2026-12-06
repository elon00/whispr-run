import LeanVerify.Invariants
namespace LeanVerify
theorem whispr_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : whispr_runMint st amt val = none := by
  simp [whispr_runMint, hLock]

theorem whispr_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * whispr_runUnitCostWei) : whispr_runMint st amt val = none := by
  unfold whispr_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem whispr_run_zero_owner_rejected (st : ContractState) :
    whispr_runAcceptOwner st 0 = none := by
  simp [whispr_runAcceptOwner]
end LeanVerify
