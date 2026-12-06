import LeanVerify.Correctness
namespace LeanVerify
def teleport_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (teleport_kitMint teleport_kitInit 2 (2 * teleport_kitUnitCostWei)).isSome = true := by decide
example : teleport_kitMint { teleport_kitInit with locked := 2 } 1 teleport_kitUnitCostWei = none := by decide
example : teleport_kitAcceptOwner teleport_kitInit 0 = none := by decide
end LeanVerify
