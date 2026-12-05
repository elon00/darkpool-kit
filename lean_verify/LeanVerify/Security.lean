import LeanVerify.Invariants
namespace LeanVerify
theorem darkpool_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : darkpool_kitMint st amt val = none := by
  simp [darkpool_kitMint, hLock]

theorem darkpool_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * darkpool_kitUnitCostWei) : darkpool_kitMint st amt val = none := by
  unfold darkpool_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem darkpool_kit_zero_owner_rejected (st : ContractState) :
    darkpool_kitAcceptOwner st 0 = none := by
  simp [darkpool_kitAcceptOwner]
end LeanVerify
