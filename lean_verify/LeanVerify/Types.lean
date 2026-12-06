-- Grounded in whispr-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def whispr_runUnitCostWei : Nat := 100000
def whispr_runMaxCap : Nat := 10000
def whispr_runDecimals : Nat := 18
inductive WhisprRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
