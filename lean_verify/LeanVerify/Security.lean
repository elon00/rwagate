import LeanVerify.Invariants
namespace LeanVerify
theorem rwagate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rwagateMint st amt val = none := by
  simp [rwagateMint, hLock]

theorem rwagate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rwagateUnitCostWei) : rwagateMint st amt val = none := by
  unfold rwagateMint
  simp [Nat.not_le_of_lt hUnder]

theorem rwagate_zero_owner_rejected (st : ContractState) :
    rwagateAcceptOwner st 0 = none := by
  simp [rwagateAcceptOwner]
end LeanVerify
