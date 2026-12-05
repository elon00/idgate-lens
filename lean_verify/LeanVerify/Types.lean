-- Grounded in idgate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def idgate_lensUnitCostWei : Nat := 100000
def idgate_lensMaxCap : Nat := 10000
def idgate_lensDecimals : Nat := 18
inductive IdgateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
