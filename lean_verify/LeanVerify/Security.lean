import LeanVerify.Invariants
namespace LeanVerify
theorem repstake_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : repstake_lensMint st amt val = none := by
  simp [repstake_lensMint, hLock]

theorem repstake_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * repstake_lensUnitCostWei) : repstake_lensMint st amt val = none := by
  unfold repstake_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem repstake_lens_zero_owner_rejected (st : ContractState) :
    repstake_lensAcceptOwner st 0 = none := by
  simp [repstake_lensAcceptOwner]
end LeanVerify
