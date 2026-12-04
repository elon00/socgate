-- Grounded in socgate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def socgateUnitCostWei : Nat := 100000
def socgateMaxCap : Nat := 10000
def socgateDecimals : Nat := 18
inductive SocgateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
