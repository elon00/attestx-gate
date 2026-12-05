-- Grounded in attestx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def attestx_gateUnitCostWei : Nat := 100000
def attestx_gateMaxCap : Nat := 10000
def attestx_gateDecimals : Nat := 18
inductive AttestxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
