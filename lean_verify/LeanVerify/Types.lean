-- Grounded in aurum (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aurumUnitCostWei : Nat := 100000
def aurumMaxCap : Nat := 10000
def aurumDecimals : Nat := 18
inductive AurumErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
