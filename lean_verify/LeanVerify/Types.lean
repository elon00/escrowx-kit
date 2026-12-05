-- Grounded in escrowx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def escrowx_kitUnitCostWei : Nat := 100000
def escrowx_kitMaxCap : Nat := 10000
def escrowx_kitDecimals : Nat := 18
inductive EscrowxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
