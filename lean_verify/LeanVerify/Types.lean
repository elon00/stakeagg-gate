-- Grounded in stakeagg-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stakeagg_gateUnitCostWei : Nat := 100000
def stakeagg_gateMaxCap : Nat := 10000
def stakeagg_gateDecimals : Nat := 18
inductive StakeaggGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
