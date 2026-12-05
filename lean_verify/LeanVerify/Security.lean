import LeanVerify.Invariants
namespace LeanVerify
theorem escrowx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : escrowx_kitMint st amt val = none := by
  simp [escrowx_kitMint, hLock]

theorem escrowx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * escrowx_kitUnitCostWei) : escrowx_kitMint st amt val = none := by
  unfold escrowx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem escrowx_kit_zero_owner_rejected (st : ContractState) :
    escrowx_kitAcceptOwner st 0 = none := by
  simp [escrowx_kitAcceptOwner]
end LeanVerify
