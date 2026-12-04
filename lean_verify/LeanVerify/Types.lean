-- Grounded in ampere (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ampereUnitCostWei : Nat := 1
def ampereMaxCap : Nat := 10000
def ampereDecimals : Nat := 9
inductive AmpereErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
