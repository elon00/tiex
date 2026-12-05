import LeanVerify.Invariants
namespace LeanVerify
theorem tiex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tiexMint st amt val = none := by
  simp [tiexMint, hLock]

theorem tiex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tiexUnitCostWei) : tiexMint st amt val = none := by
  unfold tiexMint
  simp [Nat.not_le_of_lt hUnder]

theorem tiex_zero_owner_rejected (st : ContractState) :
    tiexAcceptOwner st 0 = none := by
  simp [tiexAcceptOwner]
end LeanVerify
