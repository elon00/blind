-- Grounded in blind (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blindUnitCostWei : Nat := 1
def blindMaxCap : Nat := 10000
def blindDecimals : Nat := 9
inductive BlindErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
