-- Grounded in kudos-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kudos_kitUnitCostWei : Nat := 100000
def kudos_kitMaxCap : Nat := 10000
def kudos_kitDecimals : Nat := 18
inductive KudosKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
