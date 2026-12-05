-- Grounded in tiex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tiexUnitCostWei : Nat := 1
def tiexMaxCap : Nat := 10000
def tiexDecimals : Nat := 9
inductive TiexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
