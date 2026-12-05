import LeanVerify.Correctness
namespace LeanVerify
def kudos_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kudos_kitMint kudos_kitInit 2 (2 * kudos_kitUnitCostWei)).isSome = true := by decide
example : kudos_kitMint { kudos_kitInit with locked := 2 } 1 kudos_kitUnitCostWei = none := by decide
example : kudos_kitAcceptOwner kudos_kitInit 0 = none := by decide
end LeanVerify
