import LeanVerify.Correctness
namespace LeanVerify
def escrowx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (escrowx_kitMint escrowx_kitInit 2 (2 * escrowx_kitUnitCostWei)).isSome = true := by decide
example : escrowx_kitMint { escrowx_kitInit with locked := 2 } 1 escrowx_kitUnitCostWei = none := by decide
example : escrowx_kitAcceptOwner escrowx_kitInit 0 = none := by decide
end LeanVerify
