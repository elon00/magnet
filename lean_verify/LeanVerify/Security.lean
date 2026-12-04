import LeanVerify.Invariants
namespace LeanVerify
theorem magnet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : magnetMint st amt val = none := by
  simp [magnetMint, hLock]

theorem magnet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * magnetUnitCostWei) : magnetMint st amt val = none := by
  unfold magnetMint
  simp [Nat.not_le_of_lt hUnder]

theorem magnet_zero_owner_rejected (st : ContractState) :
    magnetAcceptOwner st 0 = none := by
  simp [magnetAcceptOwner]
end LeanVerify
