import LeanVerify.Invariants
namespace LeanVerify
theorem socgate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : socgateMint st amt val = none := by
  simp [socgateMint, hLock]

theorem socgate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * socgateUnitCostWei) : socgateMint st amt val = none := by
  unfold socgateMint
  simp [Nat.not_le_of_lt hUnder]

theorem socgate_zero_owner_rejected (st : ContractState) :
    socgateAcceptOwner st 0 = none := by
  simp [socgateAcceptOwner]
end LeanVerify
