-- Grounded in magnet (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def magnetUnitCostWei : Nat := 1
def magnetMaxCap : Nat := 10000
def magnetDecimals : Nat := 9
inductive MagnetErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
