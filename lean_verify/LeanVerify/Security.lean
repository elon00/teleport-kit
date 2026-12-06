import LeanVerify.Invariants
namespace LeanVerify
theorem teleport_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : teleport_kitMint st amt val = none := by
  simp [teleport_kitMint, hLock]

theorem teleport_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * teleport_kitUnitCostWei) : teleport_kitMint st amt val = none := by
  unfold teleport_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem teleport_kit_zero_owner_rejected (st : ContractState) :
    teleport_kitAcceptOwner st 0 = none := by
  simp [teleport_kitAcceptOwner]
end LeanVerify
