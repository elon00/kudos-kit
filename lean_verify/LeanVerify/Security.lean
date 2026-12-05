import LeanVerify.Invariants
namespace LeanVerify
theorem kudos_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kudos_kitMint st amt val = none := by
  simp [kudos_kitMint, hLock]

theorem kudos_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kudos_kitUnitCostWei) : kudos_kitMint st amt val = none := by
  unfold kudos_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem kudos_kit_zero_owner_rejected (st : ContractState) :
    kudos_kitAcceptOwner st 0 = none := by
  simp [kudos_kitAcceptOwner]
end LeanVerify
