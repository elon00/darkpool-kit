import LeanVerify.Correctness
namespace LeanVerify
def darkpool_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (darkpool_kitMint darkpool_kitInit 2 (2 * darkpool_kitUnitCostWei)).isSome = true := by decide
example : darkpool_kitMint { darkpool_kitInit with locked := 2 } 1 darkpool_kitUnitCostWei = none := by decide
example : darkpool_kitAcceptOwner darkpool_kitInit 0 = none := by decide
end LeanVerify
