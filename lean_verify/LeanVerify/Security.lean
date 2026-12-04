import LeanVerify.Invariants
namespace LeanVerify
theorem blind_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blindMint st amt val = none := by
  simp [blindMint, hLock]

theorem blind_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blindUnitCostWei) : blindMint st amt val = none := by
  unfold blindMint
  simp [Nat.not_le_of_lt hUnder]

theorem blind_zero_owner_rejected (st : ContractState) :
    blindAcceptOwner st 0 = none := by
  simp [blindAcceptOwner]
end LeanVerify
