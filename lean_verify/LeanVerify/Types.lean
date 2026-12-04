-- Grounded in omegax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def omegaxUnitCostWei : Nat := 1
def omegaxMaxCap : Nat := 10000
def omegaxDecimals : Nat := 9
inductive OmegaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
