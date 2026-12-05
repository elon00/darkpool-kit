-- Grounded in darkpool-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def darkpool_kitUnitCostWei : Nat := 100000
def darkpool_kitMaxCap : Nat := 10000
def darkpool_kitDecimals : Nat := 18
inductive DarkpoolKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
